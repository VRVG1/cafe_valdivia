import 'dart:math' as math;

import 'package:cafe_valdivia/Components/carta_resume.dart';
import 'package:cafe_valdivia/Components/error_view.dart';
import 'package:cafe_valdivia/Components/grafica_barras_movimientos.dart';
import 'package:cafe_valdivia/Components/loading_view.dart';
import 'package:cafe_valdivia/Components/resumen_fila.dart';
import 'package:cafe_valdivia/Components/snack_bar_message.dart';
import 'package:cafe_valdivia/Pages/Home/grafica_mensual.dart';
import 'package:cafe_valdivia/Pages/Home/reporte_estadisticas_pdf.dart';
import 'package:cafe_valdivia/core/models/rango_fechas.dart';
import 'package:cafe_valdivia/core/models/tipo_movimiento.dart';
import 'package:cafe_valdivia/core/theme/app_constants.dart';
import 'package:cafe_valdivia/core/utils/format_currency.dart';
import 'package:cafe_valdivia/core/utils/rango_fechas_util.dart';
import 'package:cafe_valdivia/core/utils/semana_actual.dart';
import 'package:cafe_valdivia/providers/Compra/compra_notifier.dart';
import 'package:cafe_valdivia/providers/Movimiento/estadisticas_provider.dart';
import 'package:cafe_valdivia/providers/Movimiento/movimiento_notifier.dart';
import 'package:cafe_valdivia/providers/Venta/venta_notifier.dart';
import 'package:cafe_valdivia/core/layout/app_layout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:printing/printing.dart';
import 'package:shimmer/shimmer.dart';

/// Periodos disponibles en la vista de estadísticas económicas.
enum PeriodoEstadistica {
  semana('Semana'),
  mes('Mes'),
  ano('Año'),
  historico('Histórico');

  const PeriodoEstadistica(this.etiqueta);

  final String etiqueta;
}

/// Resumen calculado para el periodo seleccionado.
class _Resumen {
  const _Resumen({
    required this.ventas,
    required this.compras,
    required this.numVentas,
    required this.numCompras,
    required this.cantidadVentas,
  });

  final double ventas;
  final double compras;
  final int numVentas;
  final int numCompras;
  final double cantidadVentas;

  /// Dinero ganado según el criterio pedido: ventas menos compras.
  double get ganancia => ventas - compras;
}

/// Vista que abre el Home al presionar una de sus cartas de resumen.
///
/// Muestra totales de ventas y compras, la diferencia entre ambos y
/// estadísticas del periodo. [foco] indica qué carta se presionó para resaltar
/// el KPI correspondiente.
class EstadisticasPage extends ConsumerStatefulWidget {
  const EstadisticasPage({super.key, required this.foco});

  final TipoMovimiento foco;

  @override
  ConsumerState<EstadisticasPage> createState() => _EstadisticasPageState();
}

class _EstadisticasPageState extends ConsumerState<EstadisticasPage> {
  PeriodoEstadistica _periodo = PeriodoEstadistica.semana;
  int _anio = DateTime.now().year;

  /// Filas diarias, usadas tanto para los totales como para la gráfica.
  ({
    AsyncValue<List<Map<String, dynamic>>> ventas,
    AsyncValue<List<Map<String, dynamic>>> compras,
  })?
  _diario;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final rango = _rangoActual();

    _diario = _esDiario
        ? (
            ventas: ref.watch(ventasPorDiaProvider(rango)),
            compras: ref.watch(comprasPorDiaProvider(rango)),
          )
        : null;

