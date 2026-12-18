import 'package:cafe_valdivia/Components/app_build_text_field.dart';
import 'package:cafe_valdivia/Components/crud.dart';
import 'package:cafe_valdivia/Components/error_view.dart';
import 'package:cafe_valdivia/Components/loading_view.dart';
import 'package:cafe_valdivia/Components/save_button.dart';
import 'package:cafe_valdivia/Components/unidad_medida_dropdown.dart';
import 'package:cafe_valdivia/Debug/debug_state.dart';
import 'package:cafe_valdivia/Debug/debug_utils.dart';
import 'package:cafe_valdivia/core/models/articulo.dart';
import 'package:cafe_valdivia/core/models/unidad_medida.dart';
import 'package:cafe_valdivia/core/utils/precio_distribuidor.dart';
import 'package:cafe_valdivia/providers/Articulo/articulo_provider.dart';
import 'package:cafe_valdivia/providers/unidad_medida/unidad_medida_notifier.dart';
import 'package:cafe_valdivia/providers/unidad_medida/unidad_medida_providers.dart';
import 'package:cafe_valdivia/core/layout/app_layout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProductoEditarPage extends ConsumerStatefulWidget {
  final Articulo producto;
  const ProductoEditarPage({super.key, required this.producto});

  @override
  ProductoEditarPageState createState() => ProductoEditarPageState();
}

class ProductoEditarPageState extends ConsumerState<ProductoEditarPage> {
  late final TextEditingController _nombreController;
  late final TextEditingController _precioController;
  late final TextEditingController _precioDistribuidorController;
  late final TextEditingController _stockController;
  late final TextEditingController _descriptionController;
  UnidadMedida? _selectedUnidadMedidad;
  late double _ultimaSugerenciaDistribuidor;

