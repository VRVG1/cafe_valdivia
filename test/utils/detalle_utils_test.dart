import 'package:cafe_valdivia/core/utils/detalle_utils.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('reagruparDetalles formatea precio y total como moneda', () {
    final resultado = reagruparDetalles([
      {
        'nombre_articulo': 'Café verde',
        'cantidad': 2.0,
        'precio_unitario_compra': 10.5,
        'subtotal': 21.0,
      },
    ], precioKey: 'precio_unitario_compra');

    expect(resultado.first['producto'], 'Café verde');
    expect(resultado.first['precio'], r'$10.50');
    expect(resultado.first['total'], r'$21.00');
  });

  test('calcularTotal suma y formatea como moneda', () {
    expect(calcularTotal([10.5, 21]), r'$31.50');
    expect(calcularTotal([]), r'$0.00');
  });
}
