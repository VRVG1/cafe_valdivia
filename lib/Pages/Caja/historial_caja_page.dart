import 'package:cafe_valdivia/Components/error_view.dart';
import 'package:cafe_valdivia/Pages/Caja/caja_page.dart';
import 'package:cafe_valdivia/core/models/caja.dart';
import 'package:cafe_valdivia/core/theme/app_constants.dart';
import 'package:cafe_valdivia/core/utils/format_currency.dart';
import 'package:cafe_valdivia/providers/Caja/caja_providers.dart';
import 'package:cafe_valdivia/core/layout/app_layout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

/// Lista de cierres de caja guardados.
class HistorialCajaPage extends ConsumerWidget {
  const HistorialCajaPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final historial = ref.watch(historialCajaProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Historial de caja')),
      body: historial.when(
        data: (cierres) {
          if (cierres.isEmpty) {
            return const ErrorView(
              message: 'Todavía no hay cierres de caja guardados',
              description:
                  'Abre la caja del día, cuenta el efectivo y presiona '
                  '"Guardar cierre de caja".',
            );
          }
          return RefreshIndicator(
            onRefresh: () async => ref.invalidate(historialCajaProvider),
            child: ListView.separated(
              padding: AppLayout.centeredPadding(
                context,
                maxWidth: AppLayout.detailMaxWidth,
                vertical: 16,
                horizontal: 16,
              ),
              itemCount: cierres.length,
              separatorBuilder: (context, index) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final cierre = cierres[index];
                return _CierreCard(
                  cierre: cierre,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => CajaPage(fechaInicial: cierre.fecha),
                      ),
                    );
                  },
                );
              },
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => ErrorView(
          message: 'No se pudo cargar el historial',
          description: error.toString(),
          onRetry: () => ref.invalidate(historialCajaProvider),
        ),
      ),
    );
  }
}

class _CierreCard extends StatelessWidget {
  const _CierreCard({required this.cierre, required this.onTap});

  final Caja cierre;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    final cuadrada = cierre.cuadrada;
    final sobra = cierre.diferencia > 0;
    final color = cuadrada
        ? Colors.green.shade700
        : (sobra ? Colors.green.shade700 : cs.error);
    final etiqueta = cuadrada
        ? 'Cuadrada'
        : sobra
        ? '+${moneda(cierre.diferencia)}'
        : '-${moneda(cierre.diferencia.abs())}';

    return Material(
      color: cs.surfaceContainerHighest,
      borderRadius: AppRadius.lgCircular,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.lgCircular,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: cs.primaryContainer,
                  borderRadius: AppRadius.mdCircular,
                ),
                child: Icon(
                  Icons.calendar_month_rounded,
                  color: cs.onPrimaryContainer,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      DateFormat(
                        "EEEE d 'de' MMMM 'de' yyyy",
                        'es',
                      ).format(cierre.fecha),
                      style: tt.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        Icon(
                          cierre.bloqueada
                              ? Icons.lock_rounded
                              : Icons.lock_open_rounded,
                          size: 12,
                          color: cs.onSurfaceVariant,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          cierre.bloqueada ? 'Bloqueado' : 'Editable',
                          style: tt.labelSmall?.copyWith(
                            color: cs.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Ventas ${moneda(cierre.totalVentas)} · '
                      'Contado ${moneda(cierre.totalContado)}',
                      style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                    ),
                    Text(
                      'Efectivo ${moneda(cierre.totalEfectivo)} · '
                      'Digital ${moneda(cierre.totalDigital)}',
                      style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: color.withAlpha(28),
                      borderRadius: AppRadius.xsCircular,
                      border: Border.all(color: color.withAlpha(120)),
                    ),
                    child: Text(
                      etiqueta,
                      style: tt.labelSmall?.copyWith(
                        color: color,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
