import 'package:cafe_valdivia/Components/app_bar_detalles.dart';
import 'package:cafe_valdivia/Components/carta_resume.dart';
import 'package:cafe_valdivia/Components/error_view.dart';
import 'package:cafe_valdivia/Components/loading_view.dart';
import 'package:cafe_valdivia/Components/resumen_fila.dart';
import 'package:cafe_valdivia/Components/show_abono_modal.dart';
import 'package:cafe_valdivia/Components/table_resume.dart';
import 'package:cafe_valdivia/Components/transaction_header_card.dart';
import 'package:cafe_valdivia/Debug/debug_utils.dart';
import 'package:cafe_valdivia/core/models/abono_venta.dart';
import 'package:cafe_valdivia/core/models/detalle_venta.dart';
import 'package:cafe_valdivia/core/utils/detalle_utils.dart';
import 'package:cafe_valdivia/core/utils/format_currency.dart';
import 'package:cafe_valdivia/core/utils/tranformar_fecha.dart';
import 'package:cafe_valdivia/providers/Venta/abono_provider.dart';
import 'package:cafe_valdivia/providers/Venta/venta_notifier.dart';
import 'package:cafe_valdivia/providers/Caja/caja_providers.dart';
import 'package:cafe_valdivia/Pages/Venta/venta_recibo_pdf.dart';
import 'package:cafe_valdivia/core/layout/app_layout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:printing/printing.dart';

class DetalleVentaPage extends ConsumerWidget {
  const DetalleVentaPage({super.key, required this.id});
  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ventaAsync = debugOverride(
      ref,
      'detalle_venta',
      ref.watch(ventaDetalladaProvider(id)),
    );
    final saldoAsync = ref.watch(saldoVentaProvider(id));
    final abonosAsync = ref.watch(abonosVentaProvider(id));
    final theme = Theme.of(context);
    final ColorScheme cs = theme.colorScheme;
    final tt = theme.textTheme;

