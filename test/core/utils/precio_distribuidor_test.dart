import 'package:cafe_valdivia/core/models/articulo.dart';
import 'package:cafe_valdivia/core/models/cliente.dart';
import 'package:cafe_valdivia/core/utils/precio_distribuidor.dart';
import 'package:flutter_test/flutter_test.dart';

Articulo _articulo({required double precio, double precioDistribuidor = 0}) {
  return Articulo(
    id: 1,
    nombre: 'Café',
    tipo: ArticuloTipo.producto,
    idUnidad: 1,
    costoUnitario: 50,
    precioVenta: precio,
    precioDistribuidor: precioDistribuidor,
    stock: 10,
  );
}

void main() {
  group('precio de distribuidor', () {
    test('por defecto es 20 pesos menos que el precio de venta', () {
      expect(sugerirPrecioDistribuidor(120), 100);
      expect(precioDistribuidor(_articulo(precio: 120)), 100);
    });

    test('nunca baja de cero y respeta un precio guardado', () {
      expect(sugerirPrecioDistribuidor(15), 0);
      expect(
        precioDistribuidor(_articulo(precio: 120, precioDistribuidor: 90)),
        90,
      );
    });

    test('solo se aplica al precio del cliente distribuidor', () {
      final articulo = _articulo(precio: 120);
      final distribuidor = Cliente(
        id: 1,
        nombre: 'Café',
        apellido: 'Central',
        esDistribuidor: true,
      );
      final clienteNormal = Cliente(id: 2, nombre: 'Ana', apellido: 'Pérez');

      expect(precioParaCliente(articulo, distribuidor), 100);
      expect(precioParaCliente(articulo, clienteNormal), 120);
      expect(precioParaCliente(articulo, null), 120);
    });
  });
}
