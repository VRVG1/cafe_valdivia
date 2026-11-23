import 'package:cafe_valdivia/core/utils/meses.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('nombreMesCorto', () {
    test('devuelve los 12 meses en orden', () {
      expect(nombresMesesCortos.length, 12);
      expect(nombreMesCorto(1), 'Ene');
      expect(nombreMesCorto(8), 'Ago');
      expect(nombreMesCorto(12), 'Dic');
    });
  });
}
