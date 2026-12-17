import 'package:cafe_valdivia/core/models/converters.dart';
import 'package:cafe_valdivia/core/models/receta_costo.dart';
import 'package:cafe_valdivia/core/models/receta_detalle.dart';
import 'package:cafe_valdivia/repositorys/base_repository.dart';
import 'package:cafe_valdivia/services/db_helper.dart';
import 'package:cafe_valdivia/core/models/receta.dart';
import 'package:sqflite/sqflite.dart';

class RecetaRepository extends BaseRepository<Receta> {
  @override
  final DatabaseHelper dbHelper;
  @override
  final String tableName = 'Receta';
  @override
  final String idColumn = 'id_receta';

  RecetaRepository(this.dbHelper);

  @override
  Receta fromJson(Map<String, dynamic> map) => Receta.fromJson(map);

  @override
  Map<String, dynamic> toJson(Receta entity) => entity.toJson();

  @override
  int? getId(Receta entity) => entity.id;

  Future<List<Receta>> search(String query) async {
    return getAll(
      where: 'LOWER(nombre) LIKE ?',
      whereArgs: ['%${query.toLowerCase()}%'],
    );
  }

  Future<int> registrarNuevaReceta({
    required Receta receta,
    required List<RecetaDetalle> detalles,
  }) async {
    return await dbHelper.transaction<int>((txn) async {
      final recetaMap = sanitizeMapForDb(receta.toJson());
      recetaMap['activo'] = 1;
      final int recetaId = await txn.insert(
        tableName,
        recetaMap,
        conflictAlgorithm: ConflictAlgorithm.rollback,
      );

      for (final detalle in detalles) {
        final copy = sanitizeMapForDb(detalle.toJson());
        copy['id_receta'] = recetaId;
        await txn.insert(
          'Receta_Detalle',
          copy,
          conflictAlgorithm: ConflictAlgorithm.rollback,
        );
      }

      return recetaId;
    });
  }

  Future<List<RecetaDetalle>> getRecetaDetalles(int recetaId) async {
    final result = await dbHelper.query(
      'Receta_Detalle',
      where: 'id_receta = ?',
      whereArgs: [recetaId],
    );
    return result.map(RecetaDetalle.fromJson).toList();
  }

  /// Desglose de costos de la receta desde `v_recetas_detalle`.
  ///
  /// El costo de cada componente usa el `costo_unitario` actual del insumo.
  Future<List<RecetaCosto>> getCostos(int recetaId) async {
    final result = await dbHelper.query(
      'v_recetas_detalle',
      where: 'id_receta = ?',
      whereArgs: [recetaId],
      orderBy: 'componente ASC',
    );
    return result.map(RecetaCosto.fromJson).toList();
  }

  /// Costo estimado de una unidad del producto final de la receta.
  ///
  /// Devuelve null si la receta no tiene componentes o no tiene cantidad base.
  Future<double?> getCostoUnitarioProducto(int recetaId) async {
    final costos = await getCostos(recetaId);
    if (costos.isEmpty) return null;
    final base = costos.first.cantidadBase;
    if (base <= 0) return null;
    return costos.first.costoTotalRecetaEstimado / base;
  }

  Future<void> updateReceta({
    required Receta receta,
    required List<RecetaDetalle> detalles,
  }) async {
    await dbHelper.transaction<void>((txn) async {
      await txn.update(
        tableName,
        sanitizeMapForDb(receta.toJson()),
        where: '$idColumn = ?',
        whereArgs: [receta.id],
      );

      await txn.delete(
        'Receta_Detalle',
        where: 'id_receta = ?',
        whereArgs: [receta.id],
      );

      for (final detalle in detalles) {
        final copy = sanitizeMapForDb(detalle.toJson());
        copy['id_receta'] = receta.id;
        await txn.insert(
          'Receta_Detalle',
          copy,
          conflictAlgorithm: ConflictAlgorithm.rollback,
        );
      }
    });
  }
}