    final resumen = _watchResumen();
    final productos = ref.watch(topProductosProvider(rango));
    final clientes = ref.watch(topClientesProvider(rango));
    final rentabilidad = ref.watch(resumenRentabilidadProvider(rango));
    final margenProductos = ref.watch(rentabilidadPorProductoProvider(rango));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resumen económico'),
        actions: [
          IconButton(
            tooltip: 'Reporte PDF',
            icon: const Icon(Icons.print_rounded),
            onPressed: () => _exportarPdf(rango),
          ),
          IconButton(
            tooltip: 'Actualizar',
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () => _recargar(rango),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => _recargar(rango),
        child: ListView(
          padding: AppLayout.centeredPadding(
            context,
            maxWidth: AppLayout.contentMaxWidth,
            vertical: 0,
            horizontal: 0,
          ).copyWith(bottom: 32),
          children: [
            const SizedBox(height: 8),
            _selectorPeriodo(cs, tt),
            if (_periodo == PeriodoEstadistica.ano) ...[
              const SizedBox(height: 8),
              _selectorAnio(cs),
            ],
            const SizedBox(height: 24),
            Padding(
              padding: AppPadding.hMd,
              child: seccionEtiqueta('Totales del periodo', cs),
            ),
            const SizedBox(height: 12),
            _tarjetas(resumen, cs, tt),
            const SizedBox(height: 24),
            Padding(
              padding: AppPadding.hMd,
              child: seccionEtiqueta('Estadísticas', cs),
            ),
            const SizedBox(height: 12),
            Padding(padding: AppPadding.hMd, child: _estadisticas(resumen, cs)),
            const SizedBox(height: 24),
            Padding(
              padding: AppPadding.hMd,
              child: seccionEtiqueta(
                _periodo == PeriodoEstadistica.historico
                    ? 'Ventas y compras por año'
                    : 'Ventas y compras por mes',
                cs,
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: AppPadding.hMd,
              child: _periodo == PeriodoEstadistica.historico
                  ? _graficaHistorica(cs, tt)
                  : GraficaMensual(anio: _anio),
            ),
            const SizedBox(height: 24),
            Padding(
              padding: AppPadding.hMd,
              child: seccionEtiqueta('Top productos', cs),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: AppPadding.hMd,
              child: _topLista(
                titulo: 'Productos más vendidos',
                icono: Icons.inventory_2_outlined,
                async: productos,
                cs: cs,
                tt: tt,
                onRetry: () => ref.invalidate(topProductosProvider(rango)),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: AppPadding.hMd,
              child: seccionEtiqueta('Top clientes', cs),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: AppPadding.hMd,
              child: _topLista(
                titulo: 'Clientes con mayor monto',
                icono: Icons.people_alt_outlined,
                async: clientes,
                cs: cs,
                tt: tt,
                onRetry: () => ref.invalidate(topClientesProvider(rango)),
              ),
            ),
            const SizedBox(height: 24),
            Padding(
              padding: AppPadding.hMd,
              child: seccionEtiqueta('Utilidad real por producto', cs),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: AppPadding.hMd,
              child: _utilidadReal(
                rango,
                rentabilidad,
                margenProductos,
                cs,
                tt,
              ),
            ),
          ],
        ),
      ),
    );
  }

  bool get _esDiario =>
      _periodo == PeriodoEstadistica.semana ||
      _periodo == PeriodoEstadistica.mes;

  RangoFechas _rangoActual() => switch (_periodo) {
    PeriodoEstadistica.semana => rangoSemanaActual(),
    PeriodoEstadistica.mes => RangoFechasUtil.mes(DateTime.now()),
    PeriodoEstadistica.ano => RangoFechasUtil.anio(_anio),
    PeriodoEstadistica.historico => RangoFechasUtil.historico,
  };

  /// Observa solo los providers que corresponden al periodo activo.
  AsyncValue<_Resumen> _watchResumen() {
    if (_esDiario) {
      final diario = _diario!;
      return _combinar(
        diario.ventas,
        diario.compras,
        (ventas, compras) => _resumenDiario(ventas, compras),
      );
    }

    final AsyncValue<List<Map<String, dynamic>>> movimientos;
    if (_periodo == PeriodoEstadistica.ano) {
      movimientos = ref.watch(movimientoMensualProvider(_anio));
    } else {
      movimientos = ref.watch(movimientoHistoricoProvider);
    }
    final unidades = ref.watch(unidadesVendidasProvider(_rangoActual()));
    return _combinar(
      movimientos,
      unidades,
      (filas, cantidad) => _resumenMensual(filas, cantidad),
    );
  }

  Future<void> _recargar(RangoFechas rango) async {
    ref.invalidate(ventasPorDiaProvider(rango));
    ref.invalidate(comprasPorDiaProvider(rango));
    ref.invalidate(movimientoMensualProvider(_anio));
    ref.invalidate(movimientoHistoricoProvider);
    ref.invalidate(unidadesVendidasProvider(rango));
    ref.invalidate(topProductosProvider(rango));
    ref.invalidate(topClientesProvider(rango));
    ref.invalidate(resumenRentabilidadProvider(rango));
    ref.invalidate(rentabilidadPorProductoProvider(rango));
  }

  Future<void> _exportarPdf(RangoFechas rango) async {
    try {
      final resumen = await _obtenerResumen(rango);
      final productos = await ref.read(topProductosProvider(rango).future);
      final clientes = await ref.read(topClientesProvider(rango).future);
      final detalle = await _obtenerDetalle(rango);
      final utilidad = await ref.read(
        resumenRentabilidadProvider(rango).future,
      );
      final margenPorProducto = await ref.read(
        rentabilidadPorProductoProvider(rango).future,
      );

      final bytes = await generarReporteEstadisticasPdf(
        tituloPeriodo: _tituloPeriodo(),
        subtituloPeriodo: _subtituloPeriodo(rango),
        totalVentas: resumen.ventas,
        totalCompras: resumen.compras,
        ganancia: resumen.ganancia,
        numVentas: resumen.numVentas,
        numCompras: resumen.numCompras,
        unidadesVendidas: resumen.cantidadVentas,
        topProductos: productos,
        topClientes: clientes,
        detalleFilas: detalle.$1,
        detalleHeaders: detalle.$2,
        detalleTitulo: detalle.$3,
        resumenRentabilidad: utilidad,
        rentabilidadProductos: margenPorProducto,
      );

      await Printing.layoutPdf(
        name: 'reporte_${_slugPeriodo()}.pdf',
        onLayout: (_) async => bytes,
      );
    } catch (e) {
      if (!mounted) return;
      showCustomSnackBar(
        context: context,
        mensaje: 'No se pudo generar el reporte PDF: $e',
        isError: true,
      );
    }
  }

  Future<_Resumen> _obtenerResumen(RangoFechas rango) async {
    if (_esDiario) {
      final ventas = await ref.read(ventasPorDiaProvider(rango).future);
      final compras = await ref.read(comprasPorDiaProvider(rango).future);
      return _resumenDiario(ventas, compras);
    }
    final filas = _periodo == PeriodoEstadistica.ano
        ? await ref.read(movimientoMensualProvider(_anio).future)
        : await ref.read(movimientoHistoricoProvider.future);
    final unidades = await ref.read(unidadesVendidasProvider(rango).future);
    return _resumenMensual(filas, unidades);
  }

  Future<(List<List<String>>, List<String>, String)> _obtenerDetalle(
    RangoFechas rango,
  ) async {
    if (_periodo == PeriodoEstadistica.historico) {
      final filas = await ref.read(movimientoHistoricoProvider.future);
      return (
        [
          for (final f in filas)
            [
              '${f['nombre_mes'] ?? ''}',
              moneda(_aDouble(f['total_ventas'])),
              moneda(_aDouble(f['total_compras'])),
            ],
        ],
        const ['Periodo', 'Ventas', 'Compras'],
        'Movimientos por periodo',
      );
    }
    if (_periodo == PeriodoEstadistica.ano) {
      final filas = await ref.read(movimientoMensualProvider(_anio).future);
      return (
        [
          for (final f in filas)
            [
              '${f['nombre_mes'] ?? ''}',
              moneda(_aDouble(f['total_ventas'])),
              moneda(_aDouble(f['total_compras'])),
            ],
        ],
        const ['Mes', 'Ventas', 'Compras'],
        'Movimientos por mes',
      );
    }
    // semana/mes: detalle diario
    final ventas = await ref.read(ventasPorDiaProvider(rango).future);
    final compras = await ref.read(comprasPorDiaProvider(rango).future);
    final porFecha = <String, Map<String, double>>{};
    for (final v in ventas) {
      final f = (v['fecha'] ?? '').toString();
      porFecha.putIfAbsent(f, () => {'v': 0, 'c': 0});
      porFecha[f]!['v'] = _aDouble(v['total_venta']);
    }
    for (final c in compras) {
      final f = (c['fecha'] ?? '').toString();
      porFecha.putIfAbsent(f, () => {'v': 0, 'c': 0});
      porFecha[f]!['c'] = _aDouble(c['total_compra']);
    }
    final keys = porFecha.keys.toList()..sort();
    return (
      [
        for (final k in keys)
          [
            _formatearFechaCorta(k),
            moneda(porFecha[k]!['v'] ?? 0),
            moneda(porFecha[k]!['c'] ?? 0),
          ],
      ],
      const ['Día', 'Ventas', 'Compras'],
      'Movimientos por día',
    );
  }

  String _tituloPeriodo() => switch (_periodo) {
    PeriodoEstadistica.semana => 'Reporte semanal',
    PeriodoEstadistica.mes => 'Reporte mensual',
    PeriodoEstadistica.ano => 'Reporte anual $_anio',
    PeriodoEstadistica.historico => 'Reporte histórico',
  };

  String _subtituloPeriodo(RangoFechas rango) {
    if (_periodo == PeriodoEstadistica.historico)
      return 'Todos los movimientos registrados';
    if (_periodo == PeriodoEstadistica.ano) return 'Año $_anio';
    final ini = DateTime.tryParse(rango.fechaInicio);
    final fin = DateTime.tryParse(rango.fechaFin);
    if (_periodo == PeriodoEstadistica.mes && ini != null) {
      final nombreMes = DateFormat('MMMM yyyy', 'es').format(ini);
      return '${nombreMes[0].toUpperCase()}${nombreMes.substring(1)} (${DateFormat('dd/MM/yyyy').format(ini)} al ${DateFormat('dd/MM/yyyy').format(fin ?? ini)})';
    }
    final f = DateFormat('dd/MM/yyyy');
    if (ini == null || fin == null)
      return '${rango.fechaInicio} - ${rango.fechaFin}';
    return '${f.format(ini)} al ${f.format(fin)}';
  }

  String _slugPeriodo() => switch (_periodo) {
    PeriodoEstadistica.semana =>
      'semanal_${DateFormat('yyyyMMdd').format(DateTime.now())}',
    PeriodoEstadistica.mes =>
      'mensual_${DateFormat('yyyy_MM').format(DateTime.now())}',
    PeriodoEstadistica.ano => 'anual_$_anio',
    PeriodoEstadistica.historico => 'historico',
  };

  String _formatearFechaCorta(String iso) {
    final d = DateTime.tryParse(iso);
    if (d == null) return iso;
    return DateFormat('dd/MM/yyyy').format(d);
  }

  static double _aDouble(dynamic valor) {
    if (valor is num) return valor.toDouble();
    return double.tryParse(valor?.toString() ?? '') ?? 0;
  }

  Widget _selectorPeriodo(ColorScheme cs, TextTheme tt) {
    return Padding(
      padding: AppPadding.hMd,
      child: Wrap(
        spacing: 8,
        children: [
          for (final periodo in PeriodoEstadistica.values)
            ChoiceChip(
              label: Text(periodo.etiqueta),
              selected: _periodo == periodo,
              onSelected: (_) => setState(() => _periodo = periodo),
              showCheckmark: false,
              labelStyle: tt.labelMedium?.copyWith(
                color: _periodo == periodo
                    ? cs.onPrimaryContainer
                    : cs.onSurfaceVariant,
                fontWeight: FontWeight.w600,
              ),
              selectedColor: cs.primaryContainer,
              backgroundColor: cs.surfaceContainerHighest,
              side: BorderSide.none,
            ),
        ],
      ),
    );
  }

  Widget _selectorAnio(ColorScheme cs) {
    final anios = List<int>.generate(6, (i) => DateTime.now().year - i);
    return Padding(
      padding: AppPadding.hMd,
      child: Row(
        children: [
          Text('Año:', style: TextStyle(color: cs.onSurfaceVariant)),
          const SizedBox(width: 12),
          DropdownButton<int>(
            value: _anio,
            items: [
              for (final anio in anios)
                DropdownMenuItem<int>(value: anio, child: Text('$anio')),
            ],
            onChanged: (anio) {
              if (anio != null) setState(() => _anio = anio);
            },
          ),
        ],
      ),
    );
  }

  Widget _tarjetas(AsyncValue<_Resumen> resumen, ColorScheme cs, TextTheme tt) {
    return Padding(
      padding: AppPadding.hMd,
      child: resumen.when(
        data: (data) => LayoutBuilder(
          builder: (context, constraints) {
            const separacion = 12.0;
            final columnas = constraints.maxWidth >= 620 ? 3 : 1;
            final ancho =
                (constraints.maxWidth - (columnas - 1) * separacion) / columnas;
            final gananciaNegativa = data.ganancia < 0;

            return Wrap(
              spacing: separacion,
              runSpacing: separacion,
              children: [
                // Altura fija: el Spacer de la tarjeta necesita un límite
                // vertical, y el Wrap dentro del ListView no lo proporciona.
                SizedBox(
                  width: ancho,
                  height: 150,
                  child: _TarjetaKpi(
                    icono: Icons.point_of_sale_rounded,
                    titulo: 'Total ventas',
                    valor: moneda(data.ventas),
                    detalle: '${data.numVentas} ventas registradas',
                    destacado: widget.foco == TipoMovimiento.ventas,
                  ),
                ),
                // Altura fija: el Spacer de la tarjeta necesita un límite
                // vertical, y el Wrap dentro del ListView no lo proporciona.
                SizedBox(
                  width: ancho,
                  height: 150,
                  child: _TarjetaKpi(
                    icono: Icons.add_shopping_cart_rounded,
                    titulo: 'Total compras',
                    valor: moneda(data.compras),
                    detalle: '${data.numCompras} compras registradas',
                    destacado: widget.foco == TipoMovimiento.compras,
                  ),
                ),
                // Altura fija: el Spacer de la tarjeta necesita un límite
                // vertical, y el Wrap dentro del ListView no lo proporciona.
                SizedBox(
                  width: ancho,
                  height: 150,
                  child: _TarjetaKpi(
                    icono: Icons.trending_up_rounded,
                    titulo: 'Dinero ganado',
                    valor: moneda(data.ganancia),
                    detalle: gananciaNegativa
                        ? 'Las compras superaron las ventas'
                        : 'Ventas − compras',
                    destacado: true,
                    colorValor: gananciaNegativa ? cs.error : cs.primary,
                  ),
                ),
              ],
            );
          },
        ),
        loading: () => Shimmer.fromColors(
          baseColor: cs.primaryContainer.withAlpha(80),
          highlightColor: cs.onPrimary,
          child: Column(
            children: const [
              ShimmerLine(width: double.infinity, height: 100),
              SizedBox(height: 12),
              ShimmerLine(width: double.infinity, height: 100),
              SizedBox(height: 12),
              ShimmerLine(width: double.infinity, height: 100),
            ],
          ),
        ),
        error: (error, stack) => ErrorView(
          message: 'No se pudieron cargar los totales',
          onRetry: () => _recargar(_rangoActual()),
        ),
      ),
    );
  }

  Widget _estadisticas(AsyncValue<_Resumen> resumen, ColorScheme cs) {
    return resumen.when(
      data: (data) => cartaResume(
        grandTotal: 0,
        cs: cs,
        children: [
          resumenFila(
            label: 'Ventas registradas',
            value: '${data.numVentas}',
            cs: cs,
          ),
          resumenFila(
            label: 'Compras registradas',
            value: '${data.numCompras}',
            cs: cs,
          ),
          resumenFila(
            label: 'Unidades vendidas',
            value: _cantidad(data.cantidadVentas),
            cs: cs,
          ),
          resumenFila(
            label: 'Ganancia (ventas − compras)',
            value: moneda(data.ganancia),
            isTotal: true,
            valueColor: data.ganancia < 0 ? cs.error : cs.primary,
            cs: cs,
          ),
        ],
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => ErrorView(
        message: 'No se pudieron cargar las estadísticas',
        onRetry: () => _recargar(_rangoActual()),
      ),
    );
  }

  /// Muestra el margen calculado con el costo de cada venta, no con la
  /// diferencia entre ventas y compras del periodo.
  Widget _utilidadReal(
    RangoFechas rango,
    AsyncValue<Map<String, double>> resumen,
    AsyncValue<List<Map<String, dynamic>>> productos,
    ColorScheme cs,
    TextTheme tt,
  ) {
    final combinado = _combinar(
      resumen,
      productos,
      (r, p) => (resumen: r, productos: p),
    );

    return combinado.when(
      data: (data) {
        final ingreso = data.resumen['ingreso'] ?? 0;
        final costo = data.resumen['costo'] ?? 0;
        final ganancia = data.resumen['ganancia'] ?? 0;
        final margen = ingreso > 0 ? ganancia * 100 / ingreso : 0.0;
        final historicas = data.resumen['conCostoHistorico'] ?? 0;
        final lineas = data.resumen['lineas'] ?? 0;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            cartaResume(
              grandTotal: 0,
              cs: cs,
              children: [
                if (lineas == 0)
                  const Padding(
                    padding: EdgeInsets.all(8),
                    child: Text('Sin ventas registradas en el periodo'),
                  )
                else ...[
                  resumenFila(
                    label: 'Ingreso por ventas',
                    value: moneda(ingreso),
                    cs: cs,
                  ),
                  resumenFila(
                    label: 'Costo de lo vendido',
                    value: moneda(costo),
                    cs: cs,
                  ),
                  resumenFila(
                    label: 'Ganancia bruta',
                    value: moneda(ganancia),
                    isTotal: true,
                    valueColor: ganancia < 0 ? cs.error : cs.primary,
                    cs: cs,
                  ),
                  resumenFila(
                    label: 'Margen sobre ventas',
                    value: '${margen.toStringAsFixed(2)}%',
                    cs: cs,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      lineas == historicas
                          ? 'Calculado con el costo guardado al vender'
                          : '${historicas.toStringAsFixed(0)} de ${lineas.toStringAsFixed(0)} líneas usan el costo guardado; el resto usa el costo actual',
                      style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ],
            ),
            if (data.productos.isNotEmpty) ...[
              const SizedBox(height: 12),
              ...data.productos.map(
                (producto) => resumenFila(
                  label:
                      '${producto['nombre'] ?? 'Producto'} '
                      '(${_cantidad(valorNumerico(producto['cantidad']))})',
                  value:
                      '${moneda(valorNumerico(producto['ganancia']))} · '
                      '${valorNumerico(producto['margen_porcentaje']).toStringAsFixed(2)}%',
                  cs: cs,
                ),
              ),
            ],
          ],
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => ErrorView(
        message: 'No se pudo calcular la utilidad',
        onRetry: () => _recargar(rango),
      ),
    );
  }

  Widget _graficaHistorica(ColorScheme cs, TextTheme tt) {
    final async = ref.watch(movimientoHistoricoProvider);
    return Container(
      padding: AppPadding.allMd,
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest,
        borderRadius: AppRadius.lgCircular,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _leyenda(cs, tt),
          const SizedBox(height: 16),
          async.when(
            data: (filas) {
              // La serie histórica viene por mes; se agrupa por año para no
              // llenar la gráfica de barras.
              final barras = _barrasPorAnio(filas);
              return barras.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.symmetric(vertical: 40),
                      child: Center(
                        child: Text(
                          'Sin movimientos registrados',
                          style: tt.bodyMedium?.copyWith(
                            color: cs.onSurfaceVariant,
                          ),
                        ),
                      ),
                    )
                  : GraficaBarrasMovimientos(
                      datos: barras,
                      altura: 220,
                      anchoBarra: 24,
                    );
            },
            loading: () => const SizedBox(
              height: 220,
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (error, stack) => ErrorView(
              message: 'No se pudo cargar la gráfica',
              onRetry: () => ref.invalidate(movimientoHistoricoProvider),
            ),
          ),
        ],
      ),
    );
  }

  Widget _leyenda(ColorScheme cs, TextTheme tt) {
    return Row(
      children: [
        Icon(Icons.bar_chart_rounded, size: 20, color: cs.primary),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            'Ventas vs. compras',
            style: tt.labelLarge?.copyWith(
              color: cs.onSurfaceVariant,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        for (final tipo in TipoMovimiento.values) ...[
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: colorMovimiento(tipo, cs),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            tipo.etiqueta,
            style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant),
          ),
          const SizedBox(width: 8),
        ],
      ],
    );
  }

  Widget _topLista({
    required String titulo,
    required IconData icono,
    required AsyncValue<List<Map<String, dynamic>>> async,
    required ColorScheme cs,
    required TextTheme tt,
    required VoidCallback onRetry,
  }) {
    return Container(
      padding: AppPadding.allMd,
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest,
        borderRadius: AppRadius.lgCircular,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icono, size: 20, color: cs.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  titulo,
                  style: tt.labelLarge?.copyWith(
                    color: cs.onSurfaceVariant,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          async.when(
            data: (filas) {
              if (filas.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Text(
                    'Sin datos en el periodo',
                    style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
                  ),
                );
              }
              final maximo = filas.fold<double>(
                0,
                (max, fila) => math.max(max, valorNumerico(fila['total'])),
              );
              return Column(
                children: [
                  for (final fila in filas) _filaTop(fila, maximo, cs, tt),
                ],
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stack) => ErrorView(
              message: 'No se pudo cargar el ranking',
              onRetry: onRetry,
            ),
          ),
        ],
      ),
    );
  }

