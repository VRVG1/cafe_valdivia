import 'package:cafe_valdivia/Components/app_build_text_field.dart';
import 'package:cafe_valdivia/Components/cart_modal_handle.dart';
import 'package:cafe_valdivia/Components/cart_modal_resume.dart';
import 'package:cafe_valdivia/Components/crud.dart';
import 'package:cafe_valdivia/Components/listview_custom.dart';
import 'package:cafe_valdivia/Components/quantity_buttons_widget.dart';
import 'package:cafe_valdivia/Components/show_cart_item_modify_dialog.dart';
import 'package:cafe_valdivia/Components/show_cart_options_sheet.dart';
import 'package:cafe_valdivia/Components/show_abono_modal.dart';
import 'package:cafe_valdivia/Pages/Venta/venta_seleccion_cliente_page.dart';
import 'package:cafe_valdivia/Pages/Venta/venta_seleccion_producto_page.dart';
import 'package:cafe_valdivia/core/models/articulo.dart';
import 'package:cafe_valdivia/core/models/cliente.dart';
import 'package:cafe_valdivia/core/models/venta.dart';
import 'package:cafe_valdivia/core/models/detalle_venta.dart';
import 'package:cafe_valdivia/core/theme/app_constants.dart';
import 'package:cafe_valdivia/core/utils/format_currency.dart';
import 'package:cafe_valdivia/core/utils/precio_distribuidor.dart';
import 'package:cafe_valdivia/providers/Venta/venta_notifier.dart';
import 'package:cafe_valdivia/providers/filtro_busqueda_notifier.dart';
import 'package:cafe_valdivia/providers/Caja/caja_providers.dart';
import 'package:cafe_valdivia/core/layout/app_layout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

const Object _grupoCantidad = 'grupo_cantidad';

class AgregarVentaPage extends ConsumerStatefulWidget {
  const AgregarVentaPage({super.key});

  @override
  AgregarVentaPageState createState() => AgregarVentaPageState();
}

