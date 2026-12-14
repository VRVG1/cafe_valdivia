import 'package:cafe_valdivia/Components/app_build_text_field.dart';
import 'package:cafe_valdivia/Components/save_button.dart';
import 'package:cafe_valdivia/Components/error_view.dart';
import 'package:cafe_valdivia/Components/loading_view.dart';
import 'package:cafe_valdivia/Components/snack_bar_message.dart';
import 'package:cafe_valdivia/Components/table_resume.dart';
import 'package:cafe_valdivia/Debug/debug_utils.dart';
import 'package:cafe_valdivia/Pages/OrdenProduccion/orden_produccion_seleccion_receta_page.dart';
import 'package:cafe_valdivia/core/models/articulo.dart';
import 'package:cafe_valdivia/core/models/orden_produccion.dart';
import 'package:cafe_valdivia/core/models/orden_produccion_consumo.dart';
import 'package:cafe_valdivia/core/models/receta.dart';
import 'package:cafe_valdivia/core/models/receta_detalle.dart';
import 'package:cafe_valdivia/core/models/unidad_medida.dart';
import 'package:cafe_valdivia/core/theme/app_constants.dart';
import 'package:cafe_valdivia/core/theme/stock_nivel.dart';
import 'package:cafe_valdivia/core/utils/db_error_handler.dart';
import 'package:cafe_valdivia/core/utils/format_currency.dart';
import 'package:cafe_valdivia/providers/Articulo/articulo_provider.dart';
import 'package:cafe_valdivia/providers/OrdenProduccion/orden_produccion_notifier.dart';
import 'package:cafe_valdivia/providers/providers.dart';
import 'package:cafe_valdivia/providers/unidad_medida/unidad_medida_notifier.dart';
import 'package:cafe_valdivia/providers/unidad_medida/unidad_medida_providers.dart';
import 'package:cafe_valdivia/core/layout/app_layout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Pantalla para crear una nueva orden de producción.
///
/// Permite seleccionar una receta, indicar cuántos lotes se van a producir y
/// ver en tiempo real el costo estimado, la producción esperada, los
/// componentes necesarios y las alertas de stock insuficiente.
class AgregarOrdenProduccionPage extends ConsumerStatefulWidget {
  const AgregarOrdenProduccionPage({super.key});

  @override
  AgregarOrdenProduccionPageState createState() =>
      AgregarOrdenProduccionPageState();
}

