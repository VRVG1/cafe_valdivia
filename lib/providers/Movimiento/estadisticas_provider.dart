import 'package:cafe_valdivia/core/models/rango_fechas.dart';
import 'package:cafe_valdivia/core/utils/logger.dart';
import 'package:cafe_valdivia/providers/Venta/venta_notifier.dart';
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

/// Unidades vendidas dentro de un rango. Se usa en los totales de Año e
/// Histórico, donde las filas mensuales no incluyen cantidades.
final unidadesVendidasProvider = FutureProvider.family<double, RangoFechas>((
  ref,
  rango,
) async {
  final repo = ref.watch(movimientoRepositoryProvider);
  return repo.unidadesVendidas(rango: rango).catchError((Object error) {
    appLogger.e(error);
    return 0.0;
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

/// Ingreso, costo y ganancia real del rango. Se refresca al registrar ventas.
final resumenRentabilidadProvider =
    FutureProvider.family<Map<String, double>, RangoFechas>((ref, rango) async {
      ref.watch(ventaProvider);
      final repo = ref.watch(movimientoRepositoryProvider);
      return repo.resumenRentabilidad(rango: rango).catchError((Object error) {
        appLogger.e(error);
        return <String, double>{};
      });
    });

/// Margen por producto vendido dentro del rango.
final rentabilidadPorProductoProvider =
    FutureProvider.family<List<Map<String, dynamic>>, RangoFechas>((
      ref,
      rango,
    ) async {
      ref.watch(ventaProvider);
      final repo = ref.watch(movimientoRepositoryProvider);
      return repo.rentabilidadPorProducto(rango: rango).catchError((
        Object error,
      ) {
        appLogger.e(error);
        return <Map<String, dynamic>>[];
      });
    });
