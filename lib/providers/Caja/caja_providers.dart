import 'package:cafe_valdivia/core/models/caja.dart';
import 'package:cafe_valdivia/providers/app_reload_provider.dart';
import 'package:cafe_valdivia/providers/providers.dart';
import 'package:cafe_valdivia/repositorys/caja_repository.dart';
import 'package:cafe_valdivia/repositorys/cuenta_digital_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Repositorio de cierres de caja.
final cajaRepositoryProvider = Provider<CajaRepository>((ref) {
  return CajaRepository(ref.watch(databaseHelperProvider));
});

/// Repositorio del catálogo de bancos, tarjetas y billeteras.
final cuentaDigitalRepositoryProvider = Provider<CuentaDigitalRepository>((
  ref,
) {
  return CuentaDigitalRepository(ref.watch(databaseHelperProvider));
});

/// Cierres de caja guardados. Se invalida después de guardar uno nuevo.
final historialCajaProvider = FutureProvider<List<Caja>>((ref) async {
  ref.watch(appReloadProvider);
  return ref.watch(cajaRepositoryProvider).historial();
});
