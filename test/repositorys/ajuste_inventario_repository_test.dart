import 'package:cafe_valdivia/core/models/ajuste_inventario.dart';
import 'package:cafe_valdivia/core/models/articulo.dart';
import 'package:cafe_valdivia/core/models/unidad_medida.dart';
import 'package:cafe_valdivia/core/utils/exceptions.dart';
import 'package:cafe_valdivia/repositorys/ajuste_inventario_repository.dart';
import 'package:cafe_valdivia/repositorys/articulo_repository.dart';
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

  group('AjusteInventarioRepository', () {
    late DatabaseHelper dbHelper;
    late Database database;
    late ArticuloRepository articuloRepo;
    late AjusteInventarioRepository repo;
    late int articuloId;

    setUp(() async {
      final path = p.join(
        inMemoryDatabasePath,
        'test_ajuste_inventario_repository.db',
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
      repo = AjusteInventarioRepository(dbHelper);

      final unidadId = await unidadRepo.create(
        const UnidadMedida(nombre: 'Kilogramos'),
      );
      articuloId = await articuloRepo.create(
        Articulo(
          nombre: 'Café en grano',
          tipo: ArticuloTipo.insumo,
          idUnidad: unidadId,
          costoUnitario: 20,
          precioVenta: 40,
          stock: 100,
        ),
      );
    });

    tearDown(() async {
      await database.close();
    });

    test('merma descuenta stock y deja historial con delta negativo', () async {
      await repo.registrar(
        idArticulo: articuloId,
        tipo: AjusteInventarioTipo.merma,
        cantidad: 12.5,
        nota: 'Merma por humedad',
        fecha: DateTime.parse('2026-04-01T10:00:00.000Z'),
      );

      final articulo = await articuloRepo.getById(articuloId);
      expect(articulo.stock, 87.5);

      final ajustes = await repo.getPorArticulo(articuloId);
      expect(ajustes, hasLength(1));
      expect(ajustes.single.tipo, AjusteInventarioTipo.merma);
      expect(ajustes.single.cantidad, -12.5);
      expect(ajustes.single.stockAnterior, 100);
      expect(ajustes.single.stockNuevo, 87.5);
      expect(ajustes.single.nota, 'Merma por humedad');
    });

    test('consumo interno descuenta stock', () async {
      await repo.registrar(
        idArticulo: articuloId,
        tipo: AjusteInventarioTipo.consumoInterno,
        cantidad: 10,
      );

      final articulo = await articuloRepo.getById(articuloId);
      expect(articulo.stock, 90);
      final ajustes = await repo.getPorArticulo(articuloId);
      expect(ajustes.single.cantidad, -10);
    });

    test('conteo físico fija el stock y guarda la diferencia', () async {
      await repo.registrar(
        idArticulo: articuloId,
        tipo: AjusteInventarioTipo.conteoFisico,
        cantidad: 94.5,
      );

      final articulo = await articuloRepo.getById(articuloId);
      expect(articulo.stock, 94.5);
      final ajustes = await repo.getPorArticulo(articuloId);
      expect(ajustes.single.tipo, AjusteInventarioTipo.conteoFisico);
      expect(ajustes.single.cantidad, -5.5);
      expect(ajustes.single.stockAnterior, 100);
      expect(ajustes.single.stockNuevo, 94.5);
    });

    test('historial se devuelve más reciente primero', () async {
      await repo.registrar(
        idArticulo: articuloId,
        tipo: AjusteInventarioTipo.merma,
        cantidad: 1,
        fecha: DateTime.parse('2026-04-01T10:00:00.000Z'),
      );
      await repo.registrar(
        idArticulo: articuloId,
        tipo: AjusteInventarioTipo.consumoInterno,
        cantidad: 2,
        fecha: DateTime.parse('2026-04-03T10:00:00.000Z'),
      );

      final ajustes = await repo.getPorArticulo(articuloId);
      expect(
        ajustes.map((a) => a.tipo).toList(),
        [
          AjusteInventarioTipo.consumoInterno,
          AjusteInventarioTipo.merma,
        ],
      );
    });

    test('rechaza ajustes que dejarían stock negativo', () async {
      expect(
        () => repo.registrar(
          idArticulo: articuloId,
          tipo: AjusteInventarioTipo.merma,
          cantidad: 101,
        ),
        throwsA(isA<ArgumentError>()),
      );

      final articulo = await articuloRepo.getById(articuloId);
      expect(articulo.stock, 100);
      expect(await repo.getPorArticulo(articuloId), isEmpty);
    });

    test('rechaza artículo inexistente', () async {
      expect(
        () => repo.registrar(
          idArticulo: 9999,
          tipo: AjusteInventarioTipo.merma,
          cantidad: 1,
        ),
        throwsA(isA<RegistroNoEncontradoException>()),
      );
    });
  });
}
