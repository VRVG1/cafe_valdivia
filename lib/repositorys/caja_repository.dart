import 'package:cafe_valdivia/core/models/caja.dart';
import 'package:cafe_valdivia/services/db_helper.dart';

/// Operaciones del módulo de caja.
///
/// Un cierre se identifica por la fecha (sin hora) y guarda una foto de:
/// - las ventas del día (valor esperado),
/// - el conteo de billetes y monedas,
/// - el saldo de cada cuenta digital ese día.
class CajaRepository {
  CajaRepository(this.dbHelper);

  final DatabaseHelper dbHelper;

  /// Ventas registradas [fecha] y abonos recibidos ese mismo día.
  ///
  /// Se compara por `date(fecha)` para aceptar tanto fechas ISO completas como
  /// fechas guardadas solo con el día.
  Future<ResumenVentasDia> resumenVentasDia(DateTime fecha) async {
    final dia = fechaCajaIso(fecha);
    final db = await dbHelper.database;

    final ventas = await db.rawQuery(
      '''
      SELECT
        COUNT(*) AS num_ventas,
        IFNULL(SUM(total), 0) AS total_ventas
      FROM (
        SELECT
          v.id_venta,
          IFNULL(SUM(dv.cantidad * dv.precio_unitario_venta), 0) AS total
        FROM Venta v
        LEFT JOIN Detalle_Venta dv
          ON dv.id_venta = v.id_venta AND dv.activo = 1
        WHERE v.activo = 1
          AND v.estado != 'cancelado'
          AND date(v.fecha) = ?
        GROUP BY v.id_venta
      )
    ''',
      [dia],
    );

    final abonos = await db.rawQuery(
      '''
      SELECT
        IFNULL(SUM(monto), 0) AS total_abonos,
        IFNULL(SUM(CASE WHEN metodo_pago = 'efectivo' THEN monto ELSE 0 END), 0)
          AS total_abonos_efectivo,
        IFNULL(SUM(CASE WHEN metodo_pago = 'digital' THEN monto ELSE 0 END), 0)
          AS total_abonos_digital
      FROM Abono_Venta
      WHERE activo = 1 AND date(fecha) = ?
    ''',
      [dia],
    );

    return ResumenVentasDia(
      numVentas: _aInt(ventas.first['num_ventas']),
      totalVentas: _aDouble(ventas.first['total_ventas']),
      totalAbonos: _aDouble(abonos.first['total_abonos']),
      totalAbonosEfectivo: _aDouble(abonos.first['total_abonos_efectivo']),
      totalAbonosDigital: _aDouble(abonos.first['total_abonos_digital']),
    );
  }

  /// Cierre guardado de [fecha], con sus denominaciones y cuentas digitales.
  ///
  /// Devuelve `null` si ese día todavía no tiene un cierre guardado.
  Future<CajaCompleta> obtenerCaja(DateTime fecha) async {
    final db = await dbHelper.database;
    final filas = await db.query(
      'Caja',
      where: 'fecha = ? AND activo = 1',
      whereArgs: [fechaCajaIso(fecha)],
      limit: 1,
    );

    if (filas.isEmpty) {
      return const CajaCompleta();
    }

    final caja = Caja.fromJson(filas.first);
    final idCaja = caja.id;
    if (idCaja == null) {
      return CajaCompleta(caja: caja);
    }

    final denominaciones = await db.query(
      'Caja_Denominacion',
      where: 'id_caja = ? AND activo = 1',
      whereArgs: [idCaja],
    );
    final cuentas = await db.query(
      'Caja_Cuenta',
      where: 'id_caja = ? AND activo = 1',
      whereArgs: [idCaja],
    );
    final movimientos = await db.query(
      'Caja_Movimiento',
      where: 'id_caja = ? AND activo = 1',
      whereArgs: [idCaja],
      orderBy: 'id_movimiento ASC',
    );

    final cantidades = <int, int>{};
    for (final fila in denominaciones) {
      final detalle = CajaDenominacion.fromJson(fila);
      cantidades[detalle.denominacion] = detalle.cantidad;
    }

    final saldosCuenta = <int, double>{};
    for (final fila in cuentas) {
      final detalle = CajaCuenta.fromJson(fila);
      saldosCuenta[detalle.idCuenta] = detalle.saldo;
    }

    return CajaCompleta(
      caja: caja,
      cantidades: cantidades,
      saldosCuenta: saldosCuenta,
      movimientos: movimientos.map(CajaMovimiento.fromJson).toList(),
    );
  }

