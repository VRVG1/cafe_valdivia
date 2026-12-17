import 'package:cafe_valdivia/Components/app_bar_detalles.dart';
import 'package:cafe_valdivia/Components/carta_resume.dart';
import 'package:cafe_valdivia/Components/crud.dart';
import 'package:cafe_valdivia/Components/error_view.dart';
import 'package:cafe_valdivia/Components/loading_view.dart';
import 'package:cafe_valdivia/Components/resumen_fila.dart';
import 'package:cafe_valdivia/Components/table_resume.dart';
import 'package:cafe_valdivia/Components/transaction_header_card.dart';
import 'package:cafe_valdivia/Debug/debug_utils.dart';
import 'package:cafe_valdivia/core/models/detalle_compra.dart';
import 'package:cafe_valdivia/core/utils/detalle_utils.dart';
import 'package:cafe_valdivia/core/utils/format_currency.dart';
import 'package:cafe_valdivia/core/utils/tranformar_fecha.dart';
import 'package:cafe_valdivia/providers/Compra/compra_notifier.dart';
import 'package:cafe_valdivia/Pages/Compras/compra_recibo_pdf.dart';
import 'package:cafe_valdivia/core/layout/app_layout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:printing/printing.dart';

class DetalleCompraPage extends ConsumerWidget {
  const DetalleCompraPage({super.key, required this.id});
  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final compraAsync = debugOverride(
      ref,
      'detalle_compra',
      ref.watch(compraDetalladaProvider(id)),
    );
    final theme = Theme.of(context);
    final ColorScheme cs = theme.colorScheme;
    final tt = theme.textTheme;

    ///funciones
    void changePagado(int pagado) {
      if (pagado == 1) {
        ref.read(compraProvider.notifier).markAsUnPaid(id);
      } else {
        ref.read(compraProvider.notifier).markAsPaid(id);
      }
    }

    Future<void> imprimirRecibo() async {
      final compra = compraAsync.asData?.value;
      if (compra == null) return;
      final detalles = (compra['detalles'] as List<dynamic>? ?? []);
      final items = <ReciboCompraItem>[
        for (final d in detalles)
          ReciboCompraItem(
            producto: (d['nombre_articulo'] ?? 'Producto').toString(),
            cantidad: (d['cantidad'] as num?)?.toDouble() ?? double.tryParse('${d['cantidad']}') ?? 0,
            precio: (d['precio_unitario_compra'] as num?)?.toDouble() ?? double.tryParse('${d['precio_unitario_compra']}') ?? 0,
            total: (d['subtotal'] as num?)?.toDouble() ?? double.tryParse('${d['subtotal']}') ?? 0,
          ),
      ];
      final fechaCompra = DateTime.tryParse('${compra['fecha']}') ?? DateTime.now();
      final bytes = await generarReciboCompraPdf(
        idCompra: (compra['id_compra'] as num?)?.toInt() ?? id,
        fecha: fechaCompra,
        proveedor: (compra['nombre_proveedor'] ?? '').toString(),
        estado: (compra['pagado'] == 1) ? 'Pagado' : 'No pagado',
        items: items,
        total: double.tryParse('${compra['total']}') ?? 0,
      );
      await Printing.layoutPdf(
        name: 'comprobante_compra_${compra['id_compra'] ?? id}.pdf',
        onLayout: (_) async => bytes,
      );
    }

    return Scaffold(
      appBar: AppBarDetalles<DetalleCompra>(
        title: "Detalle de Compra",
        hasMenu: true,
        extraActions: [
          IconButton(
            tooltip: 'Imprimir comprobante',
            icon: const Icon(Icons.print_rounded),
            onPressed: () async {
              try {
                await imprimirRecibo();
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
                }
              }
            },
          ),
        ],
        onDeletePressed: () {
          mostrarDialogoConfirmacion(
            context: context,
            titulo: "Desea eliminar la compra?",
            contenido: "Esta accion no se puede deshacer.\n",
            textoBotonConfirmacion: "Eliminar",
            onConfirm: () => delete(
              context: context,
              ref: ref,
              provider: compraProvider,
              id: id,
              mensajeExito: "Receta eliminada con exito",
            ),
          );
        },
      ),
      body: compraAsync.when(
        data: (compra) {
          final itemsFormateados = reagruparDetalles(
            compra['detalles'],
            precioKey: 'precio_unitario_compra',
          );
          final int numArticulos = numeroDeArticulos(itemsFormateados);
          return RefreshIndicator(
            onRefresh: () async => ref.invalidate(compraDetalladaProvider(id)),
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
                  seccionEtiqueta("ORDEN", cs),
                  TransactionHeaderCard(
                    chip: Chip(
                      label: TextButton(
                        onPressed: () {
                          changePagado(compra['pagado']);
                        },
                        child: Text(
                          (compra['pagado'] == 1) ? "Pagado" : "No Pagado",
                        ),
                      ),
                      backgroundColor: (compra['pagado'] == 1)
                          ? cs.tertiaryContainer
                          : cs.errorContainer,
                      labelStyle: tt.bodySmall?.copyWith(
                        color: (compra['pagado'] == 1)
                            ? cs.onTertiaryContainer
                            : cs.onErrorContainer,
                        fontWeight: FontWeight.w500,
                      ),
                      side: BorderSide.none,
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '#CPR-${compra['id_compra']}-${fechaORD(compra["fecha"])}',
                          style: tt.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: cs.primary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          compra['nombre_proveedor'],
                          style: tt.bodySmall?.copyWith(
                            color: cs.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          fechaHoraHumano(compra["fecha"]),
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
                        label: "Subtotal ($numArticulos articulos)",
                        value: monedaDesde(compra['total']),
                        cs: cs,
                      ),
                      resumenFila(
                        label: "Envido",
                        value: "Gratis",
                        cs: cs,
                        valueColor: cs.tertiary,
                      ),
                      resumenFila(
                        label: "Descuento{Cupon}",
                        value: "0",
                        cs: cs,
                      ),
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
                          double.tryParse(compra['total']) ?? 0,
                          0,
                          0,
                          0,
                        ]),
                        cs: cs,
                      ), //TODO: Ver si se implementa el subtotal, envio, descuento, iva
                    ],
                  ),
                ],
              ),
            ),
          );
        },
        error: (err, stack) => ErrorView(
          message: 'Error al cargar la compra',
          description: err.toString(),
          onRetry: () => ref.invalidate(compraDetalladaProvider(id)),
        ),
        loading: () => const SkeletonCompraDetalle(),
      ),
    );
  }
}
