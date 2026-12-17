import 'package:cafe_valdivia/services/db_helper.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  group('migración de caja a la versión 17', () {
    late Database database;

    setUp(() async {
      // Esquema de la versión 16: la tabla Caja todavía no tiene fondo ni
      // bloqueo y no existe Caja_Movimiento.
      database = await databaseFactory.openDatabase(
        inMemoryDatabasePath,
        options: OpenDatabaseOptions(
          version: 16,
          singleInstance: false,
          onCreate: (db, version) async {
            await db.execute('''
              CREATE TABLE Caja (
                id_caja INTEGER PRIMARY KEY AUTOINCREMENT,
                fecha TEXT NOT NULL UNIQUE,
                total_ventas REAL NOT NULL DEFAULT 0,
                total_abonos REAL NOT NULL DEFAULT 0,
                total_efectivo REAL NOT NULL DEFAULT 0,
                total_digital REAL NOT NULL DEFAULT 0,
                diferencia REAL NOT NULL DEFAULT 0,
                base_validacion TEXT NOT NULL DEFAULT 'ventas',
                notas TEXT,
                activo INTEGER DEFAULT 1,
                deleted_at TIMESTAMP DEFAULT NULL,
                updated_at TIMESTAMP DEFAULT NULL
              )
            ''');
            await db.insert('Caja', {
              'fecha': '2026-03-01',
              'total_ventas': 2000,
            });
          },
        ),
      );
    });

    tearDown(() async {
      if (database.isOpen) await database.close();
    });

    test('agrega fondo, bloqueo y la tabla de movimientos', () async {
      await DatabaseHelper().testOnUpgrade(database, 16, 17);

      final columnas = await database.rawQuery('PRAGMA table_info(Caja)');
      final nombres = columnas.map((fila) => fila['name']).toSet();
      expect(nombres, containsAll(['fondo_inicial', 'bloqueada']));

      final tablas = await database.rawQuery(
        "SELECT name FROM sqlite_master WHERE type = 'table' "
        "AND name = 'Caja_Movimiento'",
      );
      expect(tablas, hasLength(1));

      // Los cierres existentes quedan bloqueados.
      final cierre = await database.query('Caja');
      expect(cierre.single['bloqueada'], 1);
      expect(cierre.single['fondo_inicial'], 0);
    });

    test('se puede volver a ejecutar sin duplicar columnas', () async {
      await DatabaseHelper().testOnUpgrade(database, 16, 17);
      await DatabaseHelper().testOnUpgrade(database, 16, 17);

      final columnas = await database.rawQuery('PRAGMA table_info(Caja)');
      final nombres = columnas.map((fila) => fila['name']).toList();
      expect(
        nombres.where((nombre) => nombre == 'fondo_inicial'),
        hasLength(1),
      );
      expect(nombres.where((nombre) => nombre == 'bloqueada'), hasLength(1));
    });
  });

  group('migración de inventario a la versión 19', () {
    late Database database;

    setUp(() async {
      // Esquema de la versión 18: Articulo no tiene stock_minimo y la vista de
      // inventario usa el umbral fijo de 10.
      database = await databaseFactory.openDatabase(
        inMemoryDatabasePath,
        options: OpenDatabaseOptions(
          version: 18,
          singleInstance: false,
          onCreate: (db, version) async {
            await db.execute('''
              CREATE TABLE Unidad_Medida (
                id_unidad INTEGER PRIMARY KEY AUTOINCREMENT,
                nombre TEXT NOT NULL,
                activo INTEGER DEFAULT 1
              )
            ''');
            await db.execute('''
              CREATE TABLE Articulo (
                id_articulo INTEGER PRIMARY KEY AUTOINCREMENT,
                nombre TEXT NOT NULL,
                descripcion TEXT,
                tipo TEXT NOT NULL DEFAULT 'INSUMO',
                id_unidad INTEGER NOT NULL,
                costo_unitario REAL DEFAULT 0.0,
                precio_venta REAL DEFAULT 0.0,
                stock REAL DEFAULT 0.0,
                activo INTEGER DEFAULT 1,
                deleted_at TIMESTAMP DEFAULT NULL,
                updated_at TIMESTAMP DEFAULT NULL
              )
            ''');
            await db.insert('Unidad_Medida', {
              'id_unidad': 1,
              'nombre': 'Kilogramos',
              'activo': 1,
            });
            await db.insert('Articulo', {
              'id_articulo': 1,
              'nombre': 'Harina',
              'tipo': 'INSUMO',
              'id_unidad': 1,
              'stock': 5.0,
              'activo': 1,
            });
          },
        ),
      );
    });

    tearDown(() async {
      if (database.isOpen) await database.close();
    });

    test('agrega stock_minimo y la vista usa el umbral configurado', () async {
      await DatabaseHelper().testOnUpgrade(database, 18, 19);

      final columnas = await database.rawQuery('PRAGMA table_info(Articulo)');
      final nombres = columnas.map((fila) => fila['name']).toSet();
      expect(nombres, contains('stock_minimo'));

      await database.execute(
        'UPDATE Articulo SET stock_minimo = 10 WHERE id_articulo = 1',
      );
      final filas = await database.query('v_inventario_stock');
      expect(filas.single['estado_stock'], 'BAJO');
      expect(filas.single['stock_minimo'], 10.0);
    });

    test('se puede volver a ejecutar sin duplicar columnas', () async {
      await DatabaseHelper().testOnUpgrade(database, 18, 19);
      await DatabaseHelper().testOnUpgrade(database, 18, 19);

      final columnas = await database.rawQuery('PRAGMA table_info(Articulo)');
      final nombres = columnas.map((fila) => fila['name']).toList();
      expect(nombres.where((nombre) => nombre == 'stock_minimo'), hasLength(1));
    });
  });

  group('migración de inventario a la versión 20', () {
    late Database database;

    setUp(() async {
      // Esquema de la versión 19: aún no existe el historial de ajustes.
      database = await databaseFactory.openDatabase(
        inMemoryDatabasePath,
        options: OpenDatabaseOptions(
          version: 19,
          singleInstance: false,
          onCreate: (db, version) async {
            await db.execute('''
              CREATE TABLE Articulo (
                id_articulo INTEGER PRIMARY KEY AUTOINCREMENT,
                nombre TEXT NOT NULL,
                stock REAL DEFAULT 0.0,
                activo INTEGER DEFAULT 1
              )
            ''');
            await db.insert('Articulo', {
              'id_articulo': 1,
              'nombre': 'Harina',
              'stock': 5.0,
              'activo': 1,
            });
          },
        ),
      );
    });

    tearDown(() async {
      if (database.isOpen) await database.close();
    });

    test('crea la tabla de ajustes y permite registrar historial', () async {
      await DatabaseHelper().testOnUpgrade(database, 19, 20);

      final columnas = await database.rawQuery(
        'PRAGMA table_info(Ajuste_Inventario)',
      );
      final nombres = columnas.map((fila) => fila['name']).toSet();
      expect(
        nombres,
        containsAll([
          'id_ajuste',
          'id_articulo',
          'tipo',
          'cantidad',
          'stock_anterior',
          'stock_nuevo',
          'nota',
          'fecha',
        ]),
      );

      final id = await database.insert('Ajuste_Inventario', {
        'id_articulo': 1,
        'tipo': 'MERMA',
        'cantidad': -1.5,
        'stock_anterior': 5.0,
        'stock_nuevo': 3.5,
        'fecha': '2026-04-01T10:00:00.000Z',
        'activo': 1,
      });
      expect(id, greaterThan(0));

      const tiposInvalidos = 'CONTEO_FISICO_INVALIDO';
      await expectLater(
        database.insert('Ajuste_Inventario', {
          'id_articulo': 1,
          'tipo': tiposInvalidos,
          'cantidad': -1.0,
          'stock_anterior': 3.5,
          'stock_nuevo': 2.5,
          'fecha': '2026-04-01T11:00:00.000Z',
          'activo': 1,
        }),
        throwsA(isA<DatabaseException>()),
      );
    });

    test('se puede volver a ejecutar sin fallar', () async {
      await DatabaseHelper().testOnUpgrade(database, 19, 20);
      await DatabaseHelper().testOnUpgrade(database, 19, 20);

      final tablas = await database.rawQuery(
        "SELECT name FROM sqlite_master WHERE type = 'table' "
        "AND name = 'Ajuste_Inventario'",
      );
      expect(tablas, hasLength(1));
    });
  });
}
