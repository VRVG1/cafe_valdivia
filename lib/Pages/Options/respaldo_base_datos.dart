import 'dart:io';

import 'package:cafe_valdivia/Components/snack_bar_message.dart';
import 'package:cafe_valdivia/providers/app_reload_provider.dart';
import 'package:cafe_valdivia/providers/navigation_provider.dart';
import 'package:cafe_valdivia/services/backup_service.dart';
import 'package:cafe_valdivia/services/db_helper.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class RespaldoBaseDatos extends ConsumerStatefulWidget {
  const RespaldoBaseDatos({super.key});

  @override
  ConsumerState<RespaldoBaseDatos> createState() => _RespaldoBaseDatosState();
}

class _RespaldoBaseDatosState extends ConsumerState<RespaldoBaseDatos> {
  static final _servicio = DatabaseBackupService();

  bool _procesando = false;
  String _rutaDb = '';
  String _tamanoDb = '';

  Future<String> get _rutaDbActual => DatabaseHelper.resolveDatabasePath();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _cargarInfoDb());
  }

  String _tamanoLegible(int bytes) {
    if (bytes >= 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(2)} MB';
    }
    return '${(bytes / 1024).toStringAsFixed(1)} KB';
  }

  Future<void> _cargarInfoDb() async {
    final ruta = await _rutaDbActual;
    final file = File(ruta);
    final tamano = await file.exists()
        ? _tamanoLegible(await file.length())
        : 'No existe';
    if (!mounted) return;
    setState(() {
      _rutaDb = ruta;
      _tamanoDb = tamano;
    });
  }

  String _ubicacionLegible(Uri uri) {
    return uri.scheme == 'file' ? uri.toFilePath() : uri.toString();
  }

  Future<void> _exportar() async {
    if (_procesando) return;

    final cs = Theme.of(context).colorScheme;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Exportar base de datos'),
        content: const Text(
          'Se creará una copia de respaldo con los datos actuales.\n\n'
          'A continuación elegí dónde guardarla.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(
              'Exportar',
              style: TextStyle(color: cs.onErrorContainer),
            ),
          ),
        ],
      ),
    );
    if (confirm != true || !mounted) return;

    setState(() => _procesando = true);
    try {
      final bytes = await _servicio.exportar();
      final timestamp = DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());
      final nombre = 'cafe_sales_backup_$timestamp.db';

      final destino = await FilePicker.saveFile(
        dialogTitle: 'Guardar copia de la base de datos',
        fileName: nombre,
        bytes: bytes,
        mimeType: 'application/octet-stream',
      );

      if (!mounted) return;
      if (destino == null) {
        showCustomSnackBar(context: context, mensaje: 'Exportación cancelada');
        return;
      }

      showCustomSnackBar(
        context: context,
        mensaje: 'Base de datos exportada en:\n${_ubicacionLegible(destino)}',
      );
    } catch (e) {
      if (mounted) {
        showCustomSnackBar(
          context: context,
          mensaje: 'Error al exportar: $e',
          isError: true,
        );
      }
    } finally {
      if (mounted) {
        setState(() => _procesando = false);
        await _cargarInfoDb();
      }
    }
  }

  Future<void> _importar() async {
    if (_procesando) return;

    PlatformFile? elegido;
    try {
      elegido = await FilePicker.pickFile(
        dialogTitle: 'Seleccionar base de datos',
        type: FileType.any,
      );
    } catch (e) {
      if (mounted) {
        showCustomSnackBar(
          context: context,
          mensaje: 'No se pudo abrir el selector de archivos: $e',
          isError: true,
        );
      }
      return;
    }
    if (elegido == null || !mounted) return;

    setState(() => _procesando = true);
    try {
      final bytes = await elegido.readAsBytes();
      final info = await _servicio.prepararImportacion(bytes);

      if (!mounted) {
        await info.eliminarTemporal();
        return;
      }

      final cs = Theme.of(context).colorScheme;
      final tamanoLegible = _tamanoLegible(info.tamano);
      final confirm = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Importar base de datos'),
          content: Text(
            'Se reemplazará la base de datos actual con:\n\n'
            '${elegido!.name}\n'
            'Versión del esquema: v${info.version}\n'
            'Tamaño: $tamanoLegible\n\n'
            'Esta acción no se puede deshacer.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text(
                'Importar',
                style: TextStyle(color: cs.onErrorContainer),
              ),
            ),
          ],
        ),
      );

      if (confirm != true) {
        await info.eliminarTemporal();
        return;
      }

      await _servicio.aplicarImportacion(info);
      if (!mounted) return;

      // La base cambió: se fuerza el remontaje de la sección visible y se
      // vuelve al inicio para que todo consulte los datos importados.
      ref.read(appReloadProvider.notifier).reload();
      ref.read(navigationProvider.notifier).goTo(0);
      showCustomSnackBar(
        context: context,
        mensaje: 'Base de datos importada correctamente',
      );
      Navigator.of(context).popUntil((route) => route.isFirst);
    } catch (e) {
      if (mounted) {
        showCustomSnackBar(
          context: context,
          mensaje: 'Error al importar: $e',
          isError: true,
        );
      }
    } finally {
      if (mounted) setState(() => _procesando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Center(child: Text('Respaldo de Base de datos')),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: ListTile(
                leading: Icon(Icons.storage_rounded, color: cs.primary),
                title: const Text('Base de datos actual'),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Text(_rutaDb, style: tt.bodySmall),
                    const SizedBox(height: 4),
                    Text('Tamaño: $_tamanoDb', style: tt.bodySmall),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _procesando ? null : _exportar,
              icon: const Icon(Icons.upload_file_rounded),
              label: const Text('Exportar base de datos'),
            ),
            const SizedBox(height: 12),
            FilledButton.tonalIcon(
              onPressed: _procesando ? null : _importar,
              icon: const Icon(Icons.download_rounded),
              label: const Text('Importar base de datos'),
            ),
            if (_procesando) ...[
              const SizedBox(height: 24),
              const LinearProgressIndicator(),
            ],
            const SizedBox(height: 24),
            Text(
              'Exportar abre el selector de archivos para elegir dónde guardar '
              'la copia. Importar permite elegir un archivo .db, .sqlite o '
              '.sqlite3 y reemplaza los datos actuales.',
              style: tt.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
