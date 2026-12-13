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
}
