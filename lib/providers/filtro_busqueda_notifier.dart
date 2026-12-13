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

  /// Cicla el filtro de ventas: todos -> pagados -> no pagados -> pendientes.
  void togglePagado() {
    state = state.copyWith(filtroVenta: state.filtroVenta.siguiente);
  }

  void setFiltroVenta(FiltroVenta filtroVenta) {
    state = state.copyWith(filtroVenta: filtroVenta);
  }

  void limpiar() {
    state = const FiltroBusqueda();
  }
}
