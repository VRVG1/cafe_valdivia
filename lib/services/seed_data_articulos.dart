/// Catálogo inicial de artículos usado por `seedDatabase`.
///
/// Los datos provienen de `Cafe 2.0 - Articulos.csv`. Se conserva el orden
/// original porque `seed_data.dart` asigna los IDs de `Articulo` en el mismo
/// orden en que se insertan. Las filas vacías del CSV (23 a 44) se omiten.
///
/// Se consolidó el catálogo de café: queda un solo artículo de café verde
/// (`Cafe verde calidad premium`) y uno solo de café cereza (`Cafe cereza`);
/// se quitaron las variantes buena, basura, premium y bola pinto.
///
/// El CSV usa los nombres de unidad `KG`, `Pieza`, `Gas` y `Monetario`; esta
/// función los traduce a los IDs de `Unidad_Medida` creados durante el seed.
List<Map<String, dynamic>> articulosIniciales({
  required int idUnidadKg,
  required int idUnidadPieza,
  required int idUnidadGas,
  required int idUnidadMonetario,
}) {
  final idsUnidad = <String, int>{
    'KG': idUnidadKg,
    'Pieza': idUnidadPieza,
    'Gas': idUnidadGas,
    'Monetario': idUnidadMonetario,
  };

  return [
    for (final fila in _filasArticulosCsv)
      {
        'nombre': fila.nombre,
        'descripcion': fila.descripcion,
        'tipo': fila.tipo,
        'id_unidad': idsUnidad[fila.unidad]!,
        'costo_unitario': fila.costoUnitario,
        'precio_venta': fila.precioVenta,
        'stock': fila.stock,
      },
  ];
}

/// Una fila del CSV ya normalizada al esquema de la tabla `Articulo`.
class _FilaArticuloCsv {
  final String nombre;
  final String? descripcion;
  final String tipo;
  final String unidad;
  final double costoUnitario;
  final double precioVenta;
  final double stock;

  const _FilaArticuloCsv({
    required this.nombre,
    this.descripcion,
    required this.tipo,
    required this.unidad,
    required this.costoUnitario,
    required this.precioVenta,
    required this.stock,
  });
}

