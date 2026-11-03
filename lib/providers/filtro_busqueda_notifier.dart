import 'package:cafe_valdivia/core/models/tipo_busqueda.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'filtro_busqueda_notifier.g.dart';

@Riverpod(keepAlive: true)
class FiltroBusquedaNotifier extends _$FiltroBusquedaNotifier {
  @override
  FiltroBusqueda build() {
    return const FiltroBusqueda();
  }

  void actualizarQuery(String query) {
    state = state.copyWith(query: query);
  }

  void actualizarFechaInicial(DateTime fechaInicial) {
    state = state.copyWith(fechaInicial: fechaInicial);
  }

  void actualizarFechaFinal(DateTime fechaFinal) {
    state = state.copyWith(fechaFinal: fechaFinal);
  }

  void actualizarRangoFecha(DateTime fechaInicial, DateTime fechaFinal) {
    state = state.copyWith(fechaInicial: fechaInicial, fechaFinal: fechaFinal);
  }

  void limpiarFecha() {
    state = state.copyWith(fechaInicial: null, fechaFinal: null);
  }

  void toggleFiltro(TipoBusqueda filtro) {
    state = state.toggleFiltro(filtro);
  }

  void agregarFiltro(TipoBusqueda filtro) {
    state = state.agregarFiltro(filtro);
  }

  void removerFiltro(TipoBusqueda filtro) {
    state = state.removerFiltro(filtro);
  }

  /// Cicla el filtro de pagado: null -> true (pagados) -> false (no pagados) -> null
  void togglePagado() {
    if (state.pagado == null) {
      state = state.copyWith(pagado: true); // solo pagados
    } else if (state.pagado == true) {
      state = state.copyWith(pagado: false); // solo no pagados
    } else {
      state = state.copyWith(clearPagado: true); // todos
    }
  }

  void setPagado(bool? value) {
    if (value == null) {
      state = state.copyWith(clearPagado: true);
    } else {
      state = state.copyWith(pagado: value);
    }
  }

  void limpiar() {
    state = const FiltroBusqueda();
  }
}
