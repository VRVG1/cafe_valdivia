import 'package:cafe_valdivia/Components/app_bar_detalles.dart';
import 'package:cafe_valdivia/Components/articulo_nombre.dart';
import 'package:cafe_valdivia/Components/crud.dart';
import 'package:cafe_valdivia/Components/detail_element.dart';
import 'package:cafe_valdivia/Components/details_container.dart';
import 'package:cafe_valdivia/Components/error_view.dart';
import 'package:cafe_valdivia/Components/loading_view.dart';
import 'package:cafe_valdivia/Debug/debug_utils.dart';
import 'package:cafe_valdivia/Pages/Receta/receta_editar_page.dart';
import 'package:cafe_valdivia/core/models/receta.dart';
import 'package:cafe_valdivia/core/models/receta_costo.dart';
import 'package:cafe_valdivia/core/models/receta_detalle.dart';
import 'package:cafe_valdivia/core/utils/format_currency.dart';
import 'package:cafe_valdivia/providers/Articulo/articulo_provider.dart';
import 'package:cafe_valdivia/providers/Receta/receta_provider.dart';
import 'package:cafe_valdivia/providers/unidad_medida/unidad_medida_providers.dart';
import 'package:cafe_valdivia/core/layout/app_layout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RecetaDetallePage extends ConsumerWidget {
  final int recetaId;

  const RecetaDetallePage({super.key, required this.recetaId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    final asyncReceta = debugOverride(
      ref,
      'receta_detalle',
      ref.watch(recetaDetailProvider(recetaId)),
    );
    final asyncDetalles = debugOverride(
      ref,
      'receta_detalles',
      ref.watch(recetaDetallesProvider(recetaId)),
    );
    final asyncCostos = debugOverride(
      ref,
      'receta_costos',
      ref.watch(recetaCostosProvider(recetaId)),
    );
    final asyncProductos = debugOverride(
      ref,
      'receta_productos',
      ref.watch(productosProviderProvider),
    );

    return Scaffold(
      appBar: AppBarDetalles<Receta>(
        hasMenu: true,
        onPrimaryPressed: () {
          final receta = asyncReceta.asData?.value;
          if (receta != null) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => EditarRecetaPage(receta: receta),
              ),
            ).then((_) => ref.invalidate(recetaDetailProvider(recetaId)));
          }
        },
        title: "Detalle Receta",
        onDeletePressed: () {
          mostrarDialogoConfirmacion(
            context: context,
            titulo: "Eliminar receta",
            contenido:
                "Esta accion no se puede deshacer.\n"
                "Se eliminara la receta y sus componentes.",
            textoBotonConfirmacion: "Eliminar",
            onConfirm: () => delete(
              context: context,
              ref: ref,
              provider: recetaProviderProvider,
              id: recetaId,
              mensajeExito: "Receta eliminada con exito",
            ),
          );
        },
      ),
      body: asyncReceta.when(
        data: (receta) {
          return SingleChildScrollView(
            padding: AppLayout.centeredPadding(
              context,
              maxWidth: AppLayout.detailMaxWidth,
              vertical: 16,
              horizontal: 16,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DetailsContainer<Receta>(
                  title: "Informacion general",
                  elements: [
                    DetailElement(
                      icon: const Icon(Icons.menu_book_rounded),
                      title: const Text("Nombre"),
                      description: Text(receta.nombre),
                    ),
                    DetailElement(
                      icon: const Icon(Icons.category_rounded),
                      title: const Text("Producto final"),
                      description: asyncProductos.when(
                        data: (productos) {
                          final match = productos.where(
                            (p) => p.id == receta.idArticuloProducto,
                          );
                          return Text(
                            match.isNotEmpty
                                ? match.first.nombre
                                : "ID: ${receta.idArticuloProducto}",
                          );
                        },
                        loading: () => SkeletonLine(),
                        error: (_, _) =>
                            Text("ID: ${receta.idArticuloProducto}"),
                      ),
                    ),
                    DetailElement(
                      icon: const Icon(
                        Icons.production_quantity_limits_rounded,
                      ),
                      title: const Text("Cantidad base"),
                      description: Text("${receta.cantidad_base} unidades"),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                DetailsContainer<Receta>(
                  title: "Componentes",
                  elements: [
                    asyncDetalles.when(
                      data: (detalles) {
                        if (detalles.isEmpty) {
                          return const Text("No hay componentes registrados");
                        }
                        return _buildComponentesList(
                          context,
                          ref,
                          detalles,
                          asyncCostos.asData?.value ?? const <RecetaCosto>[],
                          cs,
                          tt,
                        );
                      },
                      loading: () =>
                          const Center(child: CircularProgressIndicator()),
                      error: (e, _) => Text("Error: $e"),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                DetailsContainer<Receta>(
                  title: "Costo estimado",
                  elements: [
                    asyncCostos.when(
                      data: (costos) {
                        if (costos.isEmpty) {
                          return const Text("Sin costos disponibles");
                        }
                        final total = costos.first.costoTotalRecetaEstimado;
                        final base = receta.cantidad_base;
                        return Column(
                          children: [
                            DetailElement(
                              icon: const Icon(Icons.calculate_rounded),
                              title: const Text("Total de la receta"),
                              description: Text(moneda(total)),
                            ),
                            DetailElement(
                              icon: const Icon(Icons.inventory_2_rounded),
                              title: const Text("Costo por unidad producida"),
                              description: Text(
                                base > 0
                                    ? moneda(total / base)
                                    : "Cantidad base inválida",
                              ),
                            ),
                          ],
                        );
                      },
                      loading: () => const SkeletonLine(),
                      error: (_, _) =>
                          const Text("No se pudo calcular el costo"),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
        loading: () => const SkeletonRecetaDetalle(),
        error: (e, _) => ErrorView(message: 'Error al cargar la receta'),
      ),
    );
  }

  Widget _buildComponentesList(
    BuildContext context,
    WidgetRef ref,
    List<RecetaDetalle> detalles,
    List<RecetaCosto> costos,
    ColorScheme cs,
    TextTheme tt,
  ) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              flex: 3,
              child: Text(
                "Componente",
                style: tt.labelMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: cs.onSurfaceVariant,
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Text(
                "Cant.",
                style: tt.labelMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: cs.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            Expanded(
              flex: 1,
              child: Text(
                "Unidad",
                style: tt.labelMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: cs.onSurfaceVariant,
                ),
                textAlign: TextAlign.right,
              ),
            ),
            Expanded(
              flex: 2,
              child: Text(
                "Costo",
                style: tt.labelMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: cs.onSurfaceVariant,
                ),
                textAlign: TextAlign.right,
              ),
            ),
          ],
        ),
        const Divider(),
        ...detalles.map((d) {
          final costosDelComponente = costos
              .where((c) => c.idComponente == d.idArticulo)
              .toList();
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: ArticuloNombre(articuloId: d.idArticulo),
                ),
                Expanded(
                  flex: 1,
                  child: Text(
                    d.cantidad.toStringAsFixed(2),
                    textAlign: TextAlign.center,
                    style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: _UnidadNombre(
                    unidadId: d.idUnidad,
                    textAlign: TextAlign.right,
                    style: tt.bodyMedium,
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    costosDelComponente.isEmpty
                        ? '-'
                        : moneda(costosDelComponente.first.costoComponente),
                    textAlign: TextAlign.right,
                    style: tt.bodyMedium,
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}

class _UnidadNombre extends ConsumerWidget {
  final int unidadId;
  final TextAlign textAlign;
  final TextStyle? style;

  const _UnidadNombre({
    required this.unidadId,
    required this.textAlign,
    this.style,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncUnidad = debugOverride(
      ref,
      'detalle_receta_unidad',
      ref.watch(unidadMedidaDetailProvider(unidadId)),
    );
    return asyncUnidad.when(
      data: (unidad) => Text(unidad.nombre, textAlign: textAlign, style: style),
      loading: () => SkeletonLine(),
      error: (_, _) => Text("ID: $unidadId", textAlign: textAlign),
    );
  }
}