const List<_FilaArticuloCsv> _filasArticulosCsv = [
  _FilaArticuloCsv(
    nombre: 'Bolita',
    descripcion: 'Garbanzo puerquero',
    tipo: 'PRODUCTO_INTERMEDIO',
    unidad: 'KG',
    costoUnitario: 29.0,
    precioVenta: 30.0,
    stock: 0.0,
  ),
  _FilaArticuloCsv(
    nombre: 'Cordoba',
    descripcion: 'Cafe tipo cordoba',
    tipo: 'INSUMO',
    unidad: 'Pieza',
    costoUnitario: 10.0,
    precioVenta: 12.0,
    stock: 0.0,
  ),
  _FilaArticuloCsv(
    nombre: 'Bolsas',
    descripcion: 'Bolsas (Tienen que haber una de kilo, medio y cuerto)',
    tipo: 'INSUMO',
    unidad: 'Pieza',
    costoUnitario: 10.0,
    precioVenta: 12.0,
    stock: 0.0,
  ),
  _FilaArticuloCsv(
    nombre: 'Cafe verde calidad premium',
    descripcion: 'Cafe verde arabico',
    tipo: 'PRODUCTO_INTERMEDIO',
    unidad: 'KG',
    costoUnitario: 150.0,
    precioVenta: 320.0,
    stock: 0.0,
  ),
  _FilaArticuloCsv(
    nombre: 'Cafe cereza',
    descripcion: 'Cafe en cereza',
    tipo: 'INSUMO',
    unidad: 'KG',
    costoUnitario: 24.0,
    precioVenta: 30.0,
    stock: 0.0,
  ),
  _FilaArticuloCsv(
    nombre: 'Cafe pergamino',
    descripcion: 'Cafe en pergamino',
    tipo: 'PRODUCTO_INTERMEDIO',
    unidad: 'KG',
    costoUnitario: 80.0,
    precioVenta: 120.0,
    stock: 0.0,
  ),
  _FilaArticuloCsv(
    nombre: 'Gas',
    descripcion: 'Gas LP',
    tipo: 'INSUMO',
    unidad: 'Gas',
    costoUnitario: 100.0,
    precioVenta: 100.0,
    stock: 0.0,
  ),
  _FilaArticuloCsv(
    nombre: 'Merma',
    descripcion: 'Para perdidas',
    tipo: 'PRODUCTO_INTERMEDIO',
    unidad: 'Monetario',
    costoUnitario: 1.0,
    precioVenta: 1.0,
    stock: 0.0,
  ),
  _FilaArticuloCsv(
    nombre: 'Maquinaria',
    descripcion: 'Maquinaria usada para el proceso del cafe',
    tipo: 'INSUMO',
    unidad: 'Monetario',
    costoUnitario: 1.0,
    precioVenta: 1.0,
    stock: 0.0,
  ),
  _FilaArticuloCsv(
    nombre: 'Salario',
    descripcion: 'Nomina',
    tipo: 'INSUMO',
    unidad: 'Monetario',
    costoUnitario: 1.0,
    precioVenta: 1.0,
    stock: 0.0,
  ),
  _FilaArticuloCsv(
    nombre: 'Trabajo/partes/No Merma',
    descripcion: 'Trabajo por encargo o partes de piezas para maquinaria',
    tipo: 'INSUMO',
    unidad: 'Monetario',
    costoUnitario: 1.0,
    precioVenta: 1.0,
    stock: 0.0,
  ),
  _FilaArticuloCsv(
    nombre: 'Prestamo',
    descripcion: 'Prestamos',
    tipo: 'PRODUCTO',
    unidad: 'Monetario',
    costoUnitario: 1.0,
    precioVenta: 1.0,
    stock: 0.0,
  ),
  _FilaArticuloCsv(
    nombre: 'Etiquetas',
    descripcion: 'Etiquietas del cafe',
    tipo: 'INSUMO',
    unidad: 'Pieza',
    costoUnitario: 3.0,
    precioVenta: 5.0,
    stock: 0.0,
  ),
  _FilaArticuloCsv(
    nombre: 'Retorno de prestamo',
    descripcion: 'Regreso del cafe',
    tipo: 'PRODUCTO',
    unidad: 'Monetario',
    costoUnitario: 1.0,
    precioVenta: 1.0,
    // Ajuste histórico del seed original: 19 retornos registrados como ventas.
    stock: 19.0,
  ),
  _FilaArticuloCsv(
    nombre: 'Cafe tostado medio',
    descripcion: 'Cafe tostado Medio',
    tipo: 'PRODUCTO_INTERMEDIO',
    unidad: 'KG',
    costoUnitario: 320.0,
    precioVenta: 320.0,
    stock: 0.0,
  ),
  _FilaArticuloCsv(
    nombre: 'cafe tostado oscuro',
    descripcion: 'Cafe tostado oscuro',
    tipo: 'PRODUCTO_INTERMEDIO',
    unidad: 'KG',
    costoUnitario: 320.0,
    precioVenta: 320.0,
    stock: 0.0,
  ),
  _FilaArticuloCsv(
    nombre: 'Cafe molido medio',
    tipo: 'PRODUCTO',
    unidad: 'KG',
    costoUnitario: 320.0,
    precioVenta: 320.0,
    stock: 0.0,
  ),
  _FilaArticuloCsv(
    nombre: 'Cafe molido oscuro',
    tipo: 'PRODUCTO',
    unidad: 'KG',
    costoUnitario: 320.0,
    precioVenta: 320.0,
    // Ajuste histórico del seed original.
    stock: 522099.0,
  ),
];
