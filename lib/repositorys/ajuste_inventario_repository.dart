import 'package:cafe_valdivia/core/models/ajuste_inventario.dart';
import 'package:cafe_valdivia/core/utils/exceptions.dart';
import 'package:cafe_valdivia/repositorys/base_repository.dart';
import 'package:cafe_valdivia/services/db_helper.dart';
import 'package:sqflite/sqflite.dart';

/// Historial de ajustes manuales de inventario.
///
/// Cada ajuste se registra en una transacción junto con la actualización del
/// stock del artículo para que historial y existencia no queden desfasados.
class AjusteInventarioRepository extends BaseRepository<AjusteInventario> {
  AjusteInventarioRepository(this.dbHelper);

  @override
  final DatabaseHelper dbHelper;

  @override
  final String tableName = 'Ajuste_Inventario';

  @override
  final String idColumn = 'id_ajuste';

  @override
  String get entityName => 'Ajuste de inventario';

  @override
  AjusteInventario fromJson(Map<String, dynamic> map) =>
      AjusteInventario.fromJson(map);

  @override
  Map<String, dynamic> toJson(AjusteInventario entity) => entity.toJson();

  @override
  int? getId(AjusteInventario entity) => entity.id;

  Future<List<AjusteInventario>> getPorArticulo(int idArticulo) async {
    final rows = await dbHelper.query(
      tableName,
      where: 'id_articulo = ? AND activo = 1',
      whereArgs: [idArticulo],
      orderBy: 'fecha DESC, id_ajuste DESC',
    );
    return rows.map(fromJson).toList();
  }

  /// Registra un ajuste y actualiza el stock del artículo.
  ///
  /// Para [AjusteInventarioTipo.merma] y [AjusteInventarioTipo.consumoInterno],
  /// [cantidad] es la cantidad a descontar (valor positivo).
  /// Para [AjusteInventarioTipo.conteoFisico], [cantidad] es el stock contado.
  Future<int> registrar({
    required int idArticulo,
    required AjusteInventarioTipo tipo,
    required double cantidad,
    String? nota,
    DateTime? fecha,
  }) async {
    if (cantidad.isNaN || cantidad.isInfinite) {
      throw ArgumentError('La cantidad no es válida.');
    }

    return dbHelper.transaction<int>((txn) async {
      final articuloRows = await txn.query(
        'Articulo',
        columns: ['stock', 'activo'],
        where: 'id_articulo = ?',
        whereArgs: [idArticulo],
        limit: 1,
      );
      if (articuloRows.isEmpty) {
        throw RegistroNoEncontradoException('Artículo con ID: $idArticulo');
      }
      final articulo = articuloRows.first;
      if ((articulo['activo'] as num?)?.toInt() != 1) {
        throw RegistroNoEncontradoException('Artículo con ID: $idArticulo');
      }

      final stockAnterior = (articulo['stock'] as num).toDouble();
      final double stockNuevo;
      final double delta;

      if (tipo == AjusteInventarioTipo.conteoFisico) {
        if (cantidad < 0) {
          throw ArgumentError('El stock contado no puede ser negativo.');
        }
        stockNuevo = cantidad;
        delta = stockNuevo - stockAnterior;
      } else {
        if (cantidad <= 0) {
          throw ArgumentError('La cantidad a descontar debe ser mayor a 0.');
        }
        delta = -cantidad;
        stockNuevo = stockAnterior + delta;
      }

      if (stockNuevo < 0) {
        throw ArgumentError(
          'El ajuste dejaría el stock en negativo (${stockNuevo.toStringAsFixed(2)}).',
        );
      }

      final ajuste = AjusteInventario(
        idArticulo: idArticulo,
        tipo: tipo,
        cantidad: delta,
        stockAnterior: stockAnterior,
        stockNuevo: stockNuevo,
        nota: (nota == null || nota.trim().isEmpty) ? null : nota.trim(),
        fecha: fecha ?? DateTime.now(),
      );

      final data = ajuste.toJson();
      data.remove('id_ajuste');
      data['activo'] = 1;
      data['updated_at'] = DateTime.now().toIso8601String();

      final id = await txn.insert(
        tableName,
        data,
        conflictAlgorithm: ConflictAlgorithm.rollback,
      );

      await txn.update(
        'Articulo',
        {
          'stock': stockNuevo,
          'updated_at': DateTime.now().toIso8601String(),
        },
        where: 'id_articulo = ?',
        whereArgs: [idArticulo],
      );

      return id;
    });
  }
}
