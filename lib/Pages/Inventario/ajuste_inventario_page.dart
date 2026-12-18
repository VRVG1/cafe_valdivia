import 'package:cafe_valdivia/Components/app_build_text_field.dart';
import 'package:cafe_valdivia/Components/error_view.dart';
import 'package:cafe_valdivia/Components/loading_view.dart';
import 'package:cafe_valdivia/Components/save_button.dart';
import 'package:cafe_valdivia/core/layout/app_layout.dart';
import 'package:cafe_valdivia/core/models/ajuste_inventario.dart';
import 'package:cafe_valdivia/core/models/articulo.dart';
import 'package:cafe_valdivia/providers/AjusteInventario/ajuste_inventario_provider.dart';
import 'package:cafe_valdivia/providers/Articulo/articulo_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

/// Registro de ajuste manual e historial de un artículo.
///
///Los ajustes se usan para mermas, consumo interno o para corregir el stock
/// después de un conteo físico.
class AjusteInventarioPage extends ConsumerStatefulWidget {
  final Articulo articulo;

  const AjusteInventarioPage({super.key, required this.articulo});

  @override
  ConsumerState<AjusteInventarioPage> createState() =>
      _AjusteInventarioPageState();
}

class _AjusteInventarioPageState extends ConsumerState<AjusteInventarioPage> {
  final _formKey = GlobalKey<FormState>();
  final _cantidadController = TextEditingController();
  final _notaController = TextEditingController();
  AjusteInventarioTipo _tipo = AjusteInventarioTipo.merma;
  bool _isLoading = false;

  @override
  void dispose() {
    _cantidadController.dispose();
    _notaController.dispose();
    super.dispose();
  }

  String get _cantidadLabel {
    switch (_tipo) {
      case AjusteInventarioTipo.merma:
      case AjusteInventarioTipo.consumoInterno:
        return 'Cantidad a descontar';
      case AjusteInventarioTipo.conteoFisico:
        return 'Nuevo stock contado';
    }
  }

  Future<void> _guardar() async {
    final cantidad = double.tryParse(_cantidadController.text);
    if (cantidad == null) return;

    final repo = ref.read(ajusteInventarioRepositoryProvider);
    final id = widget.articulo.id!;
    await repo.registrar(
      idArticulo: id,
      tipo: _tipo,
      cantidad: cantidad,
      nota: _notaController.text,
    );

    ref.invalidate(ajustesPorArticuloProvider(id));
    ref.invalidate(articuloProviderProvider);
    ref.invalidate(articuloDetailProvider(id));
    ref.invalidate(articulosStockBajoProvider);

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Ajuste de inventario guardado.')),
    );
    _cantidadController.clear();
    _notaController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ajustesAsync = ref.watch(
      ajustesPorArticuloProvider(widget.articulo.id!),
    );
    final articuloAsync = ref.watch(articuloDetailProvider(widget.articulo.id!));
    final stockActual = articuloAsync.asData?.value.stock ?? widget.articulo.stock;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Ajustar stock: ${widget.articulo.nombre}',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          tooltip: 'Cerrar',
          icon: const Icon(Icons.close_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SaveButton(
              isLoading: _isLoading,
              semanticsLabel: 'Guardar ajuste de inventario',
              onPressed: () async {
                if (!(_formKey.currentState?.validate() ?? false)) return;
                setState(() => _isLoading = true);
                try {
                  await _guardar();
                } catch (e) {
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('No se pudo guardar: $e')),
                  );
                } finally {
                  if (mounted) setState(() => _isLoading = false);
                }
              },
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: AppLayout.formPadding(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: ListTile(
                leading: const Icon(Icons.inventory_rounded),
                title: const Text('Stock actual'),
                trailing: Text(
                  stockActual.toString(),
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DropdownButtonFormField<AjusteInventarioTipo>(
                    initialValue: _tipo,
                    decoration: const InputDecoration(
                      labelText: 'Tipo de ajuste',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.swap_horiz_rounded),
                    ),
                    items: AjusteInventarioTipo.values
                        .map(
                          (tipo) => DropdownMenuItem(
                            value: tipo,
                            child: Text(tipo.displayName),
                          ),
                        )
                        .toList(),
                    onChanged: _isLoading
                        ? null
                        : (tipo) => setState(() {
                            _tipo = tipo ?? AjusteInventarioTipo.merma;
                          }),
                  ),
                  const SizedBox(height: 16),
                  AppBuildTextField(
                    text: _cantidadLabel,
                    controller: _cantidadController,
                    icon: Icons.numbers_rounded,
                    textInputType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    isLoading: _isLoading,
                    customValidator: (value) {
                      final numero = double.tryParse(value ?? '');
                      if (numero == null || numero.isNaN) {
                        return 'Ingrese un número válido';
                      }
                      if (_tipo == AjusteInventarioTipo.conteoFisico) {
                        if (numero < 0) return 'El stock no puede ser negativo';
                      } else if (numero <= 0) {
                        return 'La cantidad debe ser mayor a 0';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  AppBuildTextField(
                    text: 'Motivo / nota (opcional)',
                    controller: _notaController,
                    icon: Icons.note_alt_rounded,
                    maxLines: 3,
                    isLoading: _isLoading,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Historial de ajustes',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            ajustesAsync.when(
              data: (ajustes) {
                if (ajustes.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Text('Aún no hay ajustes para este artículo.'),
                  );
                }
                return Column(
                  children: ajustes.map(_buildAjusteTile).toList(),
                );
              },
              loading: () => const SkeletonListTiles(n: 3),
              error: (error, stack) => ErrorView(
                message: 'No se pudo cargar el historial de ajustes',
                onRetry: () =>
                    ref.invalidate(ajustesPorArticuloProvider(widget.articulo.id!)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAjusteTile(AjusteInventario ajuste) {
    final theme = Theme.of(context);
    final signo = ajuste.cantidad < 0 ? '-' : '+';
    final fecha = DateFormat('dd/MM/yyyy HH:mm').format(ajuste.fecha.toLocal());
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: ajuste.cantidad < 0
              ? theme.colorScheme.errorContainer
              : theme.colorScheme.primaryContainer,
          child: Icon(
            ajuste.cantidad < 0
                ? Icons.arrow_downward_rounded
                : Icons.arrow_upward_rounded,
            color: ajuste.cantidad < 0
                ? theme.colorScheme.onErrorContainer
                : theme.colorScheme.onPrimaryContainer,
          ),
        ),
        title: Text(
          '${ajuste.tipo.displayName} · $signo${ajuste.cantidad.abs()}',
        ),
        subtitle: Text(
          '${ajuste.stockAnterior} → ${ajuste.stockNuevo} · $fecha'
          '${ajuste.nota == null ? '' : '\n${ajuste.nota}'}',
        ),
      ),
    );
  }
}
