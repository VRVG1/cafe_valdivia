import 'dart:collection';

import 'package:cafe_valdivia/core/models/converters.dart';
import 'package:cafe_valdivia/core/models/detalle_venta.dart';
import 'package:cafe_valdivia/core/models/venta.dart';
import 'package:cafe_valdivia/core/utils/exceptions.dart';
import 'package:cafe_valdivia/repositorys/base_repository.dart';
import 'package:cafe_valdivia/repositorys/cliente_repository.dart';
import 'package:cafe_valdivia/services/db_helper.dart';
import 'package:sqflite/sqflite.dart';

class VentaRepository extends BaseRepository<Venta> {
  @override
  final DatabaseHelper dbHelper;
  @override
  final String tableName = 'Venta';
  @override
  final String idColumn = 'id_venta';
  @override
  String get entityName => 'Venta';

  final ClienteRepository clienteRepo;

  VentaRepository(this.dbHelper, this.clienteRepo);

  @override
  Venta fromJson(Map<String, dynamic> map) => Venta.fromJson(map);

  @override
  Map<String, dynamic> toJson(Venta entity) => entity.toJson();

  @override
  int? getId(Venta entity) => entity.id;

  Map<String, dynamic> _ventaToJson(Venta entity) {
    final map = entity.toJson();
    if (map.containsKey('pagado') && map['pagado'] is bool) {
      map['pagado'] = (map['pagado'] as bool) ? 1 : 0;
    }
    return map;
  }

  @override
  Future<int> create(Venta entity) async {
    return await dbHelper.insert(
      tableName,
      sanitizeMapForDb(_ventaToJson(entity)),
    );
  }

  @override
  Future<int> update(Venta entity) async {
    if (entity.id == null) {
      throw OperacionInvalidaException('ID de venta no puede ser nulo');
    }
    return await dbHelper.update(
      tableName,
      sanitizeMapForDb(_ventaToJson(entity)),
      where: '$idColumn = ?',
      whereArgs: [entity.id],
    );
  }

  /// Consolida en una sola línea los detalles que repiten artículo.
  ///
  /// `Detalle_Venta` tiene la restricción `UNIQUE(id_venta, id_articulo)`, así
  /// que no se puede insertar dos veces el mismo artículo en una venta. Cuando
  /// el carrito tiene el mismo producto en varias líneas (por ejemplo, porque
  /// salió de dos exhibiciones distintas), se suman las cantidades y se usa el
  /// precio promedio ponderado para conservar el total de la venta.
  List<DetalleVenta> _consolidarDetalles(List<DetalleVenta> detalles) {
    final Map<int, DetalleVenta> porArticulo = <int, DetalleVenta>{};

    for (final DetalleVenta detalle in detalles) {
      final DetalleVenta? existente = porArticulo[detalle.idArticulo];
      if (existente == null) {
        porArticulo[detalle.idArticulo] = detalle;
        continue;
      }

      final double cantidad = existente.cantidad + detalle.cantidad;
      final double precioPromedio = cantidad == 0
          ? detalle.precioUnitarioVenta
          : ((existente.cantidad * existente.precioUnitarioVenta) +
                    (detalle.cantidad * detalle.precioUnitarioVenta)) /
                cantidad;

      porArticulo[detalle.idArticulo] = existente.copyWith(
        cantidad: cantidad,
        precioUnitarioVenta: precioPromedio,
      );
    }

    return porArticulo.values.toList();
  }

  Future<int> registrarNuevaVenta({
    required Venta venta,
    required List<DetalleVenta> detallesVenta,
  }) async {
    return await dbHelper.transaction<int>((txn) async {
      final ventaMap = sanitizeMapForDb(venta.toJson());
      ventaMap['activo'] = 1;
      ventaMap['updated_at'] = DateTime.now().toIso8601String();
      final ventaId = await txn.insert(
        tableName,
        ventaMap,
        conflictAlgorithm: ConflictAlgorithm.rollback,
      );

      for (final DetalleVenta detalle in _consolidarDetalles(detallesVenta)) {
        final Map<String, dynamic> copyDetalleVenta = sanitizeMapForDb(
          detalle.toJson(),
        );
        copyDetalleVenta['id_venta'] = ventaId;

        await txn.insert(
          'Detalle_Venta',
          copyDetalleVenta,
          conflictAlgorithm: ConflictAlgorithm.rollback,
        );
      }
      return ventaId;
    });
  }

  Future<Map<String, dynamic>> getFullVenta({required int ventaId}) async {
    final db = await dbHelper.database;

    final List<Map<String, dynamic>> result = await db.query(
      "V_Venta_Detallada",
      where: 'id_venta = ?',
      whereArgs: [ventaId],
    );

    if (result.isEmpty) {
      throw RegistroNoEncontradoException("Venta con ID: $ventaId");
    }

    double total = result.fold(
      0.0,
      (sum, subtotal) => sum + (subtotal['subtotal'] as num),
    );

    final infoVenta = {
      'id_venta': result.first['id_venta'],
      'fecha': result.first['fecha'],
      'detalles': result.first['detalles_venta'],
      'pagado': result.first['pagado'],
      'saldo': result.first['saldo'],
      'id_cliente': result.first['id_cliente'],
      'nombre_cliente': result.first['nombre_cliente'],
      'apellido_cliente': result.first['apellido_cliente'],
    };

    return <String, dynamic>{
      'venta': infoVenta,
      'detalles': result,
      'total': total.toStringAsFixed(2),
    };
  }

