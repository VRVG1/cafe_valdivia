import 'package:cafe_valdivia/core/models/rango_fechas.dart';
import 'package:cafe_valdivia/core/utils/logger.dart';
import 'package:cafe_valdivia/providers/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Providers de la vista de estadísticas.
///
/// Se definen sin `@riverpod` a propósito: así no hay que ejecutar
/// `build_runner` ni sobrescribir los archivos `.g.dart` del proyecto.

/// Serie de todos los periodos con movimientos, para la gráfica histórica.
final movimientoHistoricoProvider = FutureProvider<List<Map<String, dynamic>>>((
  ref,
) async {
  final repo = ref.watch(movimientoRepositoryProvider);
  return repo.movimientoHistorico().catchError((Object error) {
    appLogger.e(error);
    return <Map<String, dynamic>>[];
  });
});

/// Productos más vendidos por monto dentro de un rango de fechas.
final topProductosProvider =
    FutureProvider.family<List<Map<String, dynamic>>, RangoFechas>((
      ref,
      rango,
    ) async {
      final repo = ref.watch(movimientoRepositoryProvider);
      return repo.topProductos(rango: rango).catchError((Object error) {
        appLogger.e(error);
        return <Map<String, dynamic>>[];
      });
    });

/// Clientes con mayor monto de ventas dentro de un rango de fechas.
final topClientesProvider =
    FutureProvider.family<List<Map<String, dynamic>>, RangoFechas>((
      ref,
      rango,
    ) async {
      final repo = ref.watch(movimientoRepositoryProvider);
      return repo.topClientes(rango: rango).catchError((Object error) {
        appLogger.e(error);
        return <Map<String, dynamic>>[];
      });
    });
