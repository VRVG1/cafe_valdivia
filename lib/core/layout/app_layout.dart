import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// Tamaños de pantalla que la aplicación trata de forma distinta.
///
/// - [compact]: teléfonos. La navegación vive en un drawer modal.
/// - [medium]: tabletas. La navegación vive en una barra lateral de iconos.
/// - [expanded]: computadoras. La navegación vive en un panel lateral fijo.
enum AppFormFactor {
  compact,
  medium,
  expanded;

  bool get isCompact => this == AppFormFactor.compact;
  bool get isMedium => this == AppFormFactor.medium;
  bool get isExpanded => this == AppFormFactor.expanded;

  /// En tableta y escritorio la navegación es visible todo el tiempo.
  bool get usesSideNavigation => this != AppFormFactor.compact;

  /// El panel lateral muestra las etiquetas de los destinos.
  bool get showsNavigationLabels => this == AppFormFactor.expanded;
}

/// Puntos de corte y medidas compartidas por las pantallas adaptativas.
///
/// Los valores están en píxeles lógicos. Se eligieron para que una tableta
/// vertical (768 px) use la barra lateral y una computadora (≥1100 px) tenga
/// el panel lateral completo sin apretar el contenido.
class AppLayout {
  const AppLayout._();

  /// Debajo de este ancho se usa la interfaz de teléfono.
  static const double compactBreakpoint = 700;

  /// A partir de este ancho se usa el panel lateral extendido.
  static const double expandedBreakpoint = 1100;

  /// Ancho máximo de un formulario o pantalla de detalle.
  static const double formMaxWidth = 720;

  /// Ancho máximo de una pantalla de detalle con más contenido.
  static const double detailMaxWidth = 900;

  /// Ancho máximo de los listados para que las filas no queden kilométricas.
  static const double listMaxWidth = 1000;

  /// Ancho máximo del contenido general del panel.
  static const double contentMaxWidth = 1200;

  /// Ancho de la barra lateral de tabletas.
  static const double railWidth = 88;

  /// Ancho del panel lateral extendido de escritorio.
  static const double sidePanelWidth = 264;

  static AppFormFactor fromWidth(double width) {
    if (width >= expandedBreakpoint) return AppFormFactor.expanded;
    if (width >= compactBreakpoint) return AppFormFactor.medium;
    return AppFormFactor.compact;
  }

  static AppFormFactor of(BuildContext context) {
    return fromWidth(MediaQuery.sizeOf(context).width);
  }

  static bool isCompact(BuildContext context) {
    return of(context) == AppFormFactor.compact;
  }

  static bool isExpanded(BuildContext context) {
    return of(context) == AppFormFactor.expanded;
  }

  /// Margen horizontal que centra un formulario sin cambiar el árbol de
  /// widgets.
  ///
  /// Las pantallas de alta/edición se abren como rutas completas, por eso se
  /// calcula contra el ancho total de la ventana: en teléfonos conserva 24 px
  /// y en pantallas grandes agrega el espacio necesario para que el contenido
  /// no pase de [maxWidth].
  static EdgeInsets centeredPadding(
    BuildContext context, {
    double maxWidth = AppLayout.formMaxWidth,
    double vertical = 32,
    double horizontal = 24,
  }) {
    final double ancho = MediaQuery.sizeOf(context).width;
    final double margen = ancho <= compactBreakpoint
        ? horizontal
        : math.max(horizontal, (ancho - maxWidth) / 2);

    return EdgeInsets.symmetric(horizontal: margen, vertical: vertical);
  }

  /// Atajo para los formularios de alta y edición.
  static EdgeInsets formPadding(BuildContext context) {
    return centeredPadding(context);
  }
}

/// Centra y limita el ancho de una pantalla en tableta y escritorio.
///
/// En teléfonos no modifica nada: el widget ocupa todo el espacio disponible.
class ResponsivePageBody extends StatelessWidget {
  const ResponsivePageBody({
    super.key,
    required this.child,
    this.maxWidth = AppLayout.contentMaxWidth,
    this.alignment = Alignment.topCenter,
  });

  final Widget child;
  final double maxWidth;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    if (AppLayout.isCompact(context)) return child;
    return Align(
      alignment: alignment,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}
