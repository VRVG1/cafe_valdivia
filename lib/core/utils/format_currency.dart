import 'package:intl/intl.dart';

/// Formato monetario único para toda la aplicación.
///
/// Ejemplo: `moneda(1234.5)` devuelve `$1,234.50`.
final NumberFormat _formatoMoneda = NumberFormat.currency(
  locale: 'en_MX',
  symbol: '\$',
);

/// Formatea un valor numérico como moneda.
String moneda(num valor) => _formatoMoneda.format(valor);

/// Igual que [moneda], pero acepta valores dinámicos provenientes de la base de
/// datos o de mapas (`num`, `String` o `null`).
String monedaDesde(Object? valor) {
  if (valor is num) return moneda(valor);
  return moneda(double.tryParse(valor?.toString() ?? '') ?? 0);
}