class AgregarVentaPageState extends ConsumerState<AgregarVentaPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final FocusNode _focusNodeTextField = FocusNode();

  // Notifier del buscador cacheado: se usa para limpiar el filtro desde los
  // eventos que cierran la pantalla (no se puede hacer en dispose(), porque
  // modificar un provider durante el dispose está prohibido por Riverpod).
  late final FiltroBusquedaNotifier _filtroBusqueda;

  final bool _isLoading = false;
  bool _isButtonsExpresive = false;
  bool _isNegative = false;

  final _clienteProducto = <String, dynamic>{"cliente": "", "producto": ""};

  final TextEditingController _cantidadController = TextEditingController(
    text: "0",
  );
  final TextEditingController _clienteController = TextEditingController();
  final TextEditingController _productoController = TextEditingController();
  final TextEditingController _precioController = TextEditingController(
    text: "0",
  );
  final TextEditingController _descripcionController = TextEditingController();
  final TextEditingController _fechaController = TextEditingController();

  DateTime _fechaSeleccionada = DateTime.now();

  List<Map<String, dynamic>> carritoDeVentas = [];

  Future<void> _recibirDatos(
    BuildContext context,
    Widget widget,
    TextEditingController controller,
    String eleccion,
  ) async {
    ref.read(filtroBusquedaProvider.notifier).limpiar();

    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => widget),
    );

    if (result == null) return;

    setState(() {
      controller.text = result.nombre;
      _clienteProducto[eleccion] = result;
      if (eleccion == 'producto' || eleccion == 'cliente') {
        _actualizarPrecioSegunCliente();
      }
    });
    if (!context.mounted) return;
  }

  /// El precio se precarga con el de distribuidor cuando el cliente elegido
  /// está marcado como tal; el cajero puede ajustarlo igual que antes.
  void _actualizarPrecioSegunCliente() {
    final producto = _clienteProducto['producto'];
    if (producto is! Articulo) return;
    final cliente = _clienteProducto['cliente'];
    _precioController.text = precioParaCliente(
      producto,
      cliente is Cliente ? cliente : null,
    ).toString();
  }

  @override
  void initState() {
    super.initState();
    _focusNodeTextField.addListener(() {
      if (_focusNodeTextField.hasFocus) {
        setState(() {
          _isButtonsExpresive = true;
        });
      }
    });
    _filtroBusqueda = ref.read(filtroBusquedaProvider.notifier);
    _fechaController.text = _formatearFecha(_fechaSeleccionada);
  }

  // Cierra la pantalla dejando el buscador limpio. Se invoca desde los botones
  // (eventos de usuario), que es el lugar correcto para modificar providers:
  // en dispose() Riverpod lo prohíbe ("Tried to modify a provider while the
  // widget tree was building").
  void _cerrarPantalla() {
    _filtroBusqueda.limpiar();
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _focusNodeTextField.dispose();
    _cantidadController.dispose();
    _clienteController.dispose();
    _productoController.dispose();
    _descripcionController.dispose();
    _precioController.dispose();
    _fechaController.dispose();
    super.dispose();
  }

  String _formatearFecha(DateTime fecha) {
    return DateFormat("dd/MM/yyyy HH:mm", 'es').format(fecha);
  }

  Future<void> _seleccionarFecha() async {
    final DateTime? fecha = await showDatePicker(
      context: context,
      initialDate: _fechaSeleccionada,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (fecha == null || !mounted) return;

    final TimeOfDay? hora = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_fechaSeleccionada),
    );
    if (hora == null || !mounted) return;

    setState(() {
      _fechaSeleccionada = DateTime(
        fecha.year,
        fecha.month,
        fecha.day,
        hora.hour,
        hora.minute,
      );
      _fechaController.text = _formatearFecha(_fechaSeleccionada);
    });
  }

  void _incrementarCantidad(int valor) {
    double actual = double.tryParse(_cantidadController.text) ?? 0;
    setState(() {
      _cantidadController.text = (actual + valor).toString();
    });
  }

  void _agregarAlCarrito() {
    if (_formKey.currentState?.validate() ?? false) {
      final producto = {
        'nombre': _clienteProducto['producto'].nombre,
        'cantidad': double.tryParse(_cantidadController.text),
        'precio': double.tryParse(_precioController.text),
        'articulo': _clienteProducto['producto'],
        'cliente': _clienteProducto['cliente'],
      };

      setState(() {
        carritoDeVentas.add(producto);
        _cantidadController.text = "";
        _productoController.text = "";
        _precioController.text = "";
      });
    }
  }

  Future<int?> _procesarVenta(
    Venta venta,
    List<DetalleVenta> detalleVenta,
  ) async {
    return await create(
      context: context,
      ref: ref,
      provider: ventaProvider,
      element: venta,
      detalles: true,
      detallesElement: detalleVenta,
      mensajeExito: "Venta realizada con éxito",
    );
  }

  Future<void> _resumenVenta(AbonoForm abono) async {
    final cliente = carritoDeVentas.first['cliente'];

    // `pagado` se deriva de los abonos: si el usuario abona el total, el
    // repositorio lo marca como pagado al registrar el abono.
    Venta venta = Venta(
      idCliente: cliente.id,
      fecha: _fechaSeleccionada,
      pagado: false,
      estado: VentaEstado.pendiente,
      detalles: abono.nota ?? _descripcionController.text,
    );

    final List<DetalleVenta> detallesVentaList = [];
    for (var elemento in carritoDeVentas) {
      DetalleVenta detalleVenta = DetalleVenta(
        idVenta: 0,
        idArticulo: elemento['articulo'].id,
        cantidad: ((elemento['cantidad'] as double?) ?? 0).toDouble(),
        precioUnitarioVenta: elemento['precio'],
      );
      detallesVentaList.add(detalleVenta);
    }

    final int? ventaId = await _procesarVenta(venta, detallesVentaList);
    if (ventaId == null || abono.monto <= 0 || !mounted) return;

    try {
      await ref
          .read(ventaProvider.notifier)
          .registrarAbono(
            ventaId,
            monto: abono.monto,
            fecha: abono.fecha,
            nota: abono.nota,
            metodoPago: abono.metodoPago,
            idCuenta: abono.idCuenta,
          );
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('No se pudo registrar el abono: $error')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Nueva Venta",
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.onSurface,
          ),
        ),
        leading: IconButton(
          tooltip: "Cerrar",
          onPressed: _cerrarPantalla,
          icon: Icon(Icons.close_rounded),
        ),
      ),
      body: Stack(
        children: [
          Form(
            key: _formKey,
            child: SingleChildScrollView(
              padding: AppLayout.centeredPadding(
                context,
                maxWidth: 900,
                vertical: 0,
              ).copyWith(top: 32, bottom: 120),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  _buildAgregarCliente(),
                  const SizedBox(height: 16),
                  _buildFecha(),
                  const SizedBox(height: 16),
                  _buildAgregarProducto(),
                  const SizedBox(height: 16),
                  _buildCantidadPrecio(),
                  if (_isButtonsExpresive)
                    TapRegion(
                      groupId: _grupoCantidad,
                      child: QuantityButtonsWidget(
                        isNegative: _isNegative,
                        onIncrement: _incrementarCantidad,
                        onToggleNegative: () =>
                            setState(() => _isNegative = !_isNegative),
                      ),
                    ),
                  const SizedBox(height: 32),
                  _buildAgregarButton(),
                ],
              ),
            ),
          ),
          _buildModal(theme.colorScheme, theme.textTheme),
        ],
      ),
    );
  }

  Widget _buildAgregarCliente() {
    return AppBuildTextField(
      text: "Cliente",
      controller: _clienteController,
      icon: Icons.person_rounded,
      readOnly: true,
      onTap: () => {
        _recibirDatos(
          context,
          VentaSeleccionClientePage(),
          _clienteController,
          "cliente",
        ),
      },
      customValidator: (value) {
        if (value == null || value.isEmpty) {
          return "Selecciona un cliente";
        }
        return null;
      },
    );
  }

  Widget _buildFecha() {
    return AppBuildTextField(
      text: "Fecha",
      controller: _fechaController,
      icon: Icons.calendar_month_rounded,
      readOnly: true,
      isLoading: _isLoading,
      onTap: _seleccionarFecha,
      suffixIcon: const Icon(Icons.edit_calendar_rounded),
    );
  }

  Widget _buildAgregarProducto() {
    return AppBuildTextField(
      text: "Producto",
      controller: _productoController,
      icon: Icons.coffee_rounded,
      readOnly: true,
      onTap: () => {
        _recibirDatos(
          context,
          VentaSeleccionProductoPage(),
          _productoController,
          "producto",
        ),
      },
      customValidator: (value) {
        if (value == null || value.isEmpty) {
          return "Selecciona un producto";
        }
        return null;
      },
    );
  }

  Widget _buildAgregarButton() {
    return Center(
      child: SizedBox(
        width: 320,
        height: 56,
        child: FilledButton(
          onPressed: () {
            _agregarAlCarrito();
          },
          child: Text("Agregar"),
        ),
      ),
    );
  }

  Widget _buildCantidadPrecio() {
    return Row(
      children: <Widget>[
        Expanded(
          child: AppBuildTextField(
            text: "Precio",
            controller: _precioController,
            icon: Icons.attach_money_rounded,
            isLoading: _isLoading,
            customValidator: (value) {
              if (value == null || value == "0") {
                return "El precio no puede ser 0";
              }
              if (double.tryParse(value) == null) {
                return "Ingresa un precio válido";
              }
              return null;
            },
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: TapRegion(
            groupId: _grupoCantidad,
            onTapOutside: (event) {
              _focusNodeTextField.unfocus();
              setState(() {
                _isButtonsExpresive = false;
              });
            },
            child: AppBuildTextField(
              text: "Cantidad",
              controller: _cantidadController,
              icon: Icons.production_quantity_limits_rounded,
              textInputType: TextInputType.number,
              isLoading: _isLoading,
              focusNode: _focusNodeTextField,
              customValidator: (value) {
                if (value == null || value == "0") {
                  return "La cantidad debe ser mayor a 0";
                }
                return null;
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildModal(ColorScheme cs, TextTheme tt) {
    return DraggableScrollableSheet(
      initialChildSize: 0.13,
      minChildSize: 0.13,
      maxChildSize: 1,
      expand: true,
      snap: true,
      builder: (context, scrollController) {
        final double totalDinero = carritoDeVentas.fold<double>(0, (sum, item) {
          return sum + ((item['precio'] ?? 0) * (item['cantidad'] ?? 0));
        });

        final double totalProductos = carritoDeVentas.fold<double>(0, (
          sum,
          item,
        ) {
          return sum + (item['cantidad'] as double? ?? 0);
        });
        return Container(
          decoration: BoxDecoration(
            color: cs.surfaceContainerLow,
            borderRadius: AppRadius.modalTopCircular,
          ),
          child: ListviewCustom(
            controller: scrollController,
            data: carritoDeVentas,
            keyBuilder: (item) => ValueKey(item.hashCode),
            titleBuilder: (item) => Text(
              item['nombre'],
              style: tt.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            subtitleBuilder: (item) => Text("Cant: ${item['cantidad']}"),
            trailingBuilder: (item) => Text(
              monedaDesde(item['precio']),
              style: tt.labelLarge?.copyWith(color: cs.primary),
            ),
            onLongPressCallback: (item) => showCartOptionsSheet(
              context: context,
              item: item,
              onModify: () => showCartItemModifyDialog(
                context: context,
                item: item,
                onUpdated: ({required cantidad, required precio}) =>
                    setState(() {
                      // Se actualizan los dos valores: el precio es el que se
                      // guardará en el detalle de la venta.
                      item['cantidad'] = cantidad;
                      item['precio'] = precio;
                    }),
              ),
              onRemove: () => setState(() => carritoDeVentas.remove(item)),
            ),
            footer: Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: FilledButton.icon(
                  onPressed: () async {
                    if (carritoDeVentas.isEmpty) {
                      showDialog(
                        context: context,
                        builder: (dialogContext) => AlertDialog(
                          title: const Text("Carrito vacío"),
                          content: const Text("No hay productos en el carrito"),
                          actions: [
                            FilledButton(
                              onPressed: () =>
                                  Navigator.of(dialogContext).pop(),
                              child: const Text("Aceptar"),
                            ),
                          ],
                        ),
                      );
                      return;
                    }

                    final cuentas = await ref
                        .read(cuentaDigitalRepositoryProvider)
                        .obtenerActivas();
                    if (!context.mounted) return;
                    final abono = await showAbonoModal(
                      context: context,
                      titulo: "Realizar Venta",
                      cuerpo: "¿Confirmar venta por ${moneda(totalDinero)}?",
                      saldo: totalDinero,
                      permitirCero: true,
                      textoBoton: "Confirmar",
                      cuentasDigitales: [
                        for (final c in cuentas)
                          if (c.id != null) {'id': c.id, 'nombre': c.nombre},
                      ],
                    );
                    if (abono == null || !context.mounted) return;

                    await _resumenVenta(abono);
                    if (context.mounted) {
                      // Se limpia el filtro en el evento (no en dispose)
                      // antes de salir de la pantalla.
                      _filtroBusqueda.limpiar();
                      Navigator.pop(context);
                    }
                  },
                  icon: const Icon(Icons.shopping_cart_checkout_rounded),
                  label: const Text("Proceder con la venta"),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(56),
                  ),
                ),
              ),
            ),
            header: Column(
              children: <Widget>[
                CartModalHandle(cs: cs),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 8,
                  ),
                ),
                CartModalResume(
                  cs: cs,
                  tt: tt,
                  totalProductos: totalProductos,
                  totalDinero: totalDinero,
                ),
                SizedBox(height: 12),
                const Divider(height: 1, indent: 12, endIndent: 12),
                SizedBox(height: 12),
              ],
            ),
            secondaryBackgroundIcon: Icons.remove_rounded,
            onDeleteDismissed: (value) async {
              setState(() {
                if ((value['cantidad'] as int) - 1 < 1) {
                  carritoDeVentas.remove(value);
                } else {
                  value['cantidad'] = (value['cantidad'] as int) - 1;
                }
              });
              return false;
            },
            primaryBackgroundIcon: Icons.add_rounded,
            onEditDismissed: (value) async {
              setState(() {
                value['cantidad'] = (value['cantidad'] as int) + 1;
              });
              return false;
            },
          ),
        );
      },
    );
  }
}
