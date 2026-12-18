import 'package:cafe_valdivia/core/models/articulo.dart';
import 'package:cafe_valdivia/core/models/cliente.dart';

/// Descuento aplicado por defecto a los clientes distribuidores.
const double descuentoDistribuidor = 20.0;

/// Regla por defecto: 20 pesos menos que el precio de venta, sin bajar de 0.
double sugerirPrecioDistribuidor(double precioVenta) {
  final sugerido = precioVenta - descuentoDistribuidor;
  return sugerido > 0 ? sugerido : 0.0;
}

/// Precio guardado para distribuidores.
///
/// Los artículos creados antes de este campo (o sin valor explícito) usan la
/// regla por defecto.
double precioDistribuidor(Articulo articulo) {
  if (articulo.precioDistribuidor > 0) return articulo.precioDistribuidor;
  return sugerirPrecioDistribuidor(articulo.precioVenta);
}

/// Precio sugerido para el cliente seleccionado al armar una venta.
double precioParaCliente(Articulo articulo, Cliente? cliente) {
  if (cliente != null && cliente.esDistribuidor) {
    return precioDistribuidor(articulo);
  }
  return articulo.precioVenta;
}
