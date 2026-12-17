import 'package:cafe_valdivia/core/models/ajuste_inventario.dart';
import 'package:cafe_valdivia/repositorys/ajuste_inventario_repository.dart';
import 'package:cafe_valdivia/providers/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Repositorio de ajustes de inventario.
final ajusteInventarioRepositoryProvider =
    Provider<AjusteInventarioRepository>((ref) {
  return AjusteInventarioRepository(ref.watch(databaseHelperProvider));
});

/// Historial de ajustes de un artículo, más reciente primero.
final ajustesPorArticuloProvider =
    FutureProvider.family<List<AjusteInventario>, int>((ref, idArticulo) async {
  final repo = ref.watch(ajusteInventarioRepositoryProvider);
  return repo.getPorArticulo(idArticulo);
});