  /// Crea o reemplaza el cierre de [fecha].
  ///
  /// Los totales se calculan aquí a partir del conteo para que la base de
  /// datos siempre quede consistente, aunque la interfaz envíe otro valor.
  /// El cierre queda bloqueado después de guardarlo.
  Future<int> guardarCaja({
    required DateTime fecha,
    required ResumenVentasDia resumen,
    required Map<int, int> cantidades,
    required Map<int, double> saldosCuenta,
    double fondoInicial = 0,
    List<CajaMovimiento> movimientos = const [],
    BaseValidacionCaja baseValidacion = BaseValidacionCaja.ventas,
    String? notas,
    String? motivoDiferencia,
  }) async {
    final totalEfectivo = cantidades.entries.fold<double>(
      0,
      (total, entrada) => total + entrada.key * entrada.value,
    );
    final totalDigital = saldosCuenta.values.fold<double>(
      0,
      (total, saldo) => total + saldo,
    );
    final totalIngresos = movimientos
        .where((movimiento) => movimiento.tipo == TipoMovimientoCaja.ingreso)
        .fold<double>(0, (total, movimiento) => total + movimiento.monto);
    final totalRetiros = movimientos
        .where((movimiento) => movimiento.tipo == TipoMovimientoCaja.retiro)
        .fold<double>(0, (total, movimiento) => total + movimiento.monto);
    final totalGastos = movimientos
        .where((movimiento) => movimiento.tipo == TipoMovimientoCaja.gasto)
        .fold<double>(0, (total, movimiento) => total + movimiento.monto);
    final base = baseValidacion == BaseValidacionCaja.ventas
        ? resumen.totalVentas
        : resumen.totalAbonos;
    final esperado =
        base + fondoInicial + totalIngresos - totalRetiros - totalGastos;
    final diferencia = totalEfectivo + totalDigital - esperado;
    final fechaIso = fechaCajaIso(fecha);
    final ahora = DateTime.now().toIso8601String();

    return dbHelper.transaction<int>((txn) async {
      final existentes = await txn.query(
        'Caja',
        columns: ['id_caja', 'bloqueada'],
        where: 'fecha = ?',
        whereArgs: [fechaIso],
        limit: 1,
      );

      if (existentes.isNotEmpty && _aInt(existentes.first['bloqueada']) == 1) {
        throw StateError(
          'El cierre de caja está bloqueado. Desbloquéalo para editarlo.',
        );
      }

      final datos = {
        'fecha': fechaIso,
        'total_ventas': resumen.totalVentas,
        'total_abonos': resumen.totalAbonos,
        'total_efectivo': totalEfectivo,
        'total_digital': totalDigital,
        'diferencia': diferencia,
        'fondo_inicial': fondoInicial,
        'base_validacion': baseValidacion.value,
        'bloqueada': 1,
        'notas': _textoONulo(notas),
        'motivo_diferencia': _textoONulo(motivoDiferencia),
        'activo': 1,
        'deleted_at': null,
        'updated_at': ahora,
      };

      final int idCaja;
      if (existentes.isEmpty) {
        idCaja = await txn.insert('Caja', datos);
      } else {
        idCaja = _aInt(existentes.first['id_caja']);
        await txn.update(
          'Caja',
          datos,
          where: 'id_caja = ?',
          whereArgs: [idCaja],
        );
      }

      await txn.delete(
        'Caja_Denominacion',
        where: 'id_caja = ?',
        whereArgs: [idCaja],
      );
      await txn.delete(
        'Caja_Cuenta',
        where: 'id_caja = ?',
        whereArgs: [idCaja],
      );
      await txn.delete(
        'Caja_Movimiento',
        where: 'id_caja = ?',
        whereArgs: [idCaja],
      );

      for (final entrada in cantidades.entries) {
        if (entrada.value <= 0) continue;
        await txn.insert('Caja_Denominacion', {
          'id_caja': idCaja,
          'denominacion': entrada.key,
          'cantidad': entrada.value,
          'activo': 1,
          'updated_at': ahora,
        });
      }

      for (final entrada in saldosCuenta.entries) {
        if (entrada.value.abs() < 0.005) continue;
        await txn.insert('Caja_Cuenta', {
          'id_caja': idCaja,
          'id_cuenta': entrada.key,
          'saldo': entrada.value,
          'activo': 1,
          'updated_at': ahora,
        });
      }

      for (final movimiento in movimientos) {
        if (movimiento.monto <= 0) continue;
        await txn.insert('Caja_Movimiento', {
          'id_caja': idCaja,
          'tipo': movimiento.tipo.value,
          'monto': movimiento.monto,
          'nota': _textoONulo(movimiento.nota),
          'activo': 1,
          'updated_at': ahora,
        });
      }

      return idCaja;
    });
  }

  /// Permite editar un cierre guardado y bloqueado.
  ///
  /// Devuelve `true` si encontró el cierre de [fecha].
  Future<bool> desbloquearCaja(DateTime fecha) async {
    final db = await dbHelper.database;
    final filas = await db.update(
      'Caja',
      {'bloqueada': 0, 'updated_at': DateTime.now().toIso8601String()},
      where: 'fecha = ? AND activo = 1',
      whereArgs: [fechaCajaIso(fecha)],
    );
    return filas > 0;
  }

  /// Cierres guardados, del más reciente al más antiguo.
  Future<List<Caja>> historial({int limite = 60}) async {
    final db = await dbHelper.database;
    final filas = await db.query(
      'Caja',
      where: 'activo = 1',
      orderBy: 'fecha DESC',
      limit: limite,
    );
    return filas.map(Caja.fromJson).toList();
  }

  static int _aInt(dynamic valor) {
    if (valor is num) return valor.toInt();
    return int.tryParse(valor?.toString() ?? '') ?? 0;
  }

  static double _aDouble(dynamic valor) {
    if (valor is num) return valor.toDouble();
    return double.tryParse(valor?.toString() ?? '') ?? 0;
  }

  static String? _textoONulo(String? valor) {
    final limpio = valor?.trim();
    return (limpio == null || limpio.isEmpty) ? null : limpio;
  }
}