  Future<List<Map<String, dynamic>>> getFilteredFullVentas({
    String? start,
    String? end,
    String? pattern,
    bool? pagado,
    bool soloPendientes = false,
    bool incluirPendientesEnNoPagados = false,
    String? orderBy,
    String? where,
    List<dynamic>? whereArgs,
  }) async {
    final db = await dbHelper.database;
    final String defaultOrderBy = 'fecha DESC, id_venta DESC';

    List<String> conditions = [];
    List<dynamic> args = [];

    // Si vienen where/whereArgs externos, respétalos como base (compatibilidad)
    if (where != null && where.isNotEmpty) {
      conditions.add('($where)');
      if (whereArgs != null && whereArgs.isNotEmpty) {
        args.addAll(whereArgs);
      }
    }

    // Filtro por rango de fechas
    if (start != null && end != null) {
      conditions.add('(fecha >= ? AND fecha <= ?)');
      args.addAll([start, end]);
    }

    // Filtro por texto (cliente o subtotal)
    if (pattern != null && pattern.isNotEmpty) {
      conditions.add(
        '(nombre_cliente LIKE ? OR apellido_cliente LIKE ? OR CAST(subtotal AS TEXT) LIKE ?)',
      );
      args.addAll([pattern, pattern, pattern]);
    }

    // Filtro por estado de pago. En "No pagados" también se incluyen las
    // ventas con saldo pendiente, aunque su campo `pagado` ya esté marcado.
    if (pagado != null) {
      if (!pagado && incluirPendientesEnNoPagados) {
        conditions.add('(pagado = 0 OR saldo > 0)');
      } else {
        conditions.add('pagado = ?');
        args.add(pagado ? 1 : 0);
      }
    }

    // Ventas que todavía tienen saldo por cobrar.
    if (soloPendientes) {
      conditions.add('saldo > 0');
    }

    String? finalWhere = conditions.isEmpty ? null : conditions.join(' AND ');

    final List<Map<String, dynamic>> result = await db.query(
      'V_Venta_Detallada',
      where: finalWhere,
      whereArgs: args.isEmpty ? null : args,
      orderBy: orderBy ?? defaultOrderBy,
    );

    if (result.isEmpty) {
      throw RegistroNoEncontradoException("No se encuentran registros");
    }

    final LinkedHashMap<int, List<Map<String, dynamic>>> agrupadas =
        LinkedHashMap();
    final List<int> ordenIds = [];

    for (final row in result) {
      final idVenta = row['id_venta'] as int;
      if (!agrupadas.containsKey(idVenta)) {
        ordenIds.add(idVenta);
        agrupadas[idVenta] = <Map<String, dynamic>>[];
      }
      agrupadas[idVenta]!.add(row);
    }

    final List<Map<String, dynamic>> ventas = [];
    for (final idVenta in ordenIds) {
      final rows = agrupadas[idVenta];
      if (rows == null || rows.isEmpty) {
        continue;
      }

      double total = rows.fold(
        0.0,
        (sum, subtotal) => sum + (subtotal['subtotal'] as num),
      );

      final infoVenta = {
        'id_venta': rows.first['id_venta'],
        'fecha': rows.first['fecha'],
        'detalles': rows.first['detalles_venta'],
        'pagado': rows.first['pagado'],
        'saldo': rows.first['saldo'],
        'id_cliente': rows.first['id_cliente'],
        'nombre_cliente': rows.first['nombre_cliente'],
        'apellido_cliente': rows.first['apellido_cliente'],
      };

      ventas.add({
        'venta': infoVenta,
        'detalles': rows,
        'total': total.toStringAsFixed(2),
      });
    }

    return ventas;
  }

  Future<List<Map<String, dynamic>>> getAllFullVentas() async {
    try {
      return await getFilteredFullVentas();
    } on RegistroNoEncontradoException {
      return [];
    }
  }

  Future<List<Map<String, dynamic>>> ventasPorDia(
    String fechaInicio,
    String fechaFin,
  ) async {
    final db = await dbHelper.database;
    return await db.rawQuery(
      '''
    SELECT dia, orden, num_ventas, total_cantidad, total_venta
    FROM V_Ventas_Por_Dia
    WHERE fecha BETWEEN ? AND ?
    ORDER BY orden
  ''',
      [fechaInicio, fechaFin],
    );
  }

  Future<int> markAsPaid(int ventaId) async {
    return await dbHelper.update(
      tableName,
      {'pagado': 1, 'updated_at': DateTime.now().toIso8601String()},
      where: '$idColumn = ?',
      whereArgs: [ventaId],
    );
  }

  Future<int> markAsUnpaid(int ventaId) async {
    return await dbHelper.update(
      tableName,
      {'pagado': 0, 'updated_at': DateTime.now().toIso8601String()},
      where: '$idColumn = ?',
      whereArgs: [ventaId],
    );
  }

  Future<int> markAsNulled(int ventaId) async {
    return await dbHelper.update(
      tableName,
      {
        'estado': VentaEstado.cancelado.value,
        'updated_at': DateTime.now().toIso8601String(),
      },
      where: '$idColumn = ?',
      whereArgs: [ventaId],
    );
  }
}
