import 'package:cafe_valdivia/core/models/abono_venta.dart';
import 'package:cafe_valdivia/core/utils/logger.dart';
import 'package:cafe_valdivia/providers/providers.dart';
import 'package:cafe_valdivia/repositorys/abono_venta_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provider del repositorio de abonos. Se define aquí, sin `@riverpod`, para
/// no tener que ejecutar `build_runner`.
final abonoVentaRepositoryProvider = Provider<AbonoVentaRepository>((ref) {
  return AbonoVentaRepository(ref.watch(databaseHelperProvider));
});

/// Historial de abonos de una venta, del más reciente al más antiguo.
final abonosVentaProvider = FutureProvider.family<List<AbonoVenta>, int>((
  ref,
  idVenta,
) async {
  final repo = ref.watch(abonoVentaRepositoryProvider);
  return repo.obtenerPorVenta(idVenta).catchError((Object error) {
    appLogger.e(error);
    return <AbonoVenta>[];
  });
});

/// Totales de una venta: total, abonado y saldo pendiente.
final saldoVentaProvider = FutureProvider.family<Map<String, double>, int>((
  ref,
  idVenta,
) async {
  final repo = ref.watch(abonoVentaRepositoryProvider);
  return repo.saldo(idVenta).catchError((Object error) {
    appLogger.e(error);
    return <String, double>{'total': 0, 'abonado': 0, 'saldo': 0};
  });
});

/// Ventas de un cliente que aún tienen saldo por cobrar.
final cuentasPorCobrarProvider =
    FutureProvider.family<List<Map<String, dynamic>>, int>((
      ref,
      idCliente,
    ) async {
      final repo = ref.watch(abonoVentaRepositoryProvider);
      return repo.cuentasPorCobrar(idCliente).catchError((Object error) {
        appLogger.e(error);
        return <Map<String, dynamic>>[];
      });
    });