  Widget _filaTop(
    Map<String, dynamic> fila,
    double maximo,
    ColorScheme cs,
    TextTheme tt,
  ) {
    final total = valorNumerico(fila['total']);
    final detalle = fila.containsKey('cantidad')
        ? '${_cantidad(valorNumerico(fila['cantidad']))} vendidas'
        : '${_aInt(fila['num_ventas'])} ventas';

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${fila['nombre'] ?? '-'}',
                  style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  detalle,
                  style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                ),
                const SizedBox(height: 6),
                LinearProgressIndicator(
                  value: maximo <= 0 ? 0 : (total / maximo).clamp(0, 1),
                  minHeight: 6,
                  borderRadius: AppRadius.xsCircular,
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(
            moneda(total),
            style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

/// Tarjeta de un KPI del resumen.
class _TarjetaKpi extends StatelessWidget {
  const _TarjetaKpi({
    required this.icono,
    required this.titulo,
    required this.valor,
    required this.detalle,
    required this.destacado,
    this.colorValor,
  });

  final IconData icono;
  final String titulo;
  final String valor;
  final String detalle;
  final bool destacado;
  final Color? colorValor;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Container(
      padding: AppPadding.allMd,
      decoration: BoxDecoration(
        color: destacado ? cs.primaryContainer : cs.surfaceContainerHighest,
        borderRadius: AppRadius.lgCircular,
        border: destacado ? Border.all(color: cs.primary.withAlpha(120)) : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icono, size: 20, color: cs.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  titulo,
                  style: tt.labelLarge?.copyWith(
                    color: cs.onSurfaceVariant,
                    fontWeight: FontWeight.w700,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const Spacer(),
          Text(
            valor,
            style: tt.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: colorValor,
            ),
          ),
          Text(
            detalle,
            style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

// ── Cálculos ─────────────────────────────────────────────────────────────

_Resumen _resumenDiario(
  List<Map<String, dynamic>> ventas,
  List<Map<String, dynamic>> compras,
) {
  return _Resumen(
    ventas: ventas.fold(
      0,
      (suma, fila) => suma + valorNumerico(fila['total_venta']),
    ),
    compras: compras.fold(
      0,
      (suma, fila) => suma + valorNumerico(fila['total_compra']),
    ),
    numVentas: ventas.fold(0, (suma, fila) => suma + _aInt(fila['num_ventas'])),
    numCompras: compras.fold(
      0,
      (suma, fila) => suma + _aInt(fila['num_compras']),
    ),
    cantidadVentas: ventas.fold(
      0,
      (suma, fila) => suma + valorNumerico(fila['total_cantidad']),
    ),
  );
}

_Resumen _resumenMensual(
  List<Map<String, dynamic>> filas,
  double unidadesVendidas,
) {
  return _Resumen(
    ventas: filas.fold(
      0,
      (suma, fila) => suma + valorNumerico(fila['total_ventas']),
    ),
    compras: filas.fold(
      0,
      (suma, fila) => suma + valorNumerico(fila['total_compras']),
    ),
    numVentas: filas.fold(0, (suma, fila) => suma + _aInt(fila['num_ventas'])),
    numCompras: filas.fold(
      0,
      (suma, fila) => suma + _aInt(fila['num_compras']),
    ),
    cantidadVentas: unidadesVendidas,
  );
}

/// Agrupa las filas mensuales en una sola barra por año.
List<BarraMovimiento> _barrasPorAnio(List<Map<String, dynamic>> filas) {
  final porAnio = <int, ({double ventas, double compras})>{};
  for (final fila in filas) {
    final anio = _aInt(fila['anio']);
    final actual = porAnio[anio] ?? (ventas: 0.0, compras: 0.0);
    porAnio[anio] = (
      ventas: actual.ventas + valorNumerico(fila['total_ventas']),
      compras: actual.compras + valorNumerico(fila['total_compras']),
    );
  }
  final anios = porAnio.keys.toList()..sort();
  return [
    for (final anio in anios)
      BarraMovimiento(
        etiqueta: '$anio',
        ventas: porAnio[anio]!.ventas,
        compras: porAnio[anio]!.compras,
      ),
  ];
}

// ── Adaptadores de AsyncValue ────────────────────────────────────────────

AsyncValue<T> _combinar<A, B, T>(
  AsyncValue<A> a,
  AsyncValue<B> b,
  T Function(A datosA, B datosB) transform,
) {
  if (a.isLoading || b.isLoading) return const AsyncValue.loading();
  if (a.hasError) {
    return AsyncValue.error(a.error!, a.stackTrace ?? StackTrace.empty);
  }
  if (b.hasError) {
    return AsyncValue.error(b.error!, b.stackTrace ?? StackTrace.empty);
  }
  return AsyncValue.data(transform(a.value as A, b.value as B));
}

// ── Formato ──────────────────────────────────────────────────────────────

String _cantidad(double valor) => valor == valor.roundToDouble()
    ? valor.toStringAsFixed(0)
    : valor.toStringAsFixed(2);

int _aInt(dynamic valor) {
  if (valor is num) return valor.toInt();
  return int.tryParse(valor?.toString() ?? '') ?? 0;
}
