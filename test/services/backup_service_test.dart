import 'dart:io';
import 'dart:typed_data';

import 'package:cafe_valdivia/services/backup_service.dart';
import 'package:cafe_valdivia/services/db_helper.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  late Directory tempDir;
  late DatabaseBackupService service;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('cafe_backup_test_');
    service = DatabaseBackupService(directorioTemporal: () async => tempDir);
  });

  tearDown(() async {
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  Future<Uint8List> crearBaseValida({String nombre = 'valida.db'}) async {
    final path = p.join(tempDir.path, nombre);
    final db = await databaseFactory.openDatabase(
      path,
      options: OpenDatabaseOptions(
        version: DatabaseHelper.schemaVersion,
        onCreate: (db, version) => DatabaseHelper().testOnCreate(db, version),
        onConfigure: (db) => DatabaseHelper().testOnConfigure(db),
      ),
    );
    await db.close();
    return File(path).readAsBytes();
  }

  test('acepta una base de datos válida y crea un temporal borrable', () async {
    final bytes = await crearBaseValida();

    final info = await service.prepararImportacion(bytes);

    expect(info.version, DatabaseHelper.schemaVersion);
    expect(info.tamano, bytes.length);
    expect(await info.archivo.exists(), isTrue);

    await info.eliminarTemporal();
    expect(await info.archivo.exists(), isFalse);
  });

  test('rechaza un archivo que no es una base de datos', () async {
    final bytes = Uint8List.fromList(List<int>.filled(64, 7));

    await expectLater(
      service.prepararImportacion(bytes),
      throwsA(isA<Exception>()),
    );
    expect(
      tempDir.listSync().whereType<File>().where(
        (f) => p.basename(f.path).startsWith('cafe_import_'),
      ),
      isEmpty,
    );
  });

  test('rechaza una copia de una versión más nueva', () async {
    final path = p.join(tempDir.path, 'futura.db');
    final db = await databaseFactory.openDatabase(
      path,
      options: OpenDatabaseOptions(
        version: DatabaseHelper.schemaVersion,
        onCreate: (db, version) => DatabaseHelper().testOnCreate(db, version),
        onConfigure: (db) => DatabaseHelper().testOnConfigure(db),
      ),
    );
    await db.execute('PRAGMA user_version = 99');
    await db.close();

    final bytes = await File(path).readAsBytes();
    await expectLater(
      service.prepararImportacion(bytes),
      throwsA(
        predicate((error) => error.toString().contains('versión más nueva')),
      ),
    );
  });

  test('rechaza una base sin las tablas de la aplicación', () async {
    final path = p.join(tempDir.path, 'otra.db');
    final db = await databaseFactory.openDatabase(
      path,
      options: OpenDatabaseOptions(
        version: DatabaseHelper.schemaVersion,
        onCreate: (db, version) async {
          await db.execute('CREATE TABLE Otra (id INTEGER PRIMARY KEY)');
        },
        onConfigure: (db) => DatabaseHelper().testOnConfigure(db),
      ),
    );
    await db.close();

    final bytes = await File(path).readAsBytes();
    await expectLater(
      service.prepararImportacion(bytes),
      throwsA(
        predicate(
          (error) => error.toString().contains('No parece una base de datos'),
        ),
      ),
    );
  });
}
