import 'package:cafe_valdivia/Components/grafica_barras_movimientos.dart';
import 'package:cafe_valdivia/core/models/tipo_movimiento.dart';
import 'package:cafe_valdivia/core/theme/app_constants.dart';
import 'package:cafe_valdivia/providers/Movimiento/movimiento_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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
                color: colorMovimiento(TipoMovimiento.ventas, cs),
                texto: TipoMovimiento.ventas.etiqueta,
              ),
              const SizedBox(width: 12),
              _Leyenda(
                color: colorMovimiento(TipoMovimiento.compras, cs),
                texto: TipoMovimiento.compras.etiqueta,
              ),
            ],
          ),
          const SizedBox(height: 16),
          movimiento.when(
            data: (data) => GraficaBarrasMovimientos(
              datos: [
                for (final fila in data)
                  BarraMovimiento(
                    etiqueta: '${fila['nombre_mes']}',
                    ventas: valorNumerico(fila['total_ventas']),
                    compras: valorNumerico(fila['total_compras']),
                  ),
              ],
            ),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, stack) => Center(
              child: Text(
                "No disponible",
                style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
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
