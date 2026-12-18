import 'package:cafe_valdivia/Components/app_navigation.dart';
import 'package:cafe_valdivia/Pages/Caja/caja_page.dart';
import 'package:cafe_valdivia/Pages/Clientes/cliente_lista.dart';
import 'package:cafe_valdivia/Pages/Compras/compra_list_page.dart';
import 'package:cafe_valdivia/Pages/Home/home.dart';
import 'package:cafe_valdivia/Pages/Venta/venta_lista_page.dart';
import 'package:cafe_valdivia/Pages/OrdenProduccion/orden_produccion_lista_page.dart';
import 'package:cafe_valdivia/Pages/Articulos/articulo_lista_page.dart';
import 'package:cafe_valdivia/Pages/Producto/producto_lista_page.dart';
import 'package:cafe_valdivia/Pages/Proveedor/proveedor_lista.dart';
import 'package:cafe_valdivia/Pages/Receta/receta_lista_page.dart';
import 'package:cafe_valdivia/core/layout/app_layout.dart';
import 'package:cafe_valdivia/providers/app_reload_provider.dart';
import 'package:cafe_valdivia/providers/navigation_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Contenedor principal de la aplicación.
///
/// En teléfonos muestra la página activa tal cual, con su propio drawer. En
/// tabletas y computadoras coloca una navegación lateral fija y deja el resto
/// del ancho para el contenido.
class NavigationScreen extends ConsumerWidget {
  const NavigationScreen({super.key});

  // Cada índice de esta lista se corresponde con un destino de
  // [appDestinations] y con el valor de [navigationProvider].
  static final List<Widget> _pages = [
    const Home(),
    const CompraListPage(),
    const Clientelista(),
    const ProveedorLista(),
    const InsumoListaPage(),
    const ProductoListaPage(),
    const RecetaListaPage(),
    const VentaListaPage(),
    const CajaPage(),
    const OrdenProduccionListaPage(),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formFactor = AppLayout.of(context);
    final currentPageIndex = ref.watch(navigationProvider);
    final recarga = ref.watch(appReloadProvider);

    final page = KeyedSubtree(
      // Al importar una base se incrementa la recarga para remontar la
      // sección visible y descartar los datos en caché de los providers.
      key: ValueKey('nav_${currentPageIndex}_$recarga'),
      child: _pages[currentPageIndex],
    );

    // En teléfonos cada página conserva su AppBar y su drawer; el shell no
    // necesita agregar nada alrededor.
    if (!formFactor.usesSideNavigation) return page;

    return Scaffold(
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppSideNavigation(extended: formFactor.showsNavigationLabels),
          const VerticalDivider(width: 1, thickness: 1),
          Expanded(child: page),
        ],
      ),
    );
  }
}