/// Estado del formulario de creación de una orden de producción.
///
/// Aquí se guardan los datos seleccionados por el usuario, el estado de carga
/// y los controladores de los campos de texto.
class AgregarOrdenProduccionPageState
    extends ConsumerState<AgregarOrdenProduccionPage> {
  /// Controla el campo donde se escriben los lotes a producir.
  final TextEditingController _cantidadController = TextEditingController(
    text: '1',
  );

  /// Controla el campo de notas opcionales de la orden.
  final TextEditingController _notasController = TextEditingController();

  /// Muestra el nombre de la receta seleccionada.
  final TextEditingController _recetaController = TextEditingController();

  /// Permite validar todos los campos del formulario antes de guardar.
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  /// Receta elegida por el usuario.
  Receta? _recetaSeleccionada;

  /// Unidad de medida del producto final de la receta.
  UnidadMedida? _umd;

  /// Componentes (insumos y cantidades base) de la receta seleccionada.
  List<RecetaDetalle>? _recetaDetalles;

  /// Indica si se está guardando la orden.
  bool _isLoading = false;

  /// Indica si se están cargando los componentes de la receta.
  bool _cargandoDetalles = false;

  /// Libera los controladores de texto cuando la pantalla se destruye.
  @override
  void dispose() {
    _cantidadController.dispose();
    _notasController.dispose();
    _recetaController.dispose();
    super.dispose();
  }

  /// Obtiene la unidad de medida del producto final de la receta.
  ///
  /// Primero busca el artículo producto de la receta y luego consulta su
  /// unidad de medida. Esa unidad se usa para mostrar la producción esperada.
  void _obtenerUDM() async {
    if (_recetaSeleccionada == null) {
      return;
    }
    int id = _recetaSeleccionada?.idArticuloProducto ?? 0;

    // Se consulta el artículo final para conocer su unidad de medida.
    final result = await ref.read(articuloDetailProvider(id).future);

    // Se consulta la unidad de medida asociada a ese artículo.
    final udmResult = await ref.read(
      unidadMedidaDetailProvider(result.idUnidad).future,
    );

    setState(() {
      _umd = udmResult;
    });
  }

  /// Abre la pantalla de selección de receta y carga sus componentes.
  ///
  /// Cuando el usuario elige una receta, se guarda en el estado, se muestran
  /// los datos en el formulario y se consultan sus detalles para poder
  /// calcular costos, cantidades y stock.
  Future<void> _seleccionarReceta() async {
    final receta = await Navigator.push<Receta>(
      context,
      MaterialPageRoute(
        builder: (context) => const OrdenProduccionSeleccionRecetaPage(),
      ),
    );

    // Si el usuario cierra la pantalla sin seleccionar, no se hace nada.
    if (receta == null) return;

    setState(() {
      _recetaSeleccionada = receta;
      _recetaController.text = receta.nombre;
      _recetaDetalles = null;
      _cargandoDetalles = true;
    });

    try {
      // Se obtienen los componentes de la receta seleccionada.
      final repo = ref.read(recetaRepositoryProvider);
      final detalles = await repo.getRecetaDetalles(receta.id!);
      if (mounted) {
        setState(() {
          _recetaDetalles = detalles;
          _cargandoDetalles = false;
        });
        _obtenerUDM();
      }
    } catch (_) {
      // Si falla la carga, se oculta el indicador de progreso.
      if (mounted) {
        setState(() => _cargandoDetalles = false);
      }
    }
  }

  /// Construye y guarda la orden de producción con sus consumos.
  ///
  /// Calcula las cantidades usadas de cada componente según los lotes
  /// indicados, el costo total con el costo unitario actual de cada insumo y
  /// la cantidad total producida según el rendimiento base de la receta.
  Future<void> _guardar() async {
    if (_recetaSeleccionada == null || _recetaDetalles == null) return;
    if (_recetaSeleccionada!.id == null) return;

    // Se leen y validan los lotes escritos por el usuario.
    final lotes = double.tryParse(_cantidadController.text) ?? 0;
    if (lotes <= 0) return;

    // Se cargan los insumos para obtener su costo unitario actual.
    final insumos = await ref.read(articuloProviderProvider.future);

    // Cada lote multiplica las cantidades base de la receta.
    final factor = lotes;

    // Producción total = lotes por el rendimiento base de la receta.
    final cantidadTotalProducida = lotes * _recetaSeleccionada!.cantidad_base;

    double costoTotal = 0;
    final List<OrdenProduccionConsumo> consumos = [];

    // Se recorre cada componente de la receta para calcular su consumo.
    for (final detalle in _recetaDetalles!) {
      // Cantidad real que se usará del componente según los lotes.
      final cantidadUsada = detalle.cantidad * factor;
      final insumo = insumos
          .where((a) => a.id == detalle.idArticulo)
          .firstOrNull;

      // Se guarda el costo del insumo al momento de crear la orden.
      final costoArticulo = insumo?.costoUnitario ?? 0;
      costoTotal += cantidadUsada * costoArticulo;

      consumos.add(
        OrdenProduccionConsumo(
          idOrdenProduccion: 0,
          idArticulo: detalle.idArticulo,
          cantidadUsada: cantidadUsada,
          costoArticuloMomento: costoArticulo,
        ),
      );
    }

    // Se arma la orden con los totales calculados.
    final orden = OrdenProduccion(
      idReceta: _recetaSeleccionada!.id!,
      cantidadProducida:
          cantidadTotalProducida, // Se registra el total producido en Kg
      fecha: DateTime.now(),
      costoTotalProduccion: costoTotal,
      notas: _notasController.text.isNotEmpty ? _notasController.text : null,
    );

    // Se guardan la orden y sus consumos mediante el provider.
    try {
      await ref.read(ordenProduccionProvider.notifier).create(orden, consumos);

      if (!mounted) return;

      showCustomSnackBar(
        context: context,
        mensaje: "Orden de producción creada con exito",
      );
      Navigator.of(context).pop(true);
    } catch (e) {
      // Se muestra el error traducido si falla el guardado.
      if (!mounted) return;
      showCustomSnackBar(
        context: context,
        mensaje: traducirErrorBD(e),
        isError: true,
      );
    }
  }

  /// Construye la pantalla completa del formulario.
  ///
  /// La estructura es: barra superior con botón guardar, campo de receta,
  /// tarjeta informativa, campo de lotes, resumen/costos y campo de notas.
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Scaffold(
      // Barra superior con el título, botón cerrar y botón guardar.
      appBar: AppBar(
        title: Text(
          "Nueva Orden de Producción",
          style: tt.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: cs.onPrimaryContainer,
          ),
        ),
        leading: IconButton(
          tooltip: "Cerrar",
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.close_rounded),
        ),
        actions: [
          Padding(
            padding: AppPadding.hMd,
            child: SaveButton(
              isLoading: _isLoading,
              semanticsLabel: "Guardar Orden de Producción",
              onPressed: () async {
                // Primero se valida el formulario y que exista una receta.
                if (_formKey.currentState?.validate() ?? false) {
                  if (_recetaSeleccionada == null) {
                    showCustomSnackBar(
                      context: context,
                      mensaje: "Seleccione una receta",
                      isError: true,
                    );
                    return;
                  }

                  // Se activa el estado de carga mientras se guarda.
                  setState(() => _isLoading = true);
                  try {
                    await _guardar();
                  } finally {
                    // Al terminar, se desactiva el estado de carga.
                    if (context.mounted) {
                      setState(() => _isLoading = false);
                    }
                  }
                }
              },
            ),
          ),
        ],
      ),
      // Formulario desplazable con todos los campos.
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: AppLayout.formPadding(context),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Campo de solo lectura que abre la selección de receta.
              AppBuildTextField(
                text: "Receta",
                controller: _recetaController,
                icon: Icons.menu_book_rounded,
                readOnly: true,
                onTap: _seleccionarReceta,
                suffixIcon: const Icon(Icons.chevron_right_rounded),
                customValidator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Seleccione una receta";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Tarjeta con la información de la receta seleccionada.
              if (_recetaSeleccionada != null) ...[
                _buildRecetaInfoCard(cs, tt),
                const SizedBox(height: 16),
              ],

              // Indicador mientras se cargan los componentes de la receta.
              if (_cargandoDetalles) const LinearProgressIndicator(),

              // Campo numérico para indicar cuántos lotes se producirán.
              //
              // El onChanged llama a setState para que el resumen de costos,
              // la producción esperada y la tabla de componentes se
              // actualicen dinámicamente.
              AppBuildTextField(
                text: "Lotes a producir",
                onChanged: (value) => setState(() {}),
                controller: _cantidadController,
                icon: Icons.repeat_rounded,
                textInputType: TextInputType.number,
                isLoading: _isLoading,
                suffixText: "Lotes",
                customValidator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Ingrese el número de lotes';
                  }
                  if ((double.tryParse(value) ?? 0) <= 0) {
                    return 'Debe ser mayor a 0';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Resumen de costos, producción y componentes de la receta.
              if (_recetaDetalles != null && !_cargandoDetalles)
                _buildCostoEstimado(cs, tt),
              const SizedBox(height: 16),

              // Campo de notas opcionales para la orden.
              AppBuildTextField(
                text: "Notas (opcional)",
                controller: _notasController,
                icon: Icons.notes_rounded,
                textInputType: TextInputType.multiline,
                maxLines: null,
                isLoading: _isLoading,
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Muestra una tarjeta con el nombre, rendimiento base y cantidad de
  /// componentes de la receta seleccionada.
  Widget _buildRecetaInfoCard(ColorScheme cs, TextTheme tt) {
    final udm = _umd?.nombre ?? "unidades";
    return Container(
      padding: AppPadding.allMd,
      decoration: BoxDecoration(
        color: cs.primaryContainer.withValues(alpha: 0.3),
        borderRadius: AppRadius.mdCircular,
      ),
      child: Row(
        children: [
          Icon(Icons.info_outline_rounded, color: cs.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _recetaSeleccionada!.nombre,
                  style: tt.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 2),
                Text(
                  'Rendimiento base: ${_recetaSeleccionada!.cantidad_base} $udm',
                  style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                ),
                if (_recetaDetalles != null)
                  Text(
                    '${_recetaDetalles!.length} componentes',
                    style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Construye el resumen dinámico de la orden.
  ///
  /// Este widget se reconstruye cada vez que cambian los lotes o los datos
  /// de insumos/unidades. Muestra:
  /// - El costo total estimado.
  /// - La producción esperada.
  /// - Una alerta si a algún componente le falta stock.
  /// - La tabla de componentes con cantidad requerida, stock y costo.
  Widget _buildCostoEstimado(ColorScheme cs, TextTheme tt) {
    return Consumer(
      builder: (context, ref, child) {
        // Se observan los insumos (para costo y stock) y las unidades de
        // medida (para mostrar las cantidades con su unidad).
        final asyncInsumos = debugOverride(
          ref,
          'agregar_op_insumos',
          ref.watch(articuloProviderProvider),
        );
        final asyncUnidades = ref.watch(unidadMedidaProvider);

        // Mientras los insumos cargan se muestra un skeleton; si fallan,
        // se muestra un botón para reintentar.
        return asyncInsumos.when(
          data: (insumos) {
            // Se leen los lotes actuales del campo de texto.
            final lotes = double.tryParse(_cantidadController.text) ?? 0;

            // Si las unidades aún no cargan, se usa una lista vacía y luego
            // se muestra "unidades" como texto por defecto.
            final unidades =
                asyncUnidades.asData?.value ?? const <UnidadMedida>[];

            // Se calcula cada componente con su cantidad requerida, stock,
            // costo y nivel de alerta.
            final componentes = _calcularComponentes(insumos, unidades, lotes);

            // El costo total es la suma del costo de todos los componentes.
            final totalCosto = componentes.fold<double>(
              0,
              (total, componente) => total + componente.costoTotal,
            );

            // Se filtran los componentes que no tienen stock suficiente.
            final conFaltante = componentes
                .where((componente) => componente.tieneFaltante)
                .toList();

            // Producción esperada = lotes por rendimiento base de la receta.
            final rendimientoEstimado =
                lotes * (_recetaSeleccionada?.cantidad_base ?? 0);
            final udm = _umd?.nombre ?? "unidades";

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Tarjeta superior con el resumen de costo y producción.
                Container(
                  padding: AppPadding.allMd,
                  decoration: BoxDecoration(
                    color: cs.tertiaryContainer.withValues(alpha: 0.3),
                    borderRadius: AppRadius.mdCircular,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.calculate_rounded, color: cs.tertiary),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Row(
                          children: [
                            // Costo total estimado de todos los componentes.
                            Expanded(
                              child: _buildResumenValor(
                                cs,
                                tt,
                                label: "Costo total estimado",
                                valor: moneda(totalCosto),
                              ),
                            ),
                            const SizedBox(width: 12),
                            // Producción total que se obtendrá con los lotes.
                            Expanded(
                              child: _buildResumenValor(
                                cs,
                                tt,
                                label: "Producción esperada",
                                valor:
                                    "${rendimientoEstimado.toStringAsFixed(2)} $udm",
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Alerta visual solo si hay componentes sin stock suficiente.
                if (conFaltante.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  _buildAlertaStock(cs, tt, conFaltante),
                ],
                const SizedBox(height: 16),

                // Encabezado de la tabla de componentes.
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        "Componentes a usar",
                        style: tt.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Text(
                      "${componentes.length} componentes",
                      style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                // Si la receta no tiene componentes, se muestra un mensaje.
                // Si tiene, se usa la tabla reutilizable de la aplicación.
                if (componentes.isEmpty)
                  Text(
                    "La receta no tiene componentes registrados.",
                    style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                  )
                else
                  tableResume(
                    cs,
                    tt,
                    [
                      // Cada fila de la tabla representa un componente.
                      for (final componente in componentes)
                        {
                          'producto': componente.nombre,
                          // Si falta stock, la nota muestra cuánto falta.
                          'nota': componente.tieneFaltante
                              ? "Faltan ${_formatearCantidad(componente.faltante)} ${componente.unidad}"
                              : componente.unidad,
                          // El nivel pinta la fila y agrega el ícono de alerta.
                          'nivel': componente.nivel,
                          'cantidad': _formatearCantidad(
                            componente.cantidadRequerida,
                          ),
                          'precio': _formatearCantidad(componente.stock),
                          'total': moneda(componente.costoTotal),
                        },
                    ],
                    ["Componente", "Requerido", "Stock", "Total"],
                  ),
              ],
            );
          },
          // En caso de error al cargar insumos, se permite reintentar.
          error: (e, _) => ErrorRetryField(
            label: "Insumos",
            leadingIcon: Icons.inventory_2_rounded,
            showCarita: true,
            onRetry: () => ref.invalidate(articuloProviderProvider),
          ),
          // Mientras cargan los insumos se muestran filas de carga.
          loading: () => SkeletonListTiles(n: 10),
        );
      },
    );
  }

  /// Calcula los datos de cada componente de la receta para los lotes dados.
  ///
  /// Para cada detalle de la receta:
  /// - Busca el insumo y su unidad de medida.
  /// - Multiplica la cantidad base por los lotes.
  /// - Calcula el costo total según el costo unitario del insumo.
  /// - Determina el nivel de stock (normal, crítico o sin stock).
  List<_ComponenteProduccion> _calcularComponentes(
    List<Articulo> insumos,
    List<UnidadMedida> unidades,
    double lotes,
  ) {
    return _recetaDetalles!.map((detalle) {
      // Se buscan los datos del insumo y de la unidad del componente.
      final insumo = insumos
          .where((a) => a.id == detalle.idArticulo)
          .firstOrNull;
      final unidad = unidades
          .where((u) => u.id == detalle.idUnidad)
          .firstOrNull;

      // Cantidad total necesaria para los lotes indicados.
      final cantidadRequerida = detalle.cantidad * lotes;
      final stock = insumo?.stock ?? 0;
      final costoUnitario = insumo?.costoUnitario ?? 0;

      return _ComponenteProduccion(
        nombre: insumo?.nombre ?? "Artículo #${detalle.idArticulo}",
        unidad: unidad?.nombre ?? "unidades",
        cantidadRequerida: cantidadRequerida,
        stock: stock,
        costoTotal: cantidadRequerida * costoUnitario,
        nivel: _nivelComponente(cantidadRequerida, stock),
      );
    }).toList();
  }

  /// Construye una columna con una etiqueta y su valor.
  ///
  /// Se usa en la tarjeta de resumen para mostrar el costo y la producción.
  /// El [FittedBox] evita desbordes si el valor es muy largo.
  Widget _buildResumenValor(
    ColorScheme cs,
    TextTheme tt, {
    required String label,
    required String valor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            valor,
            style: tt.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }

  /// Construye el aviso rojo de stock insuficiente.
  ///
  /// Muestra cuántos componentes tienen problemas y nombra hasta tres de
  /// ellos. Si hay más, indica cuántos adicionales son.
  Widget _buildAlertaStock(
    ColorScheme cs,
    TextTheme tt,
    List<_ComponenteProduccion> conFaltante,
  ) {
    // Se listan como máximo tres nombres para no hacer la alerta demasiado
    // larga; el resto se resume con "y N más".
    final nombres = conFaltante.take(3).map((c) => c.nombre).join(', ');
    final restantes = conFaltante.length - 3;
    final detalle = restantes > 0 ? "$nombres y $restantes más" : nombres;

    return Container(
      padding: AppPadding.allMd,
      decoration: BoxDecoration(
        color: cs.errorContainer,
        borderRadius: AppRadius.mdCircular,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.warning_amber_rounded, color: cs.onErrorContainer),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  conFaltante.length == 1
                      ? "Stock insuficiente en 1 componente"
                      : "Stock insuficiente en ${conFaltante.length} componentes",
                  style: tt.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: cs.onErrorContainer,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Falta stock de $detalle. Revisa las filas marcadas en rojo.",
                  style: tt.bodySmall?.copyWith(color: cs.onErrorContainer),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Determina el nivel de alerta de un componente según su stock.
  ///
  /// - Normal: hay stock suficiente o no se requiere cantidad.
  /// - Sin stock: no hay existencias.
  /// - Crítico: hay algo de stock, pero no alcanza para lo requerido.
  NivelStock _nivelComponente(double requerido, double stock) {
    if (requerido <= 0 || stock >= requerido) return NivelStock.normal;
    if (stock <= 0) return NivelStock.sinStock;
    return NivelStock.critico;
  }

  /// Formatea una cantidad para mostrarla en pantalla.
  ///
  /// Si el número es entero no muestra decimales; si tiene decimales,
  /// muestra dos cifras.
  String _formatearCantidad(double valor) {
    if (valor == valor.roundToDouble()) return valor.toInt().toString();
    return valor.toStringAsFixed(2);
  }
}

/// Datos calculados de un componente para los lotes indicados.
///
/// Esta clase solo se usa dentro de la pantalla para transportar la
/// información de cada fila hacia la tabla y la alerta de stock.
class _ComponenteProduccion {
  const _ComponenteProduccion({
    required this.nombre,
    required this.unidad,
    required this.cantidadRequerida,
    required this.stock,
    required this.costoTotal,
    required this.nivel,
  });

  /// Nombre del insumo.
  final String nombre;

  /// Nombre de la unidad de medida del componente.
  final String unidad;

  /// Cantidad total necesaria según los lotes a producir.
  final double cantidadRequerida;

  /// Stock actual disponible del insumo.
  final double stock;

  /// Costo total del componente (cantidad requerida por costo unitario).
  final double costoTotal;

  /// Nivel de alerta que define el color de la fila.
  final NivelStock nivel;

  /// Indica si el stock es menor que la cantidad requerida.
  bool get tieneFaltante => cantidadRequerida > stock;

  /// Cantidad que falta para cubrir lo requerido (0 si hay suficiente).
  double get faltante => tieneFaltante ? cantidadRequerida - stock : 0;
}
