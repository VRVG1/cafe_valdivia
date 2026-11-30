import 'dart:io';
import 'dart:typed_data';

import 'package:cafe_valdivia/services/db_helper.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

/// Copia validada de una base de datos lista para importar.
///
/// El archivo temporal se crea en el directorio temporal de la app. Quien
/// reciba esta instancia debe llamar a [eliminarTemporal] si al final decide no
/// importar la copia.
class DatabaseBackupInfo {
  const DatabaseBackupInfo({
    required this.archivo,
    required this.version,
    required this.tamano,
  });

  final File archivo;
  final int version;
  final int tamano;

  Future<void> eliminarTemporal() async {
    try {
      if (await archivo.exists()) await archivo.delete();
    } catch (_) {
      // El archivo temporal se limpia en el próximo arranque si no se pudo
      // borrar ahora; no debe romper el flujo de importación.
    }
  }
}

/// Exportación e importación de la base de datos local.
///
/// La exportación cierra la base para que SQLite vuelque cualquier cambio que
/// esté en el WAL antes de leer el archivo. La importación valida la copia
/// (integridad, tablas y versión), reemplaza el archivo y deja una copia de
/// seguridad del original hasta confirmar que la nueva base abre bien.
class DatabaseBackupService {
  DatabaseBackupService({Future<Directory> Function()? directorioTemporal})
    : _directorioTemporal = directorioTemporal ?? getTemporaryDirectory;

  final Future<Directory> Function() _directorioTemporal;

  /// Devuelve los bytes de una copia consistente de la base actual.
  Future<Uint8List> exportar() async {
    await DatabaseHelper().closeAndReset();
    final ruta = await DatabaseHelper.resolveDatabasePath();
    final archivo = File(ruta);
    if (!await archivo.exists()) {
      throw Exception('No se encontró la base de datos');
    }
    return archivo.readAsBytes();
  }

  /// Guarda [bytes] en un archivo temporal y comprueba que sea una base de
  /// datos SQLite íntegra de esta aplicación.
  Future<DatabaseBackupInfo> prepararImportacion(Uint8List bytes) async {
    if (bytes.isEmpty) {
      throw Exception('El archivo está vacío');
    }

    final dir = await _directorioTemporal();
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    final temporal = File(
      p.join(
        dir.path,
        'cafe_import_${DateTime.now().microsecondsSinceEpoch}.db',
      ),
    );
    await temporal.writeAsBytes(bytes, flush: true);

    Database? db;
    var valido = false;
    try {
      db = await databaseFactory.openDatabase(
        temporal.path,
        options: OpenDatabaseOptions(readOnly: true),
      );

      final integridad = await db.rawQuery('PRAGMA integrity_check');
      final estado = integridad.isEmpty
          ? ''
          : '${integridad.first.values.first}';
      if (estado.toLowerCase() != 'ok') {
        throw Exception('La copia está dañada (integridad: $estado)');
      }

      final version = _aVersion(
        (await db.rawQuery('PRAGMA user_version')).first.values.first,
      );
      if (version <= 0) {
        throw Exception('La copia no tiene una versión de esquema válida');
      }
      if (version > DatabaseHelper.schemaVersion) {
        throw Exception(
          'La copia es de una versión más nueva (v$version) que esta app '
          '(v${DatabaseHelper.schemaVersion})',
        );
      }

      final tablas = await db.rawQuery(
        "SELECT name FROM sqlite_master WHERE type = 'table'",
      );
      final nombres = tablas.map((fila) => '${fila['name']}').toSet();
      const requeridas = [
        'Unidad_Medida',
        'Cliente',
        'Articulo',
        'Venta',
        'Detalle_Venta',
      ];
      final faltantes = requeridas.where((tabla) => !nombres.contains(tabla));
      if (faltantes.isNotEmpty) {
        throw Exception(
          'No parece una base de datos de Cafe Valdivia '
          '(faltan: ${faltantes.join(', ')})',
        );
      }

      valido = true;
      return DatabaseBackupInfo(
        archivo: temporal,
        version: version,
        tamano: bytes.length,
      );
    } finally {
      try {
        await db?.close();
      } catch (_) {}
      if (!valido) {
        try {
          if (await temporal.exists()) await temporal.delete();
        } catch (_) {}
      }
    }
  }

  /// Reemplaza la base actual por la copia validada y aplica las migraciones
  /// necesarias. Si algo falla, restaura la base anterior.
  Future<void> aplicarImportacion(DatabaseBackupInfo info) async {
    final destinoPath = await DatabaseHelper.resolveDatabasePath();
    final destino = File(destinoPath);
    final respaldo = File('$destinoPath.import_backup');

    final dir = destino.parent;
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }

    await DatabaseHelper().closeAndReset();
    await _borrarSiExiste(respaldo);

    final teniaOriginal = await destino.exists();
    if (teniaOriginal) {
      await destino.copy(respaldo.path);
    }

    try {
      await info.archivo.copy(destino.path);
      await _eliminarResiduos(destinoPath);
      await _verificarApertura();
      await _eliminarResiduos(destinoPath);
      await _borrarSiExiste(respaldo);
    } catch (_) {
      await DatabaseHelper().closeAndReset();
      await _borrarSiExiste(destino);
      if (teniaOriginal && await respaldo.exists()) {
        await respaldo.copy(destino.path);
      }
      await _eliminarResiduos(destinoPath);
      rethrow;
    } finally {
      await info.eliminarTemporal();
    }
  }

  /// Abre la base recién copiada con el esquema actual. Esto aplica las
  /// migraciones pendientes y confirma que la copia realmente se puede usar.
  Future<void> _verificarApertura() async {
    final db = await DatabaseHelper().database;
    try {
      final integridad = await db.rawQuery('PRAGMA integrity_check');
      final estado = integridad.isEmpty
          ? ''
          : '${integridad.first.values.first}';
      if (estado.toLowerCase() != 'ok') {
        throw Exception('La base importada está dañada ($estado)');
      }
    } finally {
      await DatabaseHelper().closeAndReset();
    }
  }

  Future<void> _eliminarResiduos(String ruta) async {
    for (final sufijo in ['-wal', '-shm']) {
      await _borrarSiExiste(File('$ruta$sufijo'));
    }
  }

  Future<void> _borrarSiExiste(File archivo) async {
    try {
      if (await archivo.exists()) await archivo.delete();
    } catch (_) {}
  }

  static int _aVersion(dynamic valor) {
    if (valor is int) return valor;
    return int.tryParse('${valor ?? ''}') ?? 0;
  }
}
