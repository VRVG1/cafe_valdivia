import 'package:cafe_valdivia/core/theme/stock_nivel.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('NivelStock.desdeMinimo', () {
    test('sin mínimo configurado se considera normal', () {
      expect(NivelStock.desdeMinimo(5, 0), NivelStock.normal);
      expect(NivelStock.desdeMinimo(5, 0).requiereAviso, isFalse);
    });

    test('sin stock siempre es sinStock', () {
      expect(NivelStock.desdeMinimo(0, 10), NivelStock.sinStock);
      expect(NivelStock.desdeMinimo(-1, 10), NivelStock.sinStock);
    });

    test('usa la mitad del mínimo como umbral crítico', () {
      expect(NivelStock.desdeMinimo(15, 20), NivelStock.advertencia);
      expect(NivelStock.desdeMinimo(10, 20), NivelStock.critico);
      expect(NivelStock.desdeMinimo(4, 20), NivelStock.critico);
    });

    test('por encima del mínimo vuelve a normal', () {
      expect(NivelStock.desdeMinimo(21, 20), NivelStock.normal);
    });
  });
}