  bool _isLoading = false;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _nombreController = TextEditingController(text: widget.producto.nombre);
    _precioController = TextEditingController(
      text: widget.producto.precioVenta.toString(),
    );
    _precioDistribuidorController = TextEditingController(
      text: precioDistribuidor(widget.producto).toStringAsFixed(2),
    );
    _ultimaSugerenciaDistribuidor = sugerirPrecioDistribuidor(
      widget.producto.precioVenta,
    );
    _precioController.addListener(_actualizarPrecioDistribuidorSugerido);
    _stockController = TextEditingController(
      text: widget.producto.stock.toString(),
    );
    _descriptionController = TextEditingController(
      text: widget.producto.descripcion,
    );
  }

  @override
  void dispose() {
    _precioController.removeListener(_actualizarPrecioDistribuidorSugerido);
    _nombreController.dispose();
    _precioController.dispose();
    _precioDistribuidorController.dispose();
    _stockController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  /// Solo recalcula el precio distribuidor cuando conserva el valor sugerido.
  void _actualizarPrecioDistribuidorSugerido() {
    final sugerido = sugerirPrecioDistribuidor(
      double.tryParse(_precioController.text) ?? 0,
    );
    final actual = double.tryParse(_precioDistribuidorController.text);
    if (actual == null || actual == _ultimaSugerenciaDistribuidor) {
      _precioDistribuidorController.text = sugerido.toStringAsFixed(2);
    }
    _ultimaSugerenciaDistribuidor = sugerido;
  }

  void _update() async {
    final productoUpdate = widget.producto.copyWith(
      nombre: _nombreController.text,
      descripcion: _descriptionController.text,
      precioVenta: double.parse(_precioController.text),
      precioDistribuidor:
          double.tryParse(_precioDistribuidorController.text) ??
          sugerirPrecioDistribuidor(
            double.tryParse(_precioController.text) ?? 0,
          ),
      stock: double.tryParse(_stockController.text) ?? widget.producto.stock,
    );
    mostrarDialogoConfirmacion(
      context: context,
      titulo: "Seguro que desea actualizar el Producto",
      contenido: "Se actualizaran los cambios el Producto",
      textoBotonConfirmacion: "Actualizar",
      onConfirm: () => update<Articulo>(
        context: context,
        ref: ref,
        provider: articuloProviderProvider,
        element: productoUpdate,
        mensajeExito: "El Producto se a actualizado correctamente",
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final bool debugStock = ref.watch(debugStateProvider).enabled;
    final unidadMedidaAsync = debugOverride(
      ref,
      'editar_producto',
      ref.watch(unidadMedidaDetailProvider(widget.producto.idUnidad)),
    );

    return unidadMedidaAsync.when(
      loading: () => SkeletonDropMenu(),
      error: (e, _) => Scaffold(
        body: ErrorView(
          message: 'Error cargando unidad de medida',
          description: e.toString(),
        ),
      ),
      data: (unidadInicial) {
        return Scaffold(
          appBar: AppBar(
            title: Text(
              "Editar Producto",
              style: textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: colorScheme.onPrimaryContainer,
              ),
            ),
            leading: IconButton(
              tooltip: "Cerrar",
              onPressed: () => Navigator.of(context).pop(),
              icon: Icon(Icons.close_rounded),
            ),
            actions: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: SaveButton(
                  semanticsLabel: "Editar Producto",
                  isLoading: _isLoading,
                  onPressed: () async {
                    if (_formKey.currentState?.validate() ?? false) {
                      setState(() => _isLoading = true);
                      try {
                        if (mounted) {
                          _update();
                        }
                      } finally {
                        if (mounted) setState(() => _isLoading = false);
                      }
                    }
                  },
                ),
              ),
            ],
          ),
          body: Form(
            key: _formKey,
            child: SingleChildScrollView(
              padding: AppLayout.formPadding(context),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppBuildTextField(
                    text: "Nombre",
                    controller: _nombreController,
                    icon: Icons.category_rounded,
                    isLoading: _isLoading,
                    customValidator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Por favor, ingrese el Nombre";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  Consumer(
                    builder: (context, ref, _) {
                      final asyncUM = debugOverride(
                        ref,
                        'editar_producto',
                        ref.watch(unidadMedidaProvider),
                      );
                      return UnidadMedidaDropdown(
                        asyncData: asyncUM,
                        selectedValue: _selectedUnidadMedidad,
                        initialValue: unidadInicial,
                        onChanged: (v) =>
                            setState(() => _selectedUnidadMedidad = v),
                        onRetry: () => ref.invalidate(unidadMedidaProvider),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  AppBuildTextField(
                    text: "Precio de venta",
                    controller: _precioController,
                    icon: Icons.attach_money_rounded,
                    textInputType: TextInputType.number,
                    isLoading: _isLoading,
                    customValidator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Por favor, ingrese el Precio';
                      }
                      if (double.tryParse(value) == null) {
                        return 'Ingresar un valor monetario correcto';
                      }
                      if ((double.tryParse(value) ?? 0.0) <= 0.0) {
                        return "El valor del producto no puede ser 0 o menor";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  AppBuildTextField(
                    text: "Precio distribuidor (por defecto: precio - \$20)",
                    controller: _precioDistribuidorController,
                    icon: Icons.local_shipping_rounded,
                    textInputType: TextInputType.number,
                    isLoading: _isLoading,
                    customValidator: (value) {
                      if (value == null || value.isEmpty) return null;
                      final parsed = double.tryParse(value);
                      if (parsed == null || parsed < 0) {
                        return 'Ingrese un valor monetario correcto';
                      }
                      return null;
                    },
                  ),
                  if (debugStock) ...[
                    const SizedBox(height: 16),
                    AppBuildTextField(
                      text: "Stock",
                      controller: _stockController,
                      icon: Icons.inventory_rounded,
                      textInputType: TextInputType.number,
                      isLoading: _isLoading,
                      customValidator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Por favor, ingrese el Stock';
                        }
                        if (double.tryParse(value) == null) {
                          return 'Ingresar un valor numerico correcto';
                        }
                        if ((double.tryParse(value) ?? 0.0) < 0.0) {
                          return "El stock no puede ser negativo";
                        }
                        return null;
                      },
                    ),
                  ],
                  const SizedBox(height: 16),
                  AppBuildTextField(
                    text: "Descripcion",
                    controller: _descriptionController,
                    icon: Icons.description_rounded,
                    textInputType: TextInputType.multiline,
                    maxLines: null,
                    isLoading: _isLoading,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