    void mostrarError(Object error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error.toString())));
    }

    Future<void> registrarAbono(double pendiente) async {
      final cuentas = await ref.read(cuentaDigitalRepositoryProvider).obtenerActivas();
      if (!context.mounted) return;
      final datos = await showAbonoModal(
        context: context,
        titulo: 'Registrar abono',
        cuerpo: 'Saldo pendiente: ${monedaDesde(pendiente)}',
        saldo: pendiente,
        cuentasDigitales: [
          for (final c in cuentas)
            if (c.id != null) {'id': c.id, 'nombre': c.nombre},
        ],
      );
      if (datos == null || !context.mounted) return;
      try {
        await ref.read(ventaProvider.notifier).registrarAbono(
          id,
          monto: datos.monto,
          fecha: datos.fecha,
          nota: datos.nota,
          metodoPago: datos.metodoPago,
          idCuenta: datos.idCuenta,
        );
        if (context.mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('Abono registrado')));
        }
      } catch (error) {
        mostrarError(error);
      }
    }

    Future<void> liquidarSaldo() async {
      try {
        await ref.read(ventaProvider.notifier).liquidarSaldo(id);
        if (context.mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('Saldo liquidado')));
        }
      } catch (error) {
        mostrarError(error);
      }
    }

    Future<void> anularAbono(AbonoVenta abono) async {
      if (abono.id == null) return;
      try {
        await ref.read(ventaProvider.notifier).anularAbono(abono.id!, id);
        if (context.mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('Abono anulado')));
        }
      } catch (error) {
        mostrarError(error);
      }
    }

    Future<void> imprimirRecibo() async {
      final venta = ventaAsync.asData?.value;
      if (venta == null) return;
      final infoVenta = venta['venta'] as Map<String, dynamic>;
      final detalles = (venta['detalles'] as List<dynamic>? ?? []);
      final items = <ReciboVentaItem>[
        for (final d in detalles)
          ReciboVentaItem(
            producto: (d['nombre_articulo'] ?? 'Producto').toString(),
            cantidad: (d['cantidad'] as num?)?.toDouble() ?? double.tryParse('${d['cantidad']}') ?? 0,
            precio: (d['precio_unitario_venta'] as num?)?.toDouble() ?? double.tryParse('${d['precio_unitario_venta']}') ?? 0,
            total: (d['subtotal'] as num?)?.toDouble() ?? double.tryParse('${d['subtotal']}') ?? 0,
          ),
      ];
      final saldo = saldoAsync.asData?.value;
      final double pendiente = (saldo?['saldo'] as num?)?.toDouble() ?? 0;
      final double abonado = (saldo?['abonado'] as num?)?.toDouble() ?? 0;
      final String estado = pendiente <= 0
          ? 'Pagado'
          : abonado > 0
              ? 'Abonado parcial'
              : 'Pendiente';
      final fechaVenta = DateTime.tryParse('${infoVenta['fecha']}') ?? DateTime.now();
      final cliente = '${infoVenta['nombre_cliente'] ?? ''} ${infoVenta['apellido_cliente'] ?? ''}'.trim();
      final abonos = abonosAsync.asData?.value ?? const <AbonoVenta>[];
      final bytes = await generarReciboVentaPdf(
        idVenta: (infoVenta['id_venta'] as num?)?.toInt() ?? id,
        fecha: fechaVenta,
        cliente: cliente,
        estado: estado,
        items: items,
        total: double.tryParse('${venta['total']}') ?? 0,
        abonado: abonado,
        saldo: pendiente,
        notas: infoVenta['detalles']?.toString(),
        abonos: [
          for (final a in abonos)
            ReciboAbonoItem(
              fecha: a.fecha,
              monto: a.monto,
              nota: a.nota,
              metodoPago: a.metodoPago,
            ),
        ],
      );
      await Printing.layoutPdf(
        name: 'recibo_venta_${(infoVenta['id_venta'] ?? id)}.pdf',
        onLayout: (_) async => bytes,
      );
    }

    return Scaffold(
      appBar: AppBarDetalles<DetalleVenta>(
        title: "Detalle de Venta",
        extraActions: [
          IconButton(
            tooltip: 'Imprimir recibo',
            icon: const Icon(Icons.print_rounded),
            onPressed: () async {
              try {
                await imprimirRecibo();
              } catch (e) {
                mostrarError(e);
              }
            },
          ),
        ],
      ),
      body: ventaAsync.when(
        data: (venta) {
          final infoVenta = venta['venta'] as Map<String, dynamic>;
          final detalles = venta['detalles'] as List<dynamic>;
          final itemsFormateados = reagruparDetalles(
            detalles,
            precioKey: 'precio_unitario_venta',
          );
          final int numArticulos = numeroDeArticulos(itemsFormateados);

          final saldo = saldoAsync.asData?.value;
          final double pendiente = saldo?['saldo'] ?? 0;
          final double abonado = saldo?['abonado'] ?? 0;
          final String estado = saldo == null
              ? 'Cargando…'
              : pendiente <= 0
              ? 'Pagado'
              : abonado > 0
              ? 'Abonado parcial'
              : 'Pendiente';
          final Color colorFondo = saldo == null
              ? cs.surfaceContainerHighest
              : pendiente <= 0
              ? cs.tertiaryContainer
              : abonado > 0
              ? cs.primaryContainer
              : cs.errorContainer;
          final Color colorTexto = saldo == null
              ? cs.onSurfaceVariant
              : pendiente <= 0
              ? cs.onTertiaryContainer
              : abonado > 0
              ? cs.onPrimaryContainer
              : cs.onErrorContainer;

          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(ventaDetalladaProvider(id));
              ref.invalidate(saldoVentaProvider(id));
              ref.invalidate(abonosVentaProvider(id));
            },
            child: SingleChildScrollView(
              child: Padding(
                padding: AppLayout.centeredPadding(
                  context,
                  maxWidth: AppLayout.detailMaxWidth,
                  vertical: 0,
                  horizontal: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),
                    TransactionHeaderCard(
                      chip: Chip(
                        label: Text(estado),
                        backgroundColor: colorFondo,
                        labelStyle: tt.bodySmall?.copyWith(
                          color: colorTexto,
                          fontWeight: FontWeight.w500,
                        ),
                        side: BorderSide.none,
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'VENTA',
                            style: tt.labelSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.8,
                              color: cs.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '#VEN-${infoVenta['id_venta']}-${fechaORD(infoVenta['fecha'] ?? '')}',
                            style: tt.titleSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: cs.primary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${infoVenta['nombre_cliente'] ?? ''} ${infoVenta['apellido_cliente'] ?? ''}',
                            style: tt.bodySmall?.copyWith(
                              color: cs.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            fecha(infoVenta['fecha'] ?? ''),
                            style: tt.bodySmall?.copyWith(
                              color: cs.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    seccionEtiqueta("Productos", cs),
                    const SizedBox(height: 8),
                    tableResume(cs, tt, itemsFormateados, [
                      'Producto',
                      'Cantidad',
                      'Precio',
                      'Total',
                    ]),
                    const SizedBox(height: 20),
                    seccionEtiqueta("Resumen", cs),
                    const SizedBox(height: 8),
                    cartaResume(
                      grandTotal: 0,
                      cs: cs,
                      children: [
                        resumenFila(
                          label: "Subtotal ($numArticulos artículos)",
                          value: monedaDesde(venta['total']),
                          cs: cs,
                        ),
                        resumenFila(label: "Descuento", value: "0", cs: cs),
                        resumenFila(
                          label: "IVA(16%) - no aplica",
                          value: "0",
                          cs: cs,
                        ),
                        const SizedBox(height: 4),
                        Divider(color: cs.outlineVariant),
                        const SizedBox(height: 4),
                        resumenFila(
                          label: "Total",
                          isTotal: true,
                          value: calcularTotal([
                            double.tryParse(
                                  venta['total']?.toString() ?? '0',
                                ) ??
                                0,
                            0,
                            0,
                          ]),
                          cs: cs,
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    seccionEtiqueta("Abonos", cs),
                    const SizedBox(height: 8),
                    cartaResume(
                      grandTotal: 0,
                      cs: cs,
                      children: [
                        resumenFila(
                          label: "Abonado",
                          value: monedaDesde(abonado),
                          cs: cs,
                        ),
                        resumenFila(
                          label: "Saldo pendiente",
                          value: monedaDesde(pendiente),
                          valueColor: pendiente > 0 ? cs.error : cs.primary,
                          cs: cs,
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            FilledButton.icon(
                              onPressed: saldo == null || pendiente <= 0
                                  ? null
                                  : () => registrarAbono(pendiente),
                              icon: const Icon(Icons.payments_outlined),
                              label: const Text('Registrar abono'),
                            ),
                            if (saldo != null && pendiente > 0)
                              OutlinedButton(
                                onPressed: liquidarSaldo,
                                child: const Text('Liquidar saldo'),
                              ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        if (abonosAsync.isLoading)
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 12),
                            child: Center(
                              child: SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              ),
                            ),
                          ),
                        if (abonosAsync.hasError)
                          Text(
                            'No se pudieron cargar los abonos',
                            style: tt.bodySmall?.copyWith(color: cs.error),
                          ),
                        if (abonosAsync.asData?.value.isEmpty ?? true)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Text(
                              'Sin abonos registrados',
                              style: tt.bodySmall?.copyWith(
                                color: cs.onSurfaceVariant,
                              ),
                            ),
                          )
                        else
                          for (final abono in abonosAsync.asData!.value)
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: const Icon(Icons.payments_rounded),
                              title: Text(monedaDesde(abono.monto)),
                              subtitle: Text(
                                '${fecha(abono.fecha.toIso8601String())}${abono.nota != null ? ' · ${abono.nota}' : ''}',
                              ),
                              trailing: abono.id == null
                                  ? null
                                  : IconButton(
                                      icon: const Icon(Icons.undo_rounded),
                                      tooltip: 'Anular abono',
                                      onPressed: () => anularAbono(abono),
                                    ),
                            ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
        error: (err, stack) => ErrorView(
          message: 'Error al cargar la venta',
          description: err.toString(),
          onRetry: () => ref.invalidate(ventaDetalladaProvider(id)),
        ),
        loading: () => const SkeletonCompraDetalle(),
      ),
    );
  }
}
