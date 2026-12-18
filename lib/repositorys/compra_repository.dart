import 'package:cafe_valdivia/core/utils/exceptions.dart';
import 'package:cafe_valdivia/core/models/converters.dart';
import 'package:cafe_valdivia/repositorys/articulo_repository.dart';
import 'package:cafe_valdivia/repositorys/base_repository.dart';
import 'package:cafe_valdivia/services/db_helper.dart';
import 'package:cafe_valdivia/core/models/compra.dart';
import 'package:cafe_valdivia/core/models/detalle_compra.dart';
import 'package:cafe_valdivia/repositorys/proveedor_repository.dart';
import 'package:sqflite/sqflite.dart';

class CompraRepository extends BaseRepository<Compra> {
  @override
  final DatabaseHelper dbHelper;
  @override
  final String tableName = 'Compra';
  @override
  final String idColumn = 'id_compra';

  final ProveedorRepository proveedorRepo;
  final ArticuloRepository articuloRepo;

  CompraRepository(this.dbHelper, this.proveedorRepo, this.articuloRepo);
  @override
  Compra fromJson(Map<String, dynamic> map) => Compra.fromJson(map);

  @override
  Map<String, dynamic> toJson(Compra entity) => entity.toJson();

  @override
  int? getId(Compra entity) => entity.id;

  Future<int> registrarNuevaCompra({
    required Compra compra,
    required List<DetalleCompra> detallesCompra,
  }) async {
    return await dbHelper.transaction<int>((txn) async {
      // Insertar compra principal
      final Map<String, dynamic> compraMap = sanitizeMapForDb(compra.toJson());
      compraMap['activo'] = 1;
      compraMap['updated_at'] = DateTime.now().toIso8601String();
      final int compraId = await txn.insert(
        tableName,
        compraMap,
        conflictAlgorithm: ConflictAlgorithm.rollback,
      );

      // Insertar detalles
      for (final detalle in detallesCompra) {
        final copyDetalleCompra = sanitizeMapForDb(detalle.toJson());
        copyDetalleCompra['id_compra'] = compraId;

        await txn.insert(
          'Detalle_Compra',
          copyDetalleCompra,
          conflictAlgorithm: ConflictAlgorithm.rollback,
        );
      }

      // El precio realmente pagado (el que el usuario pudo modificar en el
      // formulario) pasa a ser el costo de referencia del artículo, para que la
      // siguiente compra no parta de un precio viejo. Se hace dentro de la
      // misma transacción: si algo falla, no queda el costo desactualizado.
      for (final detalle in detallesCompra) {
        await txn.update(
          'Articulo',
          {
            'costo_unitario': detalle.precioUnitarioCompra,
            'updated_at': DateTime.now().toIso8601String(),
          },
          where: 'id_articulo = ?',
          whereArgs: [detalle.idArticulo],
        );
      }

      return compraId;
    });
  }

  Future<Map<String, dynamic>> getFullCompra(int compraId) async {
    final db = await dbHelper.database;
    final List<Map<String, dynamic>> result = await db.query(
      'V_Compra_Detallada',
      where: 'id_compra = ?',
      whereArgs: [compraId],
    );

    if (result.isEmpty) {
      throw RegistroNoEncontradoException("Compra con ID: $compraId");
    }

    double total = result.fold(
      0.0,
      (sum, subtotal) => sum + (subtotal['subtotal'] as num),
    );

    final firstRow = result.first;

    return {
      'id_compra': firstRow['id_compra'],
      'fecha': firstRow['fecha'],
      'pagado': firstRow['pagado'],
      'nombre_proveedor': firstRow['nombre_proveedor'],
      'total': total.toStringAsFixed(2),
      // Pasamos el resultado completo como los "detalles"comprano
      'detalles': result,
    };
  }

  Future<List<Map<String, dynamic>>> getAllDetalles() async {
    final maps = await dbHelper.query(tableName, orderBy: 'fecha DESC');
    return await Future.wait(
      maps.map((map) async {
        return await getFullCompra(map['id_compra'] as int);
      }),
    );
  }

  Future<List<Compra>> getAllOnlyCompra({
    String? where,
    List<Object?>? whereArgs,
  }) async {
    final result = await dbHelper.query(
      tableName,
      where: where,
      whereArgs: whereArgs,
    );
    return result.map(fromJson).toList();
  }

  Future<int> markAsPaid(int compraId) async {
    return await dbHelper.transaction((txn) async {
      return await txn.update(
        tableName,
        {
          'pagado': 1,
          'fecha': DateTime.now().toIso8601String(),
          'updated_at': DateTime.now().toIso8601String(),
        },
        where: '$idColumn = ?',
        whereArgs: [compraId],
      );
    });
  }

  Future<int> markAsUnpaid(int compraId) async {
    return await dbHelper.transaction((txn) async {
      return await txn.update(
        tableName,
        {
          'pagado': 0,
          'fecha': DateTime.now().toIso8601String(),
          'updated_at': DateTime.now().toIso8601String(),
        },
        where: '$idColumn = ?',
        whereArgs: [compraId],
      );
    });
  }

  Future<List<Map<String, dynamic>>> getAllNombreProveedorFiltrado({
    String? where,
    List<Object?>? whereArgs,
    String? start,
    String? end,
    String? pattern,
  }) async {
    final db = await dbHelper.database;
    final List<Map<String, dynamic>> result;
    if (start != null && end != null && pattern == null) {
      result = await db.query(
        "v_compras_list",
        where: '(fecha >= ? AND fecha <= ?)',
        whereArgs: [start, end],
        orderBy: "FECHA DESC",
      );
    } else if (pattern != null && start == null && end == null) {
      result = await db.query(
        "v_compras_list",
        where: '(nombre_proveedor LIKE ? OR total_compra LIKE ?)',
        whereArgs: ["%$pattern%", "%$pattern%"],
        orderBy: "FECHA DESC",
      );
    } else {
      result = await db.query(
        "v_compras_list",
        where:
            where ??
            '(fecha >= ? AND fecha <= ?) AND (nombre_proveedor LIKE ? OR total_compra LIKE ?)',
        whereArgs: whereArgs ?? [start, end, "%$pattern%", "%$pattern%"],
        orderBy: "FECHA DESC",
      );
    }

    if (result.isEmpty) {
      throw RegistroNoEncontradoException("No se encuentran registros");
    }

    return List<Map<String, dynamic>>.from(result);
  }

  Future<List<Map<String, dynamic>>> getAllNombreProveedor() async {
    final db = await dbHelper.database;
    final List<Map<String, dynamic>> result;
    result = await db.query("v_compras_list", orderBy: "FECHA DESC");

    if (result.isEmpty) {
      throw RegistroNoEncontradoException("No se encuentran registros");
    }

    return List<Map<String, dynamic>>.from(result);
  }

  Future<List<Map<String, dynamic>>> comprasPorDia(
    String fechaInicio,
    String fechaFin,
  ) async {
    final db = await dbHelper.database;
    return await db.rawQuery(
      '''
    SELECT fecha, dia, num_compras, total_cantidad, total_compra
    FROM V_Compras_Por_Dia
    WHERE fecha BETWEEN ? AND ?
    ORDER BY fecha
  ''',
      [fechaInicio, fechaFin],
    );
  }
}
