import 'package:cafe_valdivia/core/models/abono_venta.dart';
import 'package:cafe_valdivia/core/utils/exceptions.dart';
import 'package:cafe_valdivia/repositorys/base_repository.dart';
import 'package:cafe_valdivia/services/db_helper.dart';
import 'package:sqflite/sqflite.dart';

/// Abonos parciales de una venta.
///
/// El campo `Venta.pagado` se recalcula desde los abonos dentro de la misma
/// transacción, de modo que no pueda quedar desincronizado.
class AbonoVentaRepository extends BaseRepository<AbonoVenta> {
  AbonoVentaRepository(this.dbHelper);

  @override
  final DatabaseHelper dbHelper;

  @override
  final String tableName = 'Abono_Venta';

  @override
  final String idColumn = 'id_abono';

  @override
  String get entityName => 'Abono de venta';

  @override
  AbonoVenta fromJson(Map<String, dynamic> map) => AbonoVenta.fromJson(map);

  @override
  Map<String, dynamic> toJson(AbonoVenta entity) => entity.toJson();

  @override
  int? getId(AbonoVenta entity) => entity.id;

  Future<List<AbonoVenta>> obtenerPorVenta(int idVenta) async {
    final filas = await dbHelper.query(
      tableName,
      where: 'id_venta = ? AND activo = 1',
      whereArgs: [idVenta],
      orderBy: 'fecha DESC, id_abono DESC',
    );
    return filas.map(fromJson).toList();
  }

  Future<Map<String, double>> saldo(int idVenta) async {
    final db = await dbHelper.database;
    final filas = await db.rawQuery(
      'SELECT total, abonado, saldo FROM v_ventas_saldo WHERE id_venta = ?',
      [idVenta],
    );
    if (filas.isEmpty) {
      throw RegistroNoEncontradoException('Venta con ID: $idVenta');
    }
    return {
      'total': _aDouble(filas.first['total']),
      'abonado': _aDouble(filas.first['abonado']),
      'saldo': _aDouble(filas.first['saldo']),
    };
  }

  /// Ventas de un cliente que todavía tienen saldo pendiente.
  Future<List<Map<String, dynamic>>> cuentasPorCobrar(int idCliente) async {
    final db = await dbHelper.database;
    return db.rawQuery(
      '''
      SELECT s.id_venta, s.fecha, s.total, s.abonado, s.saldo
      FROM v_ventas_saldo s
      WHERE s.id_cliente = ? AND s.saldo > 0
      ORDER BY s.fecha DESC
    ''',
      [idCliente],
    );
  }

  Future<int> registrar({
    required int idVenta,
    required double monto,
    required DateTime fecha,
    String? nota,
    String metodoPago = 'efectivo',
    int? idCuenta,
  }) async {
    return dbHelper.transaction<int>((txn) async {
      final pendiente = await _saldoEn(txn, idVenta);
      _validarMonto(monto, pendiente);
      final id = await _insertar(
        txn,
        idVenta: idVenta,
        monto: monto,
        fecha: fecha,
        nota: nota,
        metodoPago: metodoPago,
        idCuenta: idCuenta,
      );
      await _actualizarPagado(txn, idVenta);
      return id;
    });
  }

  /// Registra un abono por todo el saldo pendiente. Devuelve 0 si ya estaba
  /// liquidada.
  Future<int> liquidar(int idVenta) async {
    return dbHelper.transaction<int>((txn) async {
      final pendiente = await _saldoEn(txn, idVenta);
      if (pendiente <= 0) return 0;
      final id = await _insertar(
        txn,
        idVenta: idVenta,
        monto: pendiente,
        fecha: DateTime.now(),
        nota: 'Liquidación de saldo',
      );
      await _actualizarPagado(txn, idVenta);
      return id;
    });
  }

  /// Anula un abono (borrado lógico) y recalcula el estado de pago.
  Future<int> anular(int idAbono) async {
    return dbHelper.transaction<int>((txn) async {
      final filas = await txn.query(
        tableName,
        columns: ['id_venta'],
        where: '$idColumn = ? AND activo = 1',
        whereArgs: [idAbono],
        limit: 1,
      );
      if (filas.isEmpty) {
        throw RegistroNoEncontradoException('Abono con ID: $idAbono');
      }
      final idVenta = _aInt(filas.first['id_venta']);
      final resultado = await txn.update(
        tableName,
        {
          'activo': 0,
          'deleted_at': DateTime.now().toIso8601String(),
          'updated_at': DateTime.now().toIso8601String(),
        },
        where: '$idColumn = ?',
        whereArgs: [idAbono],
      );
      await _actualizarPagado(txn, idVenta);
      return resultado;
    });
  }

  Future<int> _insertar(
    Transaction txn, {
    required int idVenta,
    required double monto,
    required DateTime fecha,
    String? nota,
    String metodoPago = 'efectivo',
    int? idCuenta,
  }) {
    final notaLimpia = nota?.trim();
    return txn.insert(tableName, {
      'id_venta': idVenta,
      'monto': monto,
      'fecha': fecha.toIso8601String(),
      'nota': (notaLimpia == null || notaLimpia.isEmpty) ? null : notaLimpia,
      'metodo_pago': metodoPago,
      'id_cuenta': metodoPago == 'digital' ? idCuenta : null,
      'activo': 1,
      'updated_at': DateTime.now().toIso8601String(),
    });
  }

  Future<double> _saldoEn(Transaction txn, int idVenta) async {
    final filas = await txn.rawQuery(
      'SELECT saldo FROM v_ventas_saldo WHERE id_venta = ?',
      [idVenta],
    );
    if (filas.isEmpty) {
      throw RegistroNoEncontradoException('Venta con ID: $idVenta');
    }
    return _aDouble(filas.first['saldo']);
  }

  Future<void> _actualizarPagado(Transaction txn, int idVenta) async {
    final abonos = await txn.rawQuery(
      '''
      SELECT IFNULL(SUM(monto), 0) AS total
      FROM Abono_Venta
      WHERE id_venta = ? AND activo = 1
    ''',
      [idVenta],
    );
    final detalles = await txn.rawQuery(
      '''
      SELECT IFNULL(SUM(cantidad * precio_unitario_venta), 0) AS total
      FROM Detalle_Venta
      WHERE id_venta = ? AND activo = 1
    ''',
      [idVenta],
    );
    final double abonado = _aDouble(abonos.first['total']);
    final double total = _aDouble(detalles.first['total']);
    final int pagado = (total <= 0 || abonado >= total) ? 1 : 0;
    await txn.update(
      'Venta',
      {'pagado': pagado, 'updated_at': DateTime.now().toIso8601String()},
      where: 'id_venta = ?',
      whereArgs: [idVenta],
    );
  }

  void _validarMonto(double monto, double pendiente) {
    if (monto <= 0) {
      throw OperacionInvalidaException('El abono debe ser mayor a cero');
    }
    // Pequeño margen para evitar rechazar 800.00001 contra un saldo de 800.
    if (monto > pendiente + 0.01) {
      throw OperacionInvalidaException(
        'El abono supera el saldo pendiente (${pendiente.toStringAsFixed(2)})',
      );
    }
  }

  static double _aDouble(dynamic valor) {
    if (valor is num) return valor.toDouble();
    return double.tryParse(valor?.toString() ?? '') ?? 0;
  }

  static int _aInt(dynamic valor) {
    if (valor is num) return valor.toInt();
    return int.tryParse(valor?.toString() ?? '') ?? 0;
  }
}
