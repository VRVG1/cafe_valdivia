import 'package:cafe_valdivia/core/models/rango_fechas.dart';
import 'package:cafe_valdivia/core/utils/meses.dart';
import 'package:cafe_valdivia/services/db_helper.dart';

/// Repositorio de consulta agregada para el resumen de movimientos.
///
/// No extiende [BaseRepository] porque no opera sobre una tabla con entidad,
/// sino sobre la vista agregada `V_Movimiento_Mensual`.
class MovimientoRepository {
  final DatabaseHelper dbHelper;

  MovimientoRepository(this.dbHelper);

  /// Devuelve los movimientos de los 12 meses del año [anio].
  ///
  /// Si [anio] es null se usa el año en curso. La serie siempre incluye los
  /// 12 meses de enero a diciembre: los que no tienen movimientos (por ejemplo
  /// los meses futuros del año en curso) se devuelven con valores en cero.
  Future<List<Map<String, dynamic>>> movimientoMensual({int? anio}) async {
    final db = await dbHelper.database;

    final anioTarget = anio ?? DateTime.now().year;
    final inicio = DateTime(anioTarget, 1, 1);
    final fin = DateTime(anioTarget, 12, 1);

    final filas = await db.rawQuery(
      '''
    SELECT periodo, anio, mes,
           num_ventas, total_ventas,
           num_compras, total_compras
    FROM V_Movimiento_Mensual
    WHERE periodo BETWEEN ? AND ?
    ORDER BY periodo
  ''',
      [_periodo(inicio), _periodo(fin)],
    );

    final Map<String, Map<String, dynamic>> porPeriodo = {
      for (final fila in filas) fila['periodo'] as String: fila,
    };

    final List<Map<String, dynamic>> resultado = [];
    for (int mesNumero = 1; mesNumero <= 12; mesNumero++) {
      final mes = DateTime(anioTarget, mesNumero, 1);
      final periodo = _periodo(mes);
      final fila = Map<String, dynamic>.from(
        porPeriodo[periodo] ??
            <String, dynamic>{
              'periodo': periodo,
              'anio': anioTarget,
              'mes': mesNumero,
              'num_ventas': 0,
              'total_ventas': 0.0,
              'num_compras': 0,
              'total_compras': 0.0,
            },
      );
      // Etiqueta única para filas con y sin movimientos.
      fila['nombre_mes'] = nombreMesCorto(mesNumero);
      resultado.add(fila);
    }

    return resultado;
  }

  /// Devuelve todos los periodos con movimientos, de todos los años.
  ///
  /// A diferencia de [movimientoMensual], no rellena los meses vacíos: la vista
  /// de estadísticas usa esta serie para la gráfica histórica.
  Future<List<Map<String, dynamic>>> movimientoHistorico() async {
    final db = await dbHelper.database;
    final filas = await db.rawQuery('''
    SELECT periodo, anio, mes,
           num_ventas, total_ventas,
           num_compras, total_compras
    FROM V_Movimiento_Mensual
    ORDER BY periodo
  ''');

    return filas.map((fila) {
      final ajustada = Map<String, dynamic>.from(fila);
      final mesNumero = _aInt(fila['mes']);
      final anio = _aInt(fila['anio']);
      ajustada['nombre_mes'] = '${nombreMesCorto(mesNumero)} $anio';
      return ajustada;
    }).toList();
  }

  /// Productos con mayor monto vendido dentro de [rango].
  ///
  /// La etiqueta y los totales se calculan en SQL sobre `V_Venta_Detallada`
  /// para no cargar todas las ventas en memoria.
  Future<List<Map<String, dynamic>>> topProductos({
    required RangoFechas rango,
    int limite = 5,
  }) async {
    final db = await dbHelper.database;
    return db.rawQuery(
      '''
    SELECT nombre_articulo AS nombre,
           SUM(cantidad) AS cantidad,
           COUNT(DISTINCT id_venta) AS num_ventas,
           SUM(subtotal) AS total
    FROM V_Venta_Detallada
    WHERE date(fecha) BETWEEN ? AND ?
    GROUP BY nombre_articulo
    ORDER BY total DESC
    LIMIT ?
  ''',
      [rango.fechaInicio, rango.fechaFin, limite],
    );
  }

