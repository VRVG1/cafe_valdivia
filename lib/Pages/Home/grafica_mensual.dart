import 'package:cafe_valdivia/core/models/tipo_movimiento.dart';
import 'package:cafe_valdivia/core/theme/app_constants.dart';
import 'package:cafe_valdivia/core/utils/format_currency.dart';
import 'package:cafe_valdivia/providers/Movimiento/movimiento_notifier.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Constantes visuales propias de esta gráfica.
class _EstiloGrafica {
  const _EstiloGrafica._();

  static const double altura = 260;
  static const double margenSuperior = 1.2;
  static const double topeSinDatos = 100;
  static const int divisiones = 4;
  static const double anchoBarra = 10;
  static const double espacioBarras = 4;
  static const double radioBarra = 3;
  static const double tamanoTexto = 12;
  static const double reservedSizeEjeY = 56;
  static const double reservedSizeEjeX = 28;
}

/// Gráfica de barras agrupadas con las ventas y compras de cada mes del año.
///
/// Por defecto muestra el año en curso completo (enero a diciembre); los meses
/// que todavía no tienen movimientos aparecen en cero.
class GraficaMensual extends ConsumerWidget {
  const GraficaMensual({super.key, this.anio});

  /// Año a graficar. Si es null se usa el año en curso.
  final int? anio;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    final anioTarget = anio ?? DateTime.now().year;
    final movimiento = ref.watch(movimientoMensualProvider(anioTarget));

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
              Icon(Icons.bar_chart_rounded, size: 20, color: cs.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '$tituloGraficaMensual · $anioTarget',
                  style: tt.labelLarge?.copyWith(
                    color: cs.onSurfaceVariant,
                    fontWeight: FontWeight.w700,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              _Leyenda(
                color: _colorTipo(TipoMovimiento.ventas, cs),
                texto: TipoMovimiento.ventas.etiqueta,
              ),
              const SizedBox(width: 12),
              _Leyenda(
                color: _colorTipo(TipoMovimiento.compras, cs),
                texto: TipoMovimiento.compras.etiqueta,
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: _EstiloGrafica.altura,
            child: movimiento.when(
              data: (data) => _GraficaBarras(datos: data),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, stack) => Center(
                child: Text(
                  "No disponible",
                  style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Leyenda extends StatelessWidget {
  const _Leyenda({required this.color, required this.texto});

  final Color color;
  final String texto;

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(
          texto,
          style: tt.labelSmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _GraficaBarras extends StatefulWidget {
  const _GraficaBarras({required this.datos});

  final List<Map<String, dynamic>> datos;

  @override
  State<_GraficaBarras> createState() => _GraficaBarrasState();
}

class _GraficaBarrasState extends State<_GraficaBarras> {
  /// Barra bajo el puntero y barra fijada con un click, respectivamente.
  ({int grupo, int barra})? _hover;
  ({int grupo, int barra})? _fijado;

  @override
  Widget build(BuildContext context) {
    final datos = widget.datos;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    final maxValor = datos.fold<double>(0, (max, fila) {
      final totales = [
        for (final tipo in TipoMovimiento.values) _aDouble(fila[tipo.campoTotal]),
      ];
      return [max, ...totales].reduce((a, b) => a > b ? a : b);
    });

    // Un poco de aire arriba para que la barra más alta no toque el borde.
    final maxY = maxValor <= 0
        ? _EstiloGrafica.topeSinDatos
        : maxValor * _EstiloGrafica.margenSuperior;

    return BarChart(
      BarChartData(
        maxY: maxY,
        alignment: BarChartAlignment.spaceAround,
        barTouchData: BarTouchData(
          // El tooltip por hover y el fijado se gestionan juntos en
          // [touchCallback]; el manejo integrado sobrescribiría los
          // indicadores fijados en cada repintado.
          handleBuiltInTouches: false,
          touchCallback: (FlTouchEvent event, BarTouchResponse? response) {
            final spot = response?.spot;
            final actual = spot == null
                ? null
                : (
                    grupo: spot.touchedBarGroupIndex,
                    barra: spot.touchedRodDataIndex,
                  );

            if (event is FlPointerExitEvent || event is FlPanEndEvent) {
              if (_hover != null) setState(() => _hover = null);
              return;
            }

            if (event is FlTapUpEvent) {
              // Tocar la misma barra (o el vacío) desfija el tooltip.
              setState(() {
                _fijado = _esMismo(_fijado, actual) ? null : actual;
              });
              return;
            }

            if (!_esMismo(_hover, actual)) {
              setState(() => _hover = actual);
            }
          },
          touchTooltipData: BarTouchTooltipData(
            getTooltipColor: (_) => cs.inverseSurface,
            getTooltipItem: (group, groupIndex, rod, rodIndex) {
              final fila = datos[group.x];
              final tipo = TipoMovimiento.values[rodIndex];
              return BarTooltipItem(
                '${fila['nombre_mes']} ${fila['anio']}\n',
                TextStyle(
                  color: cs.onInverseSurface,
                  fontWeight: FontWeight.w700,
                  fontSize: _EstiloGrafica.tamanoTexto,
                ),
                children: [
                  TextSpan(
                    text: '${tipo.etiqueta}: ${moneda(rod.toY)}',
                    style: TextStyle(
                      color: cs.onInverseSurface,
                      fontWeight: FontWeight.w400,
                      fontSize: _EstiloGrafica.tamanoTexto,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: maxY / _EstiloGrafica.divisiones,
          getDrawingHorizontalLine: (value) =>
              FlLine(color: cs.outlineVariant.withAlpha(120), strokeWidth: 1),
        ),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(),
          rightTitles: const AxisTitles(),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: _EstiloGrafica.reservedSizeEjeY,
              interval: maxY / _EstiloGrafica.divisiones,
              getTitlesWidget: (value, meta) => Text(
                _compacto(value),
                style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant),
              ),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: _EstiloGrafica.reservedSizeEjeX,
              getTitlesWidget: (value, meta) {
                final indice = value.toInt();
                if (indice < 0 || indice >= datos.length) {
                  return const SizedBox.shrink();
                }
                return Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    datos[indice]['nombre_mes'] as String,
                    style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant),
                  ),
                );
              },
            ),
          ),
        ),
        barGroups: [
          for (int i = 0; i < datos.length; i++)
            BarChartGroupData(
              x: i,
              barsSpace: _EstiloGrafica.espacioBarras,
              showingTooltipIndicators: [
                if (_hover?.grupo == i) _hover!.barra,
                if (_fijado?.grupo == i && !_esMismo(_fijado, _hover))
                  _fijado!.barra,
              ],
              barRods: [
                for (final tipo in TipoMovimiento.values)
                  BarChartRodData(
                    toY: _aDouble(datos[i][tipo.campoTotal]),
                    color: _colorTipo(tipo, cs),
                    width: _EstiloGrafica.anchoBarra,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(_EstiloGrafica.radioBarra),
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

Color _colorTipo(TipoMovimiento tipo, ColorScheme cs) =>
    tipo == TipoMovimiento.ventas ? cs.primary : cs.tertiary;

bool _esMismo(({int grupo, int barra})? a, ({int grupo, int barra})? b) =>
    a != null && b != null && a.grupo == b.grupo && a.barra == b.barra;

double _aDouble(dynamic valor) {
  if (valor == null) return 0;
  if (valor is num) return valor.toDouble();
  return double.tryParse(valor.toString()) ?? 0;
}

/// Formato corto para los ejes: 12.3K, 1.2M.
String _compacto(double valor) {
  if (valor.abs() >= 1000000) {
    return '${(valor / 1000000).toStringAsFixed(1)}M';
  }
  if (valor.abs() >= 1000) {
    return '${(valor / 1000).toStringAsFixed(1)}K';
  }
  return valor.toStringAsFixed(0);
}
