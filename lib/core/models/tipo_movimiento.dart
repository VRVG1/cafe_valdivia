/// Tipos de movimiento que se comparan en la gráfica mensual.
///
/// El orden de los valores define el orden de las barras, por lo que el
/// índice de una barra siempre corresponde al mismo tipo.
enum TipoMovimiento {
  ventas('Ventas', 'total_ventas'),
  compras('Compras', 'total_compras');

  const TipoMovimiento(this.etiqueta, this.campoTotal);

  /// Texto visible en leyendas y tooltips.
  final String etiqueta;

  /// Clave del mapa de datos de la vista `V_Movimiento_Mensual`.
  final String campoTotal;
}

/// Título de la gráfica mensual; la vista añade el año.
const String tituloGraficaMensual = 'Ventas y compras por mes';
