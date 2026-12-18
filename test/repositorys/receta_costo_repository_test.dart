import 'package:cafe_valdivia/core/models/articulo.dart';
import 'package:cafe_valdivia/core/models/receta.dart';
import 'package:cafe_valdivia/core/models/receta_detalle.dart';
import 'package:cafe_valdivia/core/models/unidad_medida.dart';
import 'package:cafe_valdivia/repositorys/articulo_repository.dart';
import 'package:cafe_valdivia/repositorys/receta_repository.dart';
import 'package:cafe_valdivia/repositorys/unidad_medida_repository.dart';
import 'package:cafe_valdivia/services/db_helper.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  group('RecetaRepository.getCostos', () {
    late DatabaseHelper dbHelper;
    late Database database;
    late ArticuloRepository articuloRepo;
    late RecetaRepository repo;
    late int recetaId;
    late Articulo azucar;

    setUp(() async {
      final path = p.join(
        inMemoryDatabasePath,
        'test_receta_costo_repository.db',
      );
      await databaseFactory.deleteDatabase(path);
      database = await openDatabase(
        path,
        version: DatabaseHelper.schemaVersion,
        onCreate: (db, version) async {
          await DatabaseHelper().testOnCreate(db, version);
        },
        onConfigure: (db) async {
          await DatabaseHelper().testOnConfigure(db);
        },
      );
      dbHelper = DatabaseHelper();
      dbHelper.setMockDatabase(database);

      final unidadRepo = UnidadMedidaRepository(dbHelper);
      articuloRepo = ArticuloRepository(dbHelper, unidadRepo);
      repo = RecetaRepository(dbHelper);

      final unidadId = await unidadRepo.create(
        const UnidadMedida(nombre: 'Kilogramos'),
      );
      azucar = Articulo(
        nombre: 'Azúcar',
        tipo: ArticuloTipo.insumo,
        idUnidad: unidadId,
        costoUnitario: 10,
        precioVenta: 20,
        stock: 100,
      );
      final azucarId = await articuloRepo.create(azucar);
      azucar = await articuloRepo.getById(azucarId);
      final cafeId = await articuloRepo.create(
        Articulo(
          nombre: 'Café',
          tipo: ArticuloTipo.insumo,
          idUnidad: unidadId,
          costoUnitario: 50,
          precioVenta: 20,
          stock: 100,
        ),
      );
      final productoId = await articuloRepo.create(
        Articulo(
          nombre: 'Café endulzado',
          tipo: ArticuloTipo.producto,
          idUnidad: unidadId,
          costoUnitario: 0,
          precioVenta: 20,
          stock: 0,
        ),
      );

      recetaId = await repo.registrarNuevaReceta(
        receta: Receta(
          idArticuloProducto: productoId,
          nombre: 'Café endulzado',
          cantidad_base: 10,
        ),
        detalles: [
          RecetaDetalle(
            idReceta: 0,
            idArticulo: azucarId,
            cantidad: 2,
            idUnidad: unidadId,
          ),
          RecetaDetalle(
            idReceta: 0,
            idArticulo: cafeId,
            cantidad: 1,
            idUnidad: unidadId,
          ),
        ],
      );
    });

    tearDown(() async {
      await database.close();
    });

    test('devuelve el desglose con el costo de cada componente', () async {
      final costos = await repo.getCostos(recetaId);

      expect(costos, hasLength(2));
      expect(costos.map((c) => c.componente).toList(), ['Azúcar', 'Café']);
      expect(costos.first.costoUnitarioActual, 10);
      expect(costos.first.costoComponente, 20);
      expect(costos.last.costoComponente, 50);
      expect(costos.first.costoTotalRecetaEstimado, 70);
    });

    test('calcula el costo por unidad del producto final', () async {
      expect(await repo.getCostoUnitarioProducto(recetaId), 7);
    });

    test('usa el costo actual del insumo', () async {
      await articuloRepo.update(azucar.copyWith(costoUnitario: 12));

      final costos = await repo.getCostos(recetaId);
      expect(costos.first.costoComponente, 24);
      expect(costos.first.costoTotalRecetaEstimado, 74);
      expect(await repo.getCostoUnitarioProducto(recetaId), 7.4);
    });

    test('devuelve vacío para una receta inexistente', () async {
      expect(await repo.getCostos(9999), isEmpty);
      expect(await repo.getCostoUnitarioProducto(9999), isNull);
    });
  });
}
