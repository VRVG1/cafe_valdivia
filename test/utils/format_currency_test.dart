import 'package:cafe_valdivia/core/utils/format_currency.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('moneda', () {
    test('formatea con dos decimales y separador de miles', () {
      expect(moneda(1234.5), r'$1,234.50');
      expect(moneda(0), r'$0.00');
      expect(moneda(1000000), r'$1,000,000.00');
    });

    test('redondea a dos decimales', () {
      expect(moneda(10.005), r'$10.01');
    });
  });

  group('monedaDesde', () {
    test('acepta num, String y null', () {
      expect(monedaDesde(1234.5), r'$1,234.50');
      expect(monedaDesde('1234.5'), r'$1,234.50');
      expect(monedaDesde(null), r'$0.00');
    });

    test('usa cero cuando el valor no es numerico', () {
      expect(monedaDesde('sin precio'), r'$0.00');
    });
  });
}
