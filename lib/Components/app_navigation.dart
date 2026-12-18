import 'package:cafe_valdivia/Pages/Options/options_list.dart';
import 'package:cafe_valdivia/core/layout/app_layout.dart';
import 'package:cafe_valdivia/core/theme/app_constants.dart';
import 'package:cafe_valdivia/providers/filtro_busqueda_notifier.dart';
import 'package:cafe_valdivia/providers/navigation_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Destino del menú principal.
///
/// El orden de [appDestinations] debe coincidir con el índice de
/// [navigationProvider] y con la lista `pages` de `NavigationScreen`.
class AppDestination {
  const AppDestination({required this.icon, required this.label});

  final IconData icon;
  final String label;
}

const List<AppDestination> appDestinations = [
  AppDestination(icon: Icons.home_rounded, label: 'Home'),
  AppDestination(icon: Icons.add_shopping_cart_rounded, label: 'Compras'),
  AppDestination(icon: Icons.account_circle_rounded, label: 'Clientes'),
  AppDestination(icon: Icons.local_shipping_rounded, label: 'Proveedor'),
  AppDestination(icon: Icons.trolley, label: 'Articulo'),
  AppDestination(icon: Icons.coffee_rounded, label: 'Producto'),
  AppDestination(icon: Icons.receipt_rounded, label: 'Recetas'),
  AppDestination(icon: Icons.point_of_sale_rounded, label: 'Ventas'),
  AppDestination(icon: Icons.account_balance_wallet_rounded, label: 'Caja'),
  AppDestination(
    icon: Icons.precision_manufacturing_rounded,
    label: 'Prod. Órdenes',
  ),
];

/// Cambia la sección visible y limpia los filtros de la sección anterior.
void _irADestino(WidgetRef ref, int index) {
  ref.invalidate(filtroBusquedaProvider);
  ref.read(navigationProvider.notifier).goTo(index);
}

/// Drawer compacto que se usa únicamente en teléfonos.
///
/// En tableta y escritorio la navegación se muestra siempre mediante
/// [AppSideNavigation]; por eso las pantallas solo deben agregar este drawer
/// cuando [AppLayout.isCompact] es true (ver [appDrawerFor]).
class AppDrawer extends ConsumerWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(navigationProvider);

    return SafeArea(
      child: NavigationDrawer(
        selectedIndex: selectedIndex,
        onDestinationSelected: (int index) {
          _irADestino(ref, index);
          Navigator.pop(context);
        },
        children: [
          const _BrandHeader(extended: true),
          const Divider(height: 1),
          const SizedBox(height: 8),
          for (final destino in appDestinations)
            NavigationDrawerDestination(
              icon: Icon(destino.icon),
              label: Text(destino.label),
            ),
        ],
      ),
    );
  }
}

/// Devuelve el drawer modal solo en pantallas compactas.
///
/// En tabletas y computadoras la navegación ya está visible en
/// [AppSideNavigation]; dejar el drawer activo permitiría abrirlo por error
/// con el gesto de borde.
Widget? appDrawerFor(BuildContext context) {
  return AppLayout.isCompact(context) ? const AppDrawer() : null;
}

/// Navegación lateral fija para tabletas y computadoras.
///
/// En tabletas se muestra una barra angosta con iconos y tooltips. En
/// escritorio se expande para incluir el nombre de cada sección.
class AppSideNavigation extends ConsumerWidget {
  const AppSideNavigation({super.key, required this.extended});

  /// `true` muestra un panel ancho con etiquetas (escritorio); `false` una
  /// barra de iconos (tableta).
  final bool extended;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cs = Theme.of(context).colorScheme;
    final selectedIndex = ref.watch(navigationProvider);

    return Material(
      color: cs.surfaceContainer,
      child: SizedBox(
        width: extended ? AppLayout.sidePanelWidth : AppLayout.railWidth,
        child: SafeArea(
          child: Column(
            children: [
              _BrandHeader(extended: extended),
              Divider(height: 1, color: cs.outlineVariant),
              Expanded(
                child: Scrollbar(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 10,
                    ),
                    itemCount: appDestinations.length,
                    itemBuilder: (context, index) {
                      final destino = appDestinations[index];
                      return _SideNavigationItem(
                        icon: destino.icon,
                        label: destino.label,
                        selected: selectedIndex == index,
                        extended: extended,
                        onTap: () => _irADestino(ref, index),
                      );
                    },
                  ),
                ),
              ),
              Divider(height: 1, color: cs.outlineVariant),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                child: _SideNavigationItem(
                  icon: Icons.more_horiz_rounded,
                  label: 'Opciones',
                  selected: false,
                  extended: extended,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const OptionsList(),
                        fullscreenDialog: true,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Encabezado con la marca de la aplicación.
class _BrandHeader extends StatelessWidget {
  const _BrandHeader({required this.extended});

  final bool extended;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: extended ? 20 : 0,
        vertical: 16,
      ),
      child: Row(
        mainAxisAlignment: extended
            ? MainAxisAlignment.start
            : MainAxisAlignment.center,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: cs.primaryContainer,
              borderRadius: AppRadius.mdCircular,
            ),
            child: Icon(Icons.coffee_rounded, color: cs.onPrimaryContainer),
          ),
          if (extended) ...[
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Cafe Valdivia',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: tt.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Administración',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Elemento de navegación de [AppSideNavigation].
class _SideNavigationItem extends StatelessWidget {
  const _SideNavigationItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.extended,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final bool extended;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    Widget item = Material(
      color: selected ? cs.secondaryContainer : Colors.transparent,
      borderRadius: AppRadius.xlCircular,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.xlCircular,
        child: SizedBox(
          height: 52,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: extended ? 16 : 0),
            child: Row(
              mainAxisAlignment: extended
                  ? MainAxisAlignment.start
                  : MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  color: selected
                      ? cs.onSecondaryContainer
                      : cs.onSurfaceVariant,
                ),
                if (extended) ...[
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: tt.labelLarge?.copyWith(
                        color: selected
                            ? cs.onSecondaryContainer
                            : cs.onSurfaceVariant,
                        fontWeight: selected
                            ? FontWeight.w700
                            : FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: extended
          ? item
          : Tooltip(
              message: label,
              waitDuration: const Duration(milliseconds: 350),
              child: item,
            ),
    );
  }
}

/// Botón de opciones (tres puntos) que abre el listado de configuración.
///
/// Extraído para compartir el mismo menú tanto en la AppBar del Home como en
/// las AppBars de búsqueda de cada sección.
class OptionsMenuButton extends StatelessWidget {
  const OptionsMenuButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.more_vert_rounded),
      tooltip: "Opciones",
      onPressed: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => const OptionsList(),
            fullscreenDialog: true,
          ),
        );
      },
    );
  }
}
