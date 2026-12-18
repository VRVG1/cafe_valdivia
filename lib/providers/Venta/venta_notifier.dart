import 'package:cafe_valdivia/core/models/tipo_busqueda.dart';
import 'package:cafe_valdivia/core/models/venta.dart';
import 'package:cafe_valdivia/core/models/detalle_venta.dart';
import 'package:cafe_valdivia/core/models/rango_fechas.dart';
import 'package:cafe_valdivia/core/utils/logger.dart';
import 'package:cafe_valdivia/providers/Articulo/articulo_provider.dart';
import 'package:cafe_valdivia/providers/Venta/abono_provider.dart';
import 'package:cafe_valdivia/providers/filtro_busqueda_notifier.dart';
import 'package:cafe_valdivia/providers/providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'venta_notifier.g.dart';

@riverpod
class VentaNotifier extends _$VentaNotifier {
  @override
  Future<List<Map<String, dynamic>>> build() async {
    final repo = ref.watch(ventaRepositoryProvider);
    return repo.getAllFullVentas();
  }

  Future<int> create(Venta venta, List<DetalleVenta> detallesVenta) async {
    final int result = await ref
        .read(ventaRepositoryProvider)
        .registrarNuevaVenta(venta: venta, detallesVenta: detallesVenta);
    if (!ref.mounted) return result;
    ref.invalidateSelf();
    // La venta descontó stock, por lo que hay que recalcular las alertas.
    ref.invalidate(articuloProviderProvider);
    await future;
    return result;
  }

  Future<Map<String, dynamic>> getFullVenta(int idVenta) async {
    return await ref
        .read(ventaRepositoryProvider)
        .getFullVenta(ventaId: idVenta);
  }

  Future<void> markAsPaid(int idVenta) async {
    await ref.read(ventaRepositoryProvider).markAsPaid(idVenta);
    if (!ref.mounted) return;
    ref.invalidate(ventaDetalladaProvider);
    ref.invalidateSelf();
    await future;
  }

  Future<void> markAsUnpaid(int idVenta) async {
    await ref.read(ventaRepositoryProvider).markAsUnpaid(idVenta);
    if (!ref.mounted) return;
    ref.invalidate(ventaDetalladaProvider);
    ref.invalidateSelf();
    await future;
  }

  Future<void> markAsNulled(int idVenta) async {
    await ref.read(ventaRepositoryProvider).markAsNulled(idVenta);
    if (!ref.mounted) return;
    ref.invalidateSelf();
    await future;
  }

  /// Registra un abono parcial y recalcula el estado `pagado` de la venta.
  Future<int> registrarAbono(
    int idVenta, {
    required double monto,
    required DateTime fecha,
    String? nota,
    String metodoPago = 'efectivo',
    int? idCuenta,
  }) async {
    final id = await ref.read(abonoVentaRepositoryProvider).registrar(
      idVenta: idVenta,
      monto: monto,
      fecha: fecha,
      nota: nota,
      metodoPago: metodoPago,
      idCuenta: idCuenta,
    );
    _invalidarAbonos(idVenta);
    return id;
  }

  /// Abona el saldo restante de una venta.
  Future<int> liquidarSaldo(int idVenta) async {
    final id = await ref.read(abonoVentaRepositoryProvider).liquidar(idVenta);
    _invalidarAbonos(idVenta);
    return id;
  }

  /// Anula un abono por error de carga, recalculando el saldo y el estado.
  Future<int> anularAbono(int idAbono, int idVenta) async {
    final filas = await ref.read(abonoVentaRepositoryProvider).anular(idAbono);
    _invalidarAbonos(idVenta);
    return filas;
  }

  void _invalidarAbonos(int idVenta) {
    if (!ref.mounted) return;
    ref.invalidate(abonosVentaProvider(idVenta));
    ref.invalidate(saldoVentaProvider(idVenta));
    ref.invalidate(cuentasPorCobrarProvider);
    ref.invalidate(ventaDetalladaProvider);
    ref.invalidateSelf();
  }
}

@riverpod
Future<Map<String, dynamic>> ventaDetallada(Ref ref, int id) async {
  final repository = ref.watch(ventaRepositoryProvider);
  return repository.getFullVenta(ventaId: id);
}

@riverpod
Future<List<Map<String, dynamic>>> ventasPorDia(
  Ref ref,
  RangoFechas rango,
) async {
  ref.watch(ventaProvider);
  final repo = ref.watch(ventaRepositoryProvider);
  return repo.ventasPorDia(rango.fechaInicio, rango.fechaFin).catchError((
    error,
  ) {
    appLogger.e(error);
    return <Map<String, dynamic>>[];
  });
}

@riverpod
Future<List<Map<String, dynamic>>> ventasfiltrados(Ref ref) async {
  ref.watch(ventaProvider);
  final repo = ref.watch(ventaRepositoryProvider);
  final filtro = ref.watch(filtroBusquedaProvider);
  final String query = filtro.getQuery();
  final bool tieneFecha = filtro.tieneFiltro(TipoBusqueda.fecha);
  final bool tienePagado =
      filtro.tieneFiltro(TipoBusqueda.pagado) ||
      filtro.filtroVenta != FiltroVenta.todos;
  final bool tieneQuery = query.trim().isNotEmpty;
  final String? pattern = tieneQuery ? "%$query%" : null;

  String? start;
  String? end;
  if (tieneFecha) {
    start = filtro.fechaInicialIso;
    end = filtro.fechaFinalIso;
  }

  // Si no hay ningún filtro, devolvemos todo
  if (!tieneQuery && !tieneFecha && !tienePagado) {
    return repo.getAllFullVentas();
  }

  final result = repo
      .getFilteredFullVentas(
        start: start,
        end: end,
        pattern: pattern,
        pagado: filtro.pagado,
        soloPendientes: filtro.filtroVenta == FiltroVenta.pendientes,
        incluirPendientesEnNoPagados:
            filtro.filtroVenta == FiltroVenta.noPagados,
      )
      .catchError((error) {
        appLogger.e(error);
        return <Map<String, dynamic>>[];
      });
  return result;
}

// @riverpod
// Future<
