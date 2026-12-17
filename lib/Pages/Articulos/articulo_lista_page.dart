import 'package:cafe_valdivia/Components/app_navigation.dart';
import 'package:cafe_valdivia/Components/appbar_chips.dart';
import 'package:cafe_valdivia/Components/crud.dart';
import 'package:cafe_valdivia/Components/error_view.dart';
import 'package:cafe_valdivia/Components/listview_custom.dart';
import 'package:cafe_valdivia/Components/loading_view.dart';
import 'package:cafe_valdivia/Debug/debug_utils.dart';
import 'package:cafe_valdivia/Pages/Articulos/agregar_articulo_page.dart';
import 'package:cafe_valdivia/Pages/Articulos/editar_articulo_page.dart';
import 'package:cafe_valdivia/Pages/Articulos/articulo_detallado_page.dart';
import 'package:cafe_valdivia/core/models/articulo.dart';
import 'package:cafe_valdivia/Pages/Articulos/unidad_medida_nombre.dart';
import 'package:cafe_valdivia/core/models/tipo_busqueda.dart';
import 'package:cafe_valdivia/core/theme/stock_nivel.dart';
import 'package:cafe_valdivia/providers/Articulo/articulo_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class InsumoListaPage extends ConsumerWidget {
  const InsumoListaPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncArticulo = debugOverride(
      ref,
      'articulos',
      ref.watch(articulosFiltradosProvider),
    );

    return Scaffold(
      appBar: AppbarChips(
        titulo: "Artículos",
        extraFilters: [TipoBusqueda.costo],
        backOption: false,
        // Hamburguesa que abre el drawer lateral compartido.
        showDrawer: true,
        labelText: "Buscar articulo...",
        // Menú de opciones (tres puntos) compartido con el Home.
        actions: const [OptionsMenuButton()],
      ),
      // Drawer compartido con todas las secciones.
      drawer: appDrawerFor(context),
      floatingActionButton: FloatingActionButton(
        tooltip: "Agregar Articulo",
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => AgregarArticuloPage(),
              fullscreenDialog: true,
            ),
          );
        },
        child: const Icon(Icons.add_rounded),
      ),
      body: Column(
        children: [
          _buildAlertaStockBajo(context, ref),
          Expanded(
            child: asyncArticulo.when(
              data: (articulos) {
                if (articulos.isEmpty) {
                  return ErrorView(message: 'No hay articulos para mostrar.');
                }
                return ListviewCustom<Articulo>(
                  data: articulos,
                  bottomeSpace: 80,
                  keyBuilder: (articulo) {
                    return ValueKey(
                      articulo.id != null
                          ? 'articulo-${articulo.id}'
                          : articulo.hashCode,
                    );
                  },
                  leadingBuilder: (articulo) =>
                      const Icon(Icons.inventory_2_rounded),
                  titleBuilder: (articulo) => Text(articulo.nombre),
                  trailingBuilder: (articulo) => Text(
                    "\$${articulo.costoUnitario.toStringAsFixed(2)}",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitleBuilder: (articulo) {
                    final nivel = NivelStock.desdeMinimo(
                      articulo.stock,
                      articulo.stockMinimo,
                    );
                    final cs = Theme.of(context).colorScheme;
                    return Row(
                      children: [
                        Text(
                          articulo.stock.toString(),
                          style: TextStyle(
                            color: nivel.colorBadge(cs),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (nivel.requiereAviso) ...[
                          const Text(" · "),
                          Icon(
                            nivel.icono(cs),
                            size: 16,
                            color: nivel.colorIcono(cs),
                          ),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              nivel.etiqueta,
                              style: TextStyle(color: nivel.colorIcono(cs)),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                        const Text(" "),
                        UnidadMedidaNombre(unidadMedidaId: articulo.idUnidad),
                      ],
                    );
                  },
                  onTapCallback: (articulo) {
                    if (articulo.id != null) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              ArticuloDetalladoPage(articuloId: articulo.id!),
                        ),
                      );
                    }
                  },
                  onEditDismissed: (articulo) async {
                    if (articulo.id != null) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              EditarArticuloPage(articulo: articulo),
                        ),
                      );
                    }
                    return false;
                  },
                  onDeleteDismissed: (articulo) async {
                    final bool confirmar =
                        await mostrarDialogoConfirmacion(
                          context: context,
                          titulo: "Seguro que quiere eliminar este cliente?",
                          contenido: "Esta accion no se puede deshacer",
                          textoBotonConfirmacion: "Eliminar",
                          onConfirm: () => delete(
                            context: context,
                            ref: ref,
                            provider: articuloProviderProvider,
                            id: articulo.id!,
                            mensajeExito: "El articulo se ha borrado con exito",
                            detalle: false,
                          ),
                        ) ??
                        false;

                    if (confirmar) {
                      return true;
                    }
                    return false;
                  },
                );
              },
              error: (err, stack) => ErrorView(
                message: 'Error al cargar los artículos',
                onRetry: () => ref.invalidate(articuloProviderProvider),
              ),
              loading: () => const SkeletonListTiles(
                n: 10,
              ), //TODO: Ver si existe una forma de poner el numero de items dependiendo del dispositivo o poner un numero fijo
            ),
          ),
        ],
      ),
    );
  }

  /// Aviso proactivo cuando hay artículos en o por debajo de su stock mínimo.
  Widget _buildAlertaStockBajo(BuildContext context, WidgetRef ref) {
    final asyncBajos = ref.watch(articulosStockBajoProvider);
    return asyncBajos.when(
      data: (bajos) {
        if (bajos.isEmpty) return const SizedBox.shrink();
        final cs = Theme.of(context).colorScheme;
        return Container(
          width: double.infinity,
          margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: cs.errorContainer,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(Icons.warning_amber_rounded, color: cs.onErrorContainer),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '${bajos.length} artículo(s) en o por debajo del stock mínimo',
                  style: TextStyle(color: cs.onErrorContainer),
                ),
              ),
            ],
          ),
        );
      },
      loading: () => const SizedBox.shrink(),
      error: (Object error, StackTrace stackTrace) => const SizedBox.shrink(),
    );
  }
}