  /// Clientes con mayor monto comprado dentro de [rango].
  Future<List<Map<String, dynamic>>> topClientes({
    required RangoFechas rango,
    int limite = 5,
  }) async {
    final db = await dbHelper.database;
    return db.rawQuery(
      '''
    SELECT TRIM(nombre_cliente || ' ' || IFNULL(apellido_cliente, '')) AS nombre,
           COUNT(DISTINCT id_venta) AS num_ventas,
           SUM(subtotal) AS total
    FROM V_Venta_Detallada
    WHERE date(fecha) BETWEEN ? AND ?
    GROUP BY nombre
    ORDER BY total DESC
    LIMIT ?
  ''',
      [rango.fechaInicio, rango.fechaFin, limite],
    );
  }

  /// Unidades vendidas dentro de [rango].
  ///
  /// `V_Movimiento_Mensual` no incluye cantidades, así que esta consulta se
  /// usa para los totales de Año e Histórico (en Semana/Mes ya vienen en las
  /// filas diarias como `total_cantidad`).
  Future<double> unidadesVendidas({required RangoFechas rango}) async {
    final db = await dbHelper.database;
    final filas = await db.rawQuery(
      '''
    SELECT IFNULL(SUM(cantidad), 0) AS total
    FROM V_Venta_Detallada
    WHERE date(fecha) BETWEEN ? AND ?
  ''',
      [rango.fechaInicio, rango.fechaFin],
    );
    return _aDouble(filas.first['total']);
  }

  /// Resumen de utilidad del rango, calculado con el costo guardado en cada
  /// venta (o el costo actual del artículo en ventas anteriores a la v21).
  ///
  /// A diferencia de `ventas - compras`, este valor no considera las compras
  /// del periodo: mide el margen de lo que efectivamente se vendió.
  Future<Map<String, double>> resumenRentabilidad({
    required RangoFechas rango,
  }) async {
    final db = await dbHelper.database;
    final filas = await db.rawQuery(
      '''
    SELECT IFNULL(SUM(ingreso), 0) AS ingreso,
           IFNULL(SUM(costo_estimado), 0) AS costo,
           IFNULL(SUM(ganancia_neta), 0) AS ganancia,
           IFNULL(SUM(CASE WHEN costo_historico = 1 THEN 1 ELSE 0 END), 0) AS con_costo_historico,
           COUNT(*) AS lineas
    FROM v_rentabilidad_ventas
    WHERE date(fecha) BETWEEN ? AND ?
  ''',
      [rango.fechaInicio, rango.fechaFin],
    );
    final fila = filas.first;
    return {
      'ingreso': _aDouble(fila['ingreso']),
      'costo': _aDouble(fila['costo']),
      'ganancia': _aDouble(fila['ganancia']),
      'conCostoHistorico': _aDouble(fila['con_costo_historico']),
      'lineas': _aDouble(fila['lineas']),
    };
  }

  /// Detalle de margen por producto dentro de [rango].
  Future<List<Map<String, dynamic>>> rentabilidadPorProducto({
    required RangoFechas rango,
    int limite = 10,
  }) async {
    final db = await dbHelper.database;
    return db.rawQuery(
      '''
    SELECT id_articulo,
           articulo AS nombre,
           SUM(cantidad) AS cantidad,
           SUM(ingreso) AS ingreso,
           SUM(costo_estimado) AS costo,
           SUM(ganancia_neta) AS ganancia,
           CASE WHEN SUM(ingreso) > 0
             THEN ROUND(SUM(ganancia_neta) * 100.0 / SUM(ingreso), 2)
             ELSE 0 END AS margen_porcentaje
    FROM v_rentabilidad_ventas
    WHERE date(fecha) BETWEEN ? AND ?
    GROUP BY id_articulo, articulo
    ORDER BY ingreso DESC
    LIMIT ?
  ''',
      [rango.fechaInicio, rango.fechaFin, limite],
    );
  }

  static int _aInt(dynamic valor) {
    if (valor is num) return valor.toInt();
    return int.tryParse(valor?.toString() ?? '') ?? 0;
  }

  static double _aDouble(dynamic valor) {
    if (valor is num) return valor.toDouble();
    return double.tryParse(valor?.toString() ?? '') ?? 0;
  }

  static String _periodo(DateTime fecha) =>
      '${fecha.year}-${fecha.month.toString().padLeft(2, '0')}';
}
