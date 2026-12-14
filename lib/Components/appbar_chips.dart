import 'package:cafe_valdivia/core/layout/app_layout.dart';
import 'package:cafe_valdivia/core/models/tipo_busqueda.dart';
import 'package:cafe_valdivia/providers/filtro_busqueda_notifier.dart';
import 'package:cafe_valdivia/core/theme/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AppbarChips extends ConsumerStatefulWidget
    implements PreferredSizeWidget {
  const AppbarChips({
    super.key,
    this.extraFilters = const [],
    this.labelText = 'Buscar proveedor...',
    this.backOption = true,
    this.showDrawer = false,
    this.actions = const [],
    this.titulo = "Taman Shud",
  });

  @override
  ConsumerState<AppbarChips> createState() => _AppbarChipsState();

  @override
  Size get preferredSize => const Size.fromHeight(125.0);

  final List<TipoBusqueda> extraFilters;
  final String labelText;
  final bool backOption;
  final bool showDrawer;
  final String titulo;
  final List<Widget> actions;
}

class _AppbarChipsState extends ConsumerState<AppbarChips> {
  DateTimeRange? _selectedDateRange;
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(filtroBusquedaProvider.notifier).limpiar();
      final filtro = ref.read(filtroBusquedaProvider);
      _controller.text = filtro.query;
    });

    ref.listenManual(filtroBusquedaProvider, (prev, next) {
      if (_controller.text != next.query) {
        _controller.text = next.query;
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void datePicker(FiltroBusqueda filtro) async {
    _selectedDateRange = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      initialDateRange: filtro.fechaInicial != null && filtro.fechaFinal != null
          ? DateTimeRange(start: filtro.fechaInicial!, end: filtro.fechaFinal!)
          : DateTimeRange(
              start: DateTime.now(),
              end: DateTime.now().add(const Duration(days: 7)),
            ),
    );
    if (_selectedDateRange != null) {
      ref
          .read(filtroBusquedaProvider.notifier)
          .actualizarRangoFecha(
            _selectedDateRange!.start,
            _selectedDateRange!.end,
          );
    }
  }

  Widget _buildFilterChip(
    WidgetRef ref,
    TipoBusqueda tipo,
    ColorScheme colorScheme,
  ) {
    final filtro = ref.watch(filtroBusquedaProvider);

    // UX especial para el estado de la venta.
    if (tipo == TipoBusqueda.pagado) {
      final filtroVenta = filtro.filtroVenta;
      final isActive =
          filtroVenta != FiltroVenta.todos || filtro.tieneFiltro(tipo);

      return Padding(
        padding: const EdgeInsets.only(right: 8.0),
        child: FilterChip(
          label: Text(filtroVenta.label),
          selected: isActive,
          onSelected: (_) {
            final notifier = ref.read(filtroBusquedaProvider.notifier);
            notifier.togglePagado();
            final updated = ref.read(filtroBusquedaProvider);
            if (updated.filtroVenta == FiltroVenta.todos) {
              if (updated.tieneFiltro(TipoBusqueda.pagado)) {
                notifier.removerFiltro(TipoBusqueda.pagado);
              }
            } else if (!updated.tieneFiltro(TipoBusqueda.pagado)) {
              notifier.agregarFiltro(TipoBusqueda.pagado);
            }
          },
          selectedColor: colorScheme.primaryContainer,
          showCheckmark: false,
          labelStyle: TextStyle(
            fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
            color: isActive
                ? colorScheme.onSurfaceVariant
                : colorScheme.onPrimaryContainer,
          ),
        ),
      );
    }

    final isSelected = filtro.tieneFiltro(tipo);
    String label = "${tipo.name[0].toUpperCase()}${tipo.name.substring(1)}";

    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (_) {
          if (label == "Fecha") {
            if (isSelected) {
              ref.read(filtroBusquedaProvider.notifier).limpiarFecha();
            } else {
              datePicker(filtro);
            }
          }
          ref.read(filtroBusquedaProvider.notifier).toggleFiltro(tipo);
          if (label == "Fecha") {
            ref.read(filtroBusquedaProvider.notifier).actualizarQuery("");
          }
        },
        selectedColor: colorScheme.primaryContainer,
        showCheckmark: false,
        labelStyle: TextStyle(
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          color: isSelected
              ? colorScheme.onSurfaceVariant
              : colorScheme.onPrimaryContainer,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final tt = theme.textTheme;
    final formFactor = AppLayout.of(context);
    final bool compacto = formFactor.isCompact;

    const double iconWidth = kToolbarHeight;
    // En tableta y escritorio la navegación siempre está visible, así que la
    // hamburguesa del drawer no debe aparecer.
    final bool mostrarMenu = widget.showDrawer && compacto;
    final double leadingWidth = (widget.backOption || mostrarMenu)
        ? iconWidth
        : 0;
    final double actionsWidth = widget.actions.length * iconWidth;

    return AppBar(
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: colorScheme.surface,
      actions: widget.actions,
      leading: widget.backOption
          ? IconButton(
              tooltip: "Volver",
              onPressed: () {
                ref.invalidate(filtroBusquedaProvider);
                Navigator.of(context).pop();
              },
              icon: Icon(Icons.arrow_back_rounded),
            )
          : mostrarMenu
          ? IconButton(
              tooltip: "Abrir menú",
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
              icon: const Icon(Icons.menu_rounded),
            )
          : null,

      flexibleSpace: LayoutBuilder(
        builder: (context, constraints) {
          // La barra de búsqueda mantiene un ancho legible en escritorio y
          // ocupa el espacio disponible en teléfonos, descontando los iconos
          // laterales para que quede centrada.
          final double anchoDisponible =
              constraints.maxWidth - leadingWidth - actionsWidth;
          final double anchoBusqueda = compacto
              ? (anchoDisponible - 24).clamp(140.0, anchoDisponible).toDouble()
              : (constraints.maxWidth > 760
                    ? 560.0
                    : constraints.maxWidth * 0.7);

          return Column(
            children: [
              SizedBox(height: 52),
              Row(
                children: [
                  SizedBox(width: leadingWidth),
                  if (!compacto)
                    Padding(
                      padding: const EdgeInsets.only(left: 8, right: 16),
                      child: SizedBox(
                        width: 190,
                        child: Text(
                          widget.titulo,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: tt.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: colorScheme.onSurface,
                          ),
                        ),
                      ),
                    ),
                  Expanded(
                    child: Center(
                      child: SizedBox(
                        width: anchoBusqueda,
                        child: TextField(
                          onChanged: (value) {
                            ref
                                .read(filtroBusquedaProvider.notifier)
                                .actualizarQuery(value);
                          },
                          textAlign: TextAlign.center,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: AppRadius.xlCircular,
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: AppRadius.xlCircular,
                              borderSide: BorderSide(
                                color: colorScheme.primary,
                                width: 2,
                              ),
                            ),
                            filled: true,
                            fillColor: colorScheme.secondaryContainer
                                .withValues(alpha: 0.4),
                            labelText: widget.labelText,
                            labelStyle: tt.bodyLarge?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                              fontWeight: FontWeight.w500,
                            ),
                            floatingLabelBehavior: FloatingLabelBehavior.never,
                          ),
                          style: tt.bodyLarge?.copyWith(
                            color: colorScheme.onSurface,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlignVertical: TextAlignVertical.center,
                          cursorColor: colorScheme.primary,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: actionsWidth),
                ],
              ),
              SizedBox(height: 16),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(width: 16),
                    ...widget.extraFilters.map(
                      (tipo) => _buildFilterChip(ref, tipo, colorScheme),
                    ),
                    const SizedBox(width: 16),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
