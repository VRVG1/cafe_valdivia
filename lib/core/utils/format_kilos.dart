import 'package:intl/intl.dart';

/// Formato único para mostrar cantidades en kilos.
///
/// Muestra separador de miles y hasta dos decimales, sin ceros innecesarios.
/// Ejemplo: `formatearKilos(1234.5)` devuelve `1,234.5`.
final NumberFormat _formatoKilos = NumberFormat('#,##0.##', 'en_MX');

/// Formatea un valor numérico como kilos.
String formatearKilos(num valor) => _formatoKilos.format(valor);

/// Igual que [formatearKilos], pero acepta valores dinámicos provenientes de la
/// base de datos o de mapas (`num`, `String` o `null`).
String formatearKilosDesde(Object? valor) {
  if (valor is num) return formatearKilos(valor);
  return formatearKilos(double.tryParse(valor?.toString() ?? '') ?? 0);
}
