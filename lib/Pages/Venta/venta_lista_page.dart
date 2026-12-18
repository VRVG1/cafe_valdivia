import 'package:cafe_valdivia/Components/app_navigation.dart';
import 'package:cafe_valdivia/Components/appbar_chips.dart';
import 'package:cafe_valdivia/Components/error_view.dart';
import 'package:cafe_valdivia/Components/listview_custom.dart';
import 'package:cafe_valdivia/Components/loading_view.dart';
import 'package:cafe_valdivia/Debug/debug_utils.dart';
import 'package:cafe_valdivia/Pages/Venta/agregar_venta_page.dart';
import 'package:cafe_valdivia/Pages/Venta/detalle_venta_page.dart';
import 'package:cafe_valdivia/core/models/tipo_busqueda.dart';
import 'package:cafe_valdivia/core/utils/format_currency.dart';
import 'package:cafe_valdivia/core/utils/tranformar_fecha.dart';
import 'package:cafe_valdivia/providers/Venta/venta_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class VentaListaPage extends ConsumerWidget {
  const VentaListaPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncVentas = debugOverride(
      ref,
      'ventas',
      ref.watch(ventasfiltradosProvider),
    );
    final ColorScheme cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppbarChips(
        titulo: "Ventas",
        labelText: "Buscar Venta...",
        extraFilters: [TipoBusqueda.fecha, TipoBusqueda.pagado],
        backOption: false,
        // Hamburguesa que abre el drawer lateral compartido.
        showDrawer: true,
        // Menú de opciones (tres puntos) compartido con el Home.
        actions: const [OptionsMenuButton()],
      ),
      // Drawer compartido con todas las secciones.
      drawer: appDrawerFor(context),
      floatingActionButton: FloatingActionButton(
        tooltip: "Agregar Venta",
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => AgregarVentaPage(),

              fullscreenDialog: true,
            ),
          );
        },
        child: const Icon(Icons.add_rounded),
      ),
      body: asyncVentas.when(
        data: (ventas) {
          if (ventas.isEmpty) {
            return ErrorView(message: "No hay ventas para mostrar");
          }
          return ListviewCustom<Map<String, dynamic>>(
            bottomeSpace: 80,
            data: ventas,
            hasDismissible: false,
            keyBuilder: (Map<String, dynamic> venta) {
              final id = venta['venta']?['id_venta'];
              return ValueKey<Object>(
                id != null ? 'venta-$id' : venta.hashCode,
              );
            },
            leadingBuilder: (Map<String, dynamic> venta) {
              final info = venta['venta'] ?? venta;
              final bool esPagada = info['pagado'] == 1;
              final bool tieneSaldoPendiente = _aDouble(info['saldo']) > 0;
              return Icon(
                Icons.point_of_sale_rounded,
                // Las ventas con saldo pendiente también se muestran en rojo.
                color: esPagada && !tieneSaldoPendiente
                    ? cs.tertiary
                    : cs.error,
              );
            },
            titleBuilder: (Map<String, dynamic> venta) {
              final info = venta['venta'] ?? venta;
              final nombre = info['nombre_cliente'] ?? 'Sin cliente';
              final apellido = info['apellido_cliente'] ?? '';
              return Text(
                '$nombre $apellido',
                style: TextStyle(fontWeight: FontWeight.bold),
              );
            },
            subtitleBuilder: (Map<String, dynamic> venta) {
              final info = venta['venta'] ?? venta;
              return Text(fecha(info['fecha'] ?? ''));
            },
            trailingBuilder: (Map<String, dynamic> venta) {
              return Text(
                monedaDesde(venta['total']),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: cs.primary,
                ),
              );
            },
            onTapCallback: (Map<String, dynamic> venta) {
              final id = venta['venta']?['id_venta'];
              if (id != null) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetalleVentaPage(id: id),
                  ),
                );
              }
            },
          );
        },
        error: (err, stack) => ErrorView(
          message: 'Error al cargar las ventas \n $err \n $stack',
          onRetry: () {
            ref.invalidate(ventaProvider);
          },
        ),
        loading: () => SkeletonListTiles(n: 10),
      ),
    );
  }
}

double _aDouble(dynamic valor) {
  if (valor is num) return valor.toDouble();
  return double.tryParse(valor?.toString() ?? '') ?? 0;
}
