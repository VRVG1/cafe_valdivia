/// Ventas iniciales usadas por `seedDatabase`.
///
/// ARCHIVO GENERADO por `tool/importar_gastos.py` a partir de
/// `Cafe 2.0 - Gastos y Ganancias_.csv + Cafe 2.0 - Contabilidad.csv`. Vuelve a ejecutar el script para regenerarlo.
///
/// Las entidades se agrupan por su id: varias filas con el mismo id producen
/// una sola venta con varios detalles. Los nombres de proveedor/cliente y
/// de artículo deben coincidir con los catálogos del seed.
List<VentaInicial> ventasIniciales() => _ventasIniciales;

const List<VentaInicial> _ventasIniciales = [
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.75,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.75,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.75,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.75,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.75,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.75,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-02-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-02-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-02-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-02-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-02-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-02-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-02-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-02-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.75,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-02-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-02-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-02-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-02-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-02-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-02-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-02-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-02-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-02-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-02-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-02-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-02-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-02-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-02-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-02-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-02-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-02-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-02-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-02-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-03-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-03-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-03-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-03-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-03-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-03-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.75,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-03-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 10.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-03-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-03-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-03-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 15.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-03-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-03-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-03-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-03-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-03-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-03-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-03-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-03-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-03-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-03-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-03-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-03-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-03-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-03-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-03-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-03-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-03-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-03-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-03-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-03-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-03-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-03-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.75,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.75,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.75,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.75,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-04-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.75,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.75,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 15.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.75,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-05-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.75,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 10.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.75,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-06-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.75,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.75,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.75,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 9.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-07-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.75,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.75,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.75,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.75,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 10.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.75,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-08-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 8.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-09-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-09-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 10.75,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-09-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-09-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-09-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.75,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-09-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-09-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-09-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-09-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-09-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.75,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-09-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-09-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-09-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-09-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-09-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-09-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-09-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-09-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-09-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-09-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-09-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-09-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-09-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-09-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-09-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-09-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-09-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-09-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-09-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.75,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-09-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-09-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-10-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-10-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-10-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-10-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-10-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-10-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 7.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-10-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-10-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-10-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-10-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-10-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.75,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-10-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-10-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-10-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-10-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-10-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-10-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-10-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-10-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-10-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-10-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-10-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-10-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-10-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-10-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-10-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-10-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-10-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-10-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-10-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-10-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-10-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.75,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 10.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.75,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-11-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 7.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-12-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-01-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-01-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-01-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-01-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-01-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-01-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-01-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-01-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-01-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-01-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 10.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-01-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-01-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-01-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-01-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-01-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-01-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-01-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-01-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-01-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-01-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-01-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-01-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-01-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-01-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 7.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-01-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-01-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-01-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 8.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-01-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-01-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-02-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-02-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-02-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-02-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.75,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-02-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-02-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-02-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-02-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-02-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-02-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-02-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-02-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-02-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-02-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-02-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-02-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-02-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-02-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-02-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-02-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-02-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-02-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-02-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-02-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-02-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-02-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-02-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-02-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-02-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-02-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-03-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-03-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-03-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-03-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 10.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-03-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-03-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 9.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-03-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 7.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-03-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-03-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 7.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-03-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-03-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-03-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-03-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-03-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-03-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-03-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-03-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-03-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-03-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-03-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-03-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-03-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-03-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-03-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-03-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-03-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-04-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.1,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2023-12-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 37.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.75,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.208,
        precioUnitarioVenta: 240.38,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 18.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.75,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-01-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-02-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-02-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-02-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-02-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-02-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-02-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-02-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-02-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-02-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-02-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-02-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-02-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.75,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-02-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-02-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-02-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-02-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-02-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-02-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.75,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-02-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-02-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-02-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 7.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-02-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-02-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-02-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-02-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-02-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-02-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.75,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-02-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-02-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-02-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-02-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 8.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-02-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-02-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-02-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-03-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-03-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-03-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-03-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-03-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.75,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-03-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-03-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-03-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-03-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-03-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-03-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-03-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-03-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-03-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-03-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-03-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.75,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-03-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-03-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-03-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-03-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-03-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-03-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-03-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-03-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-03-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.75,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-03-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-03-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-03-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-03-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.75,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.75,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.75,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.75,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-04-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-05-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-05-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-05-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-05-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.75,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-05-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-05-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-05-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-05-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-05-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-05-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-05-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-05-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-05-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-05-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-05-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-05-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-05-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 7.75,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-05-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-05-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-05-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-05-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-05-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-05-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-05-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-05-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-05-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.75,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-05-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.75,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-05-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-06-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-06-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-06-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-06-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-06-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.75,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-06-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-06-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-06-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-06-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-06-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-06-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-06-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.75,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-06-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-06-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-06-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-06-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-06-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-06-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-06-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-06-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-06-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-06-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-06-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-06-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-07-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-07-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-07-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 10.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-07-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-07-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-07-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-07-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-07-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-07-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-07-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-07-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-07-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-07-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-07-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-07-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-07-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-07-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-07-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-07-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-07-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-07-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-07-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-07-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-07-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-07-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 8.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-08-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-08-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 7.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-08-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-08-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-08-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-08-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-08-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-08-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-08-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.75,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-08-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.75,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-08-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-08-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-08-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-08-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-08-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-08-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-08-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-08-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-08-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-09-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-09-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-09-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-09-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-09-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-09-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-09-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-09-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-09-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 11.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-09-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-09-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-09-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-09-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-09-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-09-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-10-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-10-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-10-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-10-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-10-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-10-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-10-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-10-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-10-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-10-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-10-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-10-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-10-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-10-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-10-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-10-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-10-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-10-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-10-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-11-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-11-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-11-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-11-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-11-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-11-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-11-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-11-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-11-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-11-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-11-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-11-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-11-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-11-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-11-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-11-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-11-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-11-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-12-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-12-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-12-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-12-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.75,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-12-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-12-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-12-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2024-12-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 10.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2025-01-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2025-02-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.75,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2025-02-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2025-02-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2025-03-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2025-03-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2025-03-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2025-05-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2025-05-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2023-12-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-01-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-01-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-01-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-01-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-01-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-01-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-01-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-01-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-01-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-01-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-01-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-01-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-01-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-01-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-02-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-02-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-02-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-02-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-02-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-02-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-02-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-03-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-03-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-03-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-03-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-03-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-04-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-04-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-04-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-04-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-04-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.75,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-05-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-05-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-05-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-05-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-07-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.75,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-08-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-10-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2024-11-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2025-01-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Sofia Valdivia',
    fecha: '2025-03-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Valdivia',
    fecha: '2024-04-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Valdivia',
    fecha: '2024-04-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Valdivia',
    fecha: '2024-05-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Valdivia',
    fecha: '2024-05-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Valdivia',
    fecha: '2024-05-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Valdivia',
    fecha: '2024-06-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.75,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Valdivia',
    fecha: '2024-06-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Valdivia',
    fecha: '2024-06-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Valdivia',
    fecha: '2024-07-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Valdivia',
    fecha: '2024-09-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Valdivia',
    fecha: '2024-09-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Valdivia',
    fecha: '2024-10-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Valdivia',
    fecha: '2024-10-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Valdivia',
    fecha: '2024-10-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Valdivia',
    fecha: '2024-10-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Valdivia',
    fecha: '2024-10-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Valdivia',
    fecha: '2024-10-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Valdivia',
    fecha: '2024-10-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Valdivia',
    fecha: '2024-12-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.75,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Gomez',
    fecha: '2025-02-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Gomez',
    fecha: '2025-02-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Emmanuel Valdivia',
    fecha: '2025-03-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 240.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Valdivia',
    fecha: '2025-04-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Emmanuel Valdivia',
    fecha: '2025-04-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Valdivia',
    fecha: '2025-05-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Tienda Rolon',
    fecha: '2025-03-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Gomez',
    fecha: '2025-03-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Restaurante Buen Sason',
    fecha: '2025-03-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Gomez',
    fecha: '2025-04-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Gomez',
    fecha: '2025-04-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Guadalupana',
    fecha: '2025-04-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'San Bartolo',
    fecha: '2025-04-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Marcos',
    fecha: '2025-04-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Marcos',
    fecha: '2025-04-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Gomez',
    fecha: '2025-04-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Chava Alvarez',
    fecha: '2025-04-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Guadalupana',
    fecha: '2025-05-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Gomez',
    fecha: '2025-05-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Tienda Rolon',
    fecha: '2025-05-22T09:00:00.000',
    pagado: false,
    estado: 'pendiente',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Panaderia Tapalpa',
    fecha: '2025-05-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Cereales Zacoalco',
    fecha: '2025-05-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rabago',
    fecha: '2025-05-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Super Vicky',
    fecha: '2025-05-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Tia Cruz',
    fecha: '2025-05-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Carmelilia',
    fecha: '2025-05-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Gomez',
    fecha: '2025-05-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Valdivia',
    fecha: '2025-05-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Tienda esquina',
    fecha: '2025-05-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Valdivia',
    fecha: '2025-05-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Luis Manuel',
    fecha: '2025-05-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Panaderia Tapalpa',
    fecha: '2025-06-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 15.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Dulce',
    fecha: '2025-06-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Panaderia Tapalpa',
    fecha: '2025-06-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Valdivia',
    fecha: '2025-06-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-06-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 10.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2025-07-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Panaderia Tapalpa',
    fecha: '2025-07-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Micheladas',
    fecha: '2025-07-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2025-07-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Guadalupana',
    fecha: '2025-07-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 10.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Dulce',
    fecha: '2025-07-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Tienda esquina',
    fecha: '2025-07-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Guadalupana',
    fecha: '2025-07-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 8.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Yoy',
    fecha: '2025-07-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rabago',
    fecha: '2025-07-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Tia Cruz',
    fecha: '2025-07-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Super Vicky',
    fecha: '2025-07-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Gomez',
    fecha: '2025-07-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Cereales Zacoalco',
    fecha: '2025-07-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Panaderia Tapalpa',
    fecha: '2025-07-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2025-07-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-07-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.35,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Panaderia Tapalpa',
    fecha: '2025-08-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Emmanuel Valdivia',
    fecha: '2025-08-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.75,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Emmanuel Valdivia',
    fecha: '2025-08-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Guadalupana',
    fecha: '2025-08-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Gomez',
    fecha: '2025-08-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2025-08-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Gomez',
    fecha: '2025-08-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Gomez',
    fecha: '2025-08-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2025-08-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2025-08-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Micheladas',
    fecha: '2025-08-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Panaderia Tapalpa',
    fecha: '2025-08-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-08-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Cereales Zacoalco',
    fecha: '2025-09-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Panaderia Tapalpa',
    fecha: '2025-09-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Guadalupana',
    fecha: '2025-09-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Gomez',
    fecha: '2025-09-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Cereales Zacoalco',
    fecha: '2025-09-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2025-09-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-09-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Panaderia Tapalpa',
    fecha: '2025-10-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.75,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Dulce',
    fecha: '2025-10-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 16.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Gomez',
    fecha: '2025-10-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Cereales Zacoalco',
    fecha: '2025-10-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Guadalupana',
    fecha: '2025-10-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Valdivia',
    fecha: '2025-10-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2025-10-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 10.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Panaderia Tapalpa',
    fecha: '2025-10-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-10-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Gomez',
    fecha: '2025-11-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2025-11-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Gomez',
    fecha: '2025-11-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 18.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Guadalupana',
    fecha: '2025-11-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2025-11-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Gomez',
    fecha: '2025-11-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Guadalupana',
    fecha: '2025-11-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Cereales Zacoalco',
    fecha: '2025-11-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Emmanuel Valdivia',
    fecha: '2025-11-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Gomez',
    fecha: '2025-11-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Panaderia Tapalpa',
    fecha: '2025-11-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2025-11-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-11-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 7.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2025-11-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 7.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Guadalupana',
    fecha: '2025-12-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 8.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2025-12-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Tia Cruz',
    fecha: '2025-12-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rabago',
    fecha: '2025-12-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Guadalupana',
    fecha: '2025-12-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 8.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Panaderia Tapalpa',
    fecha: '2025-12-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2025-12-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Pedro',
    fecha: '2025-12-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Panaderia Tapalpa',
    fecha: '2026-01-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Micheladas',
    fecha: '2026-01-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Gomez',
    fecha: '2026-01-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.75,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 7.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-01-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 10.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-01-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-01-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-01-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Guadalupana',
    fecha: '2026-01-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Guadalupana',
    fecha: '2026-01-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Panaderia Tapalpa',
    fecha: '2026-01-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Emmanuel Valdivia',
    fecha: '2026-01-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-02-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Emmanuel Valdivia',
    fecha: '2026-02-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-02-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 10.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Gomez',
    fecha: '2026-02-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-02-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Guadalupana',
    fecha: '2026-02-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Cereales Zacoalco',
    fecha: '2026-02-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Emmanuel Valdivia',
    fecha: '2026-02-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Gomez',
    fecha: '2026-02-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-02-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-02-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-02-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-02-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Guadalupana',
    fecha: '2026-02-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-02-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-03-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-03-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Panaderia Tapalpa',
    fecha: '2026-03-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-03-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-03-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-03-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Guadalupana',
    fecha: '2026-03-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-03-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-03-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Pedro',
    fecha: '2026-03-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Gomez',
    fecha: '2026-03-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Gomez',
    fecha: '2026-03-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-03-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Cereales Zacoalco',
    fecha: '2026-04-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Panaderia Tapalpa',
    fecha: '2026-04-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Guadalupana',
    fecha: '2026-04-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Miguel algo',
    fecha: '2026-04-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Gomez',
    fecha: '2026-04-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-04-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-04-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Senora chayo',
    fecha: '2026-04-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-04-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Pedro',
    fecha: '2026-04-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-04-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Panaderia Tapalpa',
    fecha: '2026-05-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 280.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 10.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Emmanuel Valdivia',
    fecha: '2026-05-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rabago',
    fecha: '2026-05-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Alonso',
    fecha: '2026-05-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Guadalupana',
    fecha: '2026-05-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-05-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 7.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Cereales Zacoalco',
    fecha: '2026-05-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 10.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Pedro',
    fecha: '2026-05-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 7.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 9.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 10.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 7.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-05-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Guadalupana',
    fecha: '2026-06-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-06-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'San Bartolo',
    fecha: '2026-06-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Pedro',
    fecha: '2026-06-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 7.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Alonso',
    fecha: '2026-06-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-06-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 8.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Alonso',
    fecha: '2026-06-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Panaderia Tapalpa',
    fecha: '2026-06-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Pedro',
    fecha: '2026-06-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Pedro',
    fecha: '2026-06-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-06-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-07-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Valdivia',
    fecha: '2026-07-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-07-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-07-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 7.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-07-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Guadalupana',
    fecha: '2026-07-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-07-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-07-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-07-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-07-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-07-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Senora chayo',
    fecha: '2026-07-06T09:00:00.000',
    pagado: false,
    estado: 'pendiente',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-07-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-07-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-07-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-07-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-07-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-07-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-07-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-07-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-07-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-07-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-07-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-07-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-07-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-07-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-07-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-07-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-07-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-07-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 9.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Emmanuel Valdivia',
    fecha: '2026-07-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-07-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-07-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-07-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-07-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-07-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-07-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-07-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Panaderia Tapalpa',
    fecha: '2026-07-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-07-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Guadalupana',
    fecha: '2026-07-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-07-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-08-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-08-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Alonso',
    fecha: '2026-08-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Alonso',
    fecha: '2026-08-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Alonso',
    fecha: '2026-08-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Alonso',
    fecha: '2026-08-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Alonso',
    fecha: '2026-08-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Alonso',
    fecha: '2026-08-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Alonso',
    fecha: '2026-08-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Alonso',
    fecha: '2026-08-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Alonso',
    fecha: '2026-08-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Alonso',
    fecha: '2026-08-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Alonso',
    fecha: '2026-08-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Alonso',
    fecha: '2026-08-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Alonso',
    fecha: '2026-08-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Cereales Zacoalco',
    fecha: '2026-08-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 7.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Panaderia Tapalpa',
    fecha: '2026-08-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 7.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 7.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 7.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Valdivia',
    fecha: '2026-08-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Pedro',
    fecha: '2026-08-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-08-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-08-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Cereales Zacoalco',
    fecha: '2026-09-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.5,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-09-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-09-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Gomez',
    fecha: '2026-09-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-09-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-09-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-09-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-09-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-09-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 8.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-09-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-09-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-09-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-09-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.75,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Cereales Zacoalco',
    fecha: '2026-09-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Panaderia Tapalpa',
    fecha: '2026-09-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-09-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 7.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-09-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-09-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-09-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-09-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-09-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Pedro',
    fecha: '2026-09-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-09-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 15.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-09-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-09-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 7.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-09-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 8.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-09-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Guadalupana',
    fecha: '2026-09-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 260.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-09-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-09-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-09-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-09-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-09-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 8.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-09-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-09-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-09-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-09-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-09-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-09-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-09-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-10-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-10-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-10-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-10-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 7.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-10-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 9.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Gomez',
    fecha: '2026-10-06T09:00:00.000',
    pagado: false,
    estado: 'pendiente',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-10-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Gomez',
    fecha: '2026-10-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Valdivia',
    fecha: '2026-10-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Pedro',
    fecha: '2026-10-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-10-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 7.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-10-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-10-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-10-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-10-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-10-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-10-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-10-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-10-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-10-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-10-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-10-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Panaderia Tapalpa',
    fecha: '2026-10-16T09:00:00.000',
    pagado: false,
    estado: 'pendiente',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-10-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-10-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Guadalupana',
    fecha: '2026-10-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-10-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-10-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-10-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Alonso',
    fecha: '2026-10-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Alonso',
    fecha: '2026-10-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Alonso',
    fecha: '2026-10-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Alonso',
    fecha: '2026-10-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Alonso',
    fecha: '2026-10-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Alonso',
    fecha: '2026-10-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Alonso',
    fecha: '2026-10-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Alonso',
    fecha: '2026-10-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Alonso',
    fecha: '2026-10-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Alonso',
    fecha: '2026-10-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Alonso',
    fecha: '2026-10-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rabago',
    fecha: '2026-10-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Valdivia',
    fecha: '2026-10-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-10-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-10-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Pedro',
    fecha: '2026-10-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-10-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-10-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-10-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-10-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-10-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-10-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-10-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-10-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-10-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-10-31T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Guadalupana',
    fecha: '2026-11-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Pedro',
    fecha: '2026-11-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 9.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-11-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-11T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Panaderia Tapalpa',
    fecha: '2026-11-12T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-13T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-14T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-15T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-16T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Valdivia',
    fecha: '2026-11-17T09:00:00.000',
    pagado: false,
    estado: 'pendiente',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.5,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-11-17T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-18T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-19T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-20T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-21T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Victor Valdivia',
    fecha: '2026-11-21T09:00:00.000',
    pagado: false,
    estado: 'pendiente',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-22T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-23T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Cereales Zacoalco',
    fecha: '2026-11-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-24T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-25T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-26T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'mayordomía',
    fecha: '2026-11-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 15.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Veronica Valdivia',
    fecha: '2026-11-27T09:00:00.000',
    pagado: false,
    estado: 'pendiente',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.25,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Emmanuel Valdivia',
    fecha: '2026-11-27T09:00:00.000',
    pagado: false,
    estado: 'pendiente',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-27T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-28T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-29T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Guadalupana',
    fecha: '2026-11-30T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 6.0,
        precioUnitarioVenta: 300.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Alonso',
    fecha: '2026-11-30T09:00:00.000',
    pagado: false,
    estado: 'pendiente',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Alonso',
    fecha: '2026-11-30T09:00:00.000',
    pagado: false,
    estado: 'pendiente',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Alonso',
    fecha: '2026-11-30T09:00:00.000',
    pagado: false,
    estado: 'pendiente',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Alonso',
    fecha: '2026-11-30T09:00:00.000',
    pagado: false,
    estado: 'pendiente',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Alonso',
    fecha: '2026-11-30T09:00:00.000',
    pagado: false,
    estado: 'pendiente',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Alonso',
    fecha: '2026-11-30T09:00:00.000',
    pagado: false,
    estado: 'pendiente',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Alonso',
    fecha: '2026-11-30T09:00:00.000',
    pagado: false,
    estado: 'pendiente',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 0.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-11-01T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-12-02T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-12-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-12-03T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-12-04T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 8.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-12-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-12-05T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-12-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-12-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 5.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-12-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-12-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-12-06T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-12-07T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.5,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-12-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 7.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-12-08T09:00:00.000',
    pagado: false,
    estado: 'pendiente',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 4.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-12-08T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.25,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Cereales Zacoalco',
    fecha: '2026-12-09T09:00:00.000',
    pagado: false,
    estado: 'pendiente',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-12-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.75,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-12-09T09:00:00.000',
    pagado: false,
    estado: 'pendiente',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Pedro',
    fecha: '2026-12-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 1.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Diana rey',
    fecha: '2026-12-09T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 7.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-12-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 2.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-12-10T09:00:00.000',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Cafe molido oscuro',
        cantidad: 3.0,
        precioUnitarioVenta: 320.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2023-12-13T09:00:00.000',
    detalles: 'Dinero que venia de mas en los 10 kilos del padre',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Retorno de prestamo',
        cantidad: 1.0,
        precioUnitarioVenta: 100.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2023-12-25T09:00:00.000',
    detalles: 'Se regresaron 1000 de los 6000 que se dieron para comprar café a milio',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Retorno de prestamo',
        cantidad: 1.0,
        precioUnitarioVenta: 1000.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2023-12-28T09:00:00.000',
    detalles: 'Hay 200 pesos de más que no sé de dónde salieron',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Retorno de prestamo',
        cantidad: 1.0,
        precioUnitarioVenta: 200.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2023-12-28T09:00:00.000',
    detalles: 'ajuste contable de 20 pesos perdidos que se me olvidó meter',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Retorno de prestamo',
        cantidad: 1.0,
        precioUnitarioVenta: 20.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-06T09:00:00.000',
    detalles: 'Le chingue a la tienda 20 pesos',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Retorno de prestamo',
        cantidad: 1.0,
        precioUnitarioVenta: 20.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-13T09:00:00.000',
    detalles: 'Vicente dio 40',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Retorno de prestamo',
        cantidad: 1.0,
        precioUnitarioVenta: 40.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2024-01-13T09:00:00.000',
    detalles: 'Tengo 100 de mas',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Retorno de prestamo',
        cantidad: 1.0,
        precioUnitarioVenta: 100.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-01-28T09:00:00.000',
    detalles: 'Vicente regreso los 50k',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Retorno de prestamo',
        cantidad: 1.0,
        precioUnitarioVenta: 50000.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2025-04-03T09:00:00.000',
    detalles: 'Se vendio cafe en lamina a 200 el kilo, fueron 18kg',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Retorno de prestamo',
        cantidad: 1.0,
        precioUnitarioVenta: 3600.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2025-05-19T09:00:00.000',
    detalles: 'Devolucion Molino',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Retorno de prestamo',
        cantidad: 1.0,
        precioUnitarioVenta: 10150.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-05-05T09:00:00.000',
    detalles: 'Vicente regreso los 30K',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Retorno de prestamo',
        cantidad: 1.0,
        precioUnitarioVenta: 30000.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2025-10-20T09:00:00.000',
    detalles: 'Regresaron 5000 los jefes de lo del campamento',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Retorno de prestamo',
        cantidad: 1.0,
        precioUnitarioVenta: 5000.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2025-11-17T09:00:00.000',
    detalles: 'Se regresaron el cambio de la feria de la tostada',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Retorno de prestamo',
        cantidad: 1.0,
        precioUnitarioVenta: 1900.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2025-12-15T09:00:00.000',
    detalles: 'Se cancelo la compra del terreno',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Retorno de prestamo',
        cantidad: 1.0,
        precioUnitarioVenta: 20000.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Rafael Valdivia',
    fecha: '2026-01-11T09:00:00.000',
    detalles: 'se regresaron los últimos 5000 pesos que se les presto a los jefes del campamento',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Retorno de prestamo',
        cantidad: 1.0,
        precioUnitarioVenta: 5000.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-01-19T09:00:00.000',
    detalles: 'Vicente regreso los 50k',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Retorno de prestamo',
        cantidad: 1.0,
        precioUnitarioVenta: 50000.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Paco',
    fecha: '2026-02-10T09:00:00.000',
    detalles: 'Se le vendio media tonelada de bola a Tio Paco a 25 pesos',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Bolita',
        cantidad: 1.0,
        precioUnitarioVenta: 12500.0,
      ),
    ],
  ),
  VentaInicial(
    cliente: 'Vicente Valdivia',
    fecha: '2026-09-19T09:00:00.000',
    detalles: 'Le tuve que estar agarrando dinero a vicente para pagar los 10k que le preste',
    pagado: true,
    estado: 'completado',
    detallesVenta: [
      DetalleVentaInicial(
        articulo: 'Retorno de prestamo',
        cantidad: 1.0,
        precioUnitarioVenta: 10000.0,
      ),
    ],
  ),
];

/// Cabecera de una venta junto con sus detalles.
class VentaInicial {
  /// Nombre del cliente tal como aparece en `seed_data_clientes.dart`.
  final String cliente;

  /// Fecha en formato ISO 8601, por ejemplo `2024-01-01T09:00:00.000`.
  final String fecha;

  /// Descripción opcional.
  final String? detalles;

  /// `true` si ya está pagada.
  final bool pagado;

  /// Estado: `pendiente`, `completado` o `cancelado`.
  final String estado;

  /// Artículos de esta venta.
  final List<DetalleVentaInicial> detallesVenta;

  const VentaInicial({
    required this.cliente,
    required this.fecha,
    this.detalles,
    this.pagado = false,
    this.estado = 'completado',
    this.detallesVenta = const [],
  });
}

/// Artículo y precio de una línea de la venta.
class DetalleVentaInicial {
  /// Nombre exacto del artículo en `seed_data_articulos.dart`.
  final String articulo;

  /// Cantidad; debe ser mayor que cero.
  final double cantidad;

  /// Precio unitario de venta.
  final double precioUnitarioVenta;

  const DetalleVentaInicial({
    required this.articulo,
    required this.cantidad,
    required this.precioUnitarioVenta,
  });
}
