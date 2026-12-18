import 'package:cafe_valdivia/core/models/tipo_movimiento.dart';
import 'package:cafe_valdivia/core/utils/format_currency.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

/// Una barra del gráfico comparativo de movimientos.
class BarraMovimiento {
  const BarraMovimiento({
    required this.etiqueta,
    required this.ventas,
    required this.compras,
  });

  /// Texto del eje X y del tooltip (mes, día, etc.).
  final String etiqueta;
  final double ventas;
  final double compras;
}

/// Convierte valores dynamic provenientes de SQLite o de mapas a `double`.
double valorNumerico(dynamic valor) {
  if (valor == null) return 0;
  if (valor is num) return valor.toDouble();
  return double.tryParse(valor.toString()) ?? 0;
}

/// Constantes visuales comunes del gráfico.
class _Estilo {
  const _Estilo._();

  static const double margenSuperior = 1.2;
  static const double topeSinDatos = 100;
  static const int divisiones = 4;
  static const double espacioBarras = 4;
  static const double tamanoTexto = 12;
  static const double reservedSizeEjeY = 56;
  static const double reservedSizeEjeX = 30;
}

/// Gráfica de barras agrupadas de ventas y compras.
///
/// La usa el Home (por mes) y la vista de estadísticas (por día o por mes).
/// El tooltip por hover y el fijado con un click se gestionan juntos en
/// `touchCallback`: el manejo integrado sobrescribiría los indicadores fijados
/// en cada repintado.
class GraficaBarrasMovimientos extends StatefulWidget {
  const GraficaBarrasMovimientos({
    super.key,
    required this.datos,
    this.altura = 260,
    this.anchoBarra = 10,
    this.radioBarra = 3,
  });

  final List<BarraMovimiento> datos;
  final double altura;
  final double anchoBarra;
  final double radioBarra;

  @override
  State<GraficaBarrasMovimientos> createState() =>
      _GraficaBarrasMovimientosState();
}

class _GraficaBarrasMovimientosState extends State<GraficaBarrasMovimientos> {
  /// Barra bajo el puntero y barra fijada con un click, respectivamente.
  ({int grupo, int barra})? _hover;
  ({int grupo, int barra})? _fijado;

  @override
  Widget build(BuildContext context) {
    final datos = widget.datos;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    final maxValor = datos.fold<double>(0, (max, fila) {
      final totales = [fila.ventas, fila.compras];
      return [max, ...totales].reduce((a, b) => a > b ? a : b);
    });

    // Un poco de aire arriba para que la barra más alta no toque el borde.
    final maxY = maxValor <= 0
        ? _Estilo.topeSinDatos
        : maxValor * _Estilo.margenSuperior;

    return SizedBox(
      height: widget.altura,
      child: BarChart(
        BarChartData(
          maxY: maxY,
          alignment: BarChartAlignment.spaceAround,
          barTouchData: BarTouchData(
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
                  '${fila.etiqueta}\n',
                  TextStyle(
                    color: cs.onInverseSurface,
                    fontWeight: FontWeight.w700,
                    fontSize: _Estilo.tamanoTexto,
                  ),
                  children: [
                    TextSpan(
                      text: '${tipo.etiqueta}: ${moneda(rod.toY)}',
                      style: TextStyle(
                        color: cs.onInverseSurface,
                        fontWeight: FontWeight.w400,
                        fontSize: _Estilo.tamanoTexto,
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
            horizontalInterval: maxY / _Estilo.divisiones,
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
                reservedSize: _Estilo.reservedSizeEjeY,
                interval: maxY / _Estilo.divisiones,
                getTitlesWidget: (value, meta) => Text(
                  _compacto(value),
                  style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant),
                ),
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: _Estilo.reservedSizeEjeX,
                getTitlesWidget: (value, meta) {
                  final indice = value.toInt();
                  if (indice < 0 || indice >= datos.length) {
                    return const SizedBox.shrink();
                  }
                  return Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      datos[indice].etiqueta,
                      style: tt.labelSmall?.copyWith(
                        color: cs.onSurfaceVariant,
                      ),
                      overflow: TextOverflow.ellipsis,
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
                barsSpace: _Estilo.espacioBarras,
                showingTooltipIndicators: [
                  if (_hover?.grupo == i) _hover!.barra,
                  if (_fijado?.grupo == i && !_esMismo(_fijado, _hover))
                    _fijado!.barra,
                ],
                barRods: [
                  BarChartRodData(
                    toY: datos[i].ventas,
                    color: colorMovimiento(TipoMovimiento.ventas, cs),
                    width: widget.anchoBarra,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(widget.radioBarra),
                    ),
                  ),
                  BarChartRodData(
                    toY: datos[i].compras,
                    color: colorMovimiento(TipoMovimiento.compras, cs),
                    width: widget.anchoBarra,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(widget.radioBarra),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

/// Color de cada tipo de movimiento, compartido con las leyendas.
Color colorMovimiento(TipoMovimiento tipo, ColorScheme cs) =>
    tipo == TipoMovimiento.ventas ? cs.primary : cs.tertiary;

bool _esMismo(({int grupo, int barra})? a, ({int grupo, int barra})? b) =>
    a != null && b != null && a.grupo == b.grupo && a.barra == b.barra;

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
