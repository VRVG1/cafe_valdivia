import 'package:cafe_valdivia/core/utils/format_kilos.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('formatearKilos', () {
    test('usa separador de miles y elimina ceros innecesarios', () {
      expect(formatearKilos(24), '24');
      expect(formatearKilos(1234.5), '1,234.5');
      expect(formatearKilos(1234.567), '1,234.57');
      expect(formatearKilos(0), '0');
    });
  });

  group('formatearKilosDesde', () {
    test('acepta num, String y null', () {
      expect(formatearKilosDesde(1234.5), '1,234.5');
      expect(formatearKilosDesde('1234.5'), '1,234.5');
      expect(formatearKilosDesde(null), '0');
    });

    test('usa cero cuando el valor no es numérico', () {
      expect(formatearKilosDesde('sin kilos'), '0');
    });
  });
}
