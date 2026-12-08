/// Proveedores iniciales usados por `seedDatabase`.
///
/// Los datos provienen de `Cafe 2.0 - Proveedores.csv`. Se conserva el orden
/// original porque `seed_data.dart` asigna los IDs de `Proveedor` en el mismo
/// orden en que se insertan y las compras dependen de esos IDs.
///
/// Las filas sin teléfono, email o dirección dejan esas columnas en `NULL`.
/// El email de `Hermano de milio` se ajustó respecto al CSV
/// (`ejemplo611@ejemplo.com`) para no repetir el de `Cunado de milio`, ya que
/// la columna `email` es `UNIQUE`.
List<Map<String, dynamic>> proveedoresIniciales() {
  return [
    for (final fila in _filasProveedoresCsv)
      {
        'nombre': fila.nombre,
        if (fila.telefono != null) 'telefono': fila.telefono,
        if (fila.email != null) 'email': fila.email,
        if (fila.direccion != null) 'direccion': fila.direccion,
      },
  ];
}

/// Una fila del CSV ya normalizada al esquema de la tabla `Proveedor`.
class _FilaProveedorCsv {
  final String nombre;
  final String? telefono;
  final String? email;
  final String? direccion;

  const _FilaProveedorCsv(
    this.nombre, {
    this.telefono,
    this.email,
    this.direccion,
  });
}

const List<_FilaProveedorCsv> _filasProveedoresCsv = [
  _FilaProveedorCsv(
    'Fernando/Armando',
    telefono: '1234567890',
    email: 'ejemplo0@ejemplo.com',
  ),
  _FilaProveedorCsv(
    'Miliano',
    telefono: '1234567891',
    email: 'ejemplo1@ejemplo.com',
    direccion: 'Tepec',
  ),
  _FilaProveedorCsv(
    'Merma',
    telefono: '1234567892',
    email: 'ejemplo2@ejemplo.com',
  ),
  _FilaProveedorCsv(
    'John Doe',
    telefono: '1234567893',
    email: 'ejemplo3@ejemplo.com',
  ),
  _FilaProveedorCsv(
    'Vicente',
    telefono: '1234567894',
    email: 'ejemplo4@ejemplo.com',
  ),
  _FilaProveedorCsv(
    'Bolas Zacoalco',
    telefono: '1234567895',
    email: 'ejemplo5@ejemplo.com',
  ),
  _FilaProveedorCsv(
    'Padre Don Cegas',
    telefono: '1234567896',
    email: 'ejemplo6@ejemplo.com',
  ),
  _FilaProveedorCsv(
    'Valdivia',
    telefono: '1234567897',
    email: 'ejemplo7@ejemplo.com',
  ),
  _FilaProveedorCsv(
    'Tecnologia de empaques flexibles',
    telefono: '1234567898',
    email: 'ejemplo8@ejemplo.com',
  ),
  _FilaProveedorCsv(
    'Gas',
    telefono: '1234567899',
    email: 'ejemplo9@ejemplo.com',
  ),
  _FilaProveedorCsv(
    'Llamas',
    telefono: '1234567900',
    email: 'ejemplo10@ejemplo.com',
  ),
  _FilaProveedorCsv(
    'Cafiver',
    telefono: '1234567901',
    email: 'ejemplo11@ejemplo.com',
  ),
  _FilaProveedorCsv(
    'Gerardo',
    telefono: '1234567902',
    email: 'ejemplo12@ejemplo.com',
  ),
  _FilaProveedorCsv(
    'Nando',
    telefono: '1234567903',
    email: 'ejemplo13@ejemplo.com',
  ),
  _FilaProveedorCsv(
    'Ramiro',
    telefono: '1234567904',
    email: 'ejemplo14@ejemplo.com',
  ),
  _FilaProveedorCsv(
    'Adrian',
    telefono: '1234567905',
    email: 'ejemplo15@ejemplo.com',
  ),
  _FilaProveedorCsv(
    'MercadoLibre',
    telefono: '1234567906',
    email: 'ejemplo16@ejemplo.com',
  ),
  _FilaProveedorCsv(
    'Etiquetas Sayula',
    telefono: '1234567907',
    email: 'ejemplo17@ejemplo.com',
  ),
  _FilaProveedorCsv(
    'Cartero',
    telefono: '1234567908',
    email: 'ejemplo27@ejemplo.com',
  ),
  _FilaProveedorCsv(
    'Plasticos Mexico',
    telefono: '1234567909',
    email: 'ejemplo36@ejemplo.com',
  ),
  _FilaProveedorCsv(
    'Mamona cafecito',
    telefono: '1234567910',
    email: 'ejemplo45@ejemplo.com',
  ),
  _FilaProveedorCsv(
    'Javier Ochoa',
    telefono: '1234567911',
    email: 'ejemplo53@ejemplo.com',
  ),
  _FilaProveedorCsv(
    'Hermano de milio',
    telefono: '1234567912',
    email: 'ejemplo61k1@ejemplo.com',
  ),
  _FilaProveedorCsv(
    'Fanta',
    telefono: '1234567913',
    email: 'ejemplo6s11@ejemplo.com',
  ),
  _FilaProveedorCsv(
    'Mercedes',
    telefono: '1234567914',
    email: 'easdjemplo611@ejemplo.com',
  ),
  _FilaProveedorCsv(
    'Senor troca',
    telefono: '1234567915',
    email: 'easjemplo611@ejemplo.com',
  ),
  _FilaProveedorCsv(
    'Cunado de milio',
    telefono: '1234567916',
    email: 'ejemplo611@ejemplo.com',
  ),
  _FilaProveedorCsv(
    'Peter',
    telefono: '1234567917',
    email: 'ejemplxzco611@ejemplo.com',
  ),
  _FilaProveedorCsv(
    'Senor Gabanzo',
    telefono: '1234567918',
    email: 'e123emplo611@ejemplo.com',
  ),
  _FilaProveedorCsv(
    'Cristian Tepec',
    telefono: '1234567919',
    email: 'easddjemplo611@ejemplo.com',
  ),
  _FilaProveedorCsv(
    'Omar',
    telefono: '1234567920',
    email: 'ejemasdasxplo611@ejemplo.com',
  ),
  _FilaProveedorCsv(
    'Sin techo',
    telefono: '1234567921',
    email: 'ejem123splo611@ejemplo.com',
  ),
  _FilaProveedorCsv(
    'tablitas',
    telefono: '1234567922',
    email: 'eje123amplo611@ejemplo.com',
  ),
  _FilaProveedorCsv(
    'Raul el chirul',
    telefono: '1234567923',
    email: 'ejemplo312s611@ejemplo.com',
  ),
  _FilaProveedorCsv('Joaquín Vázquez'),
  _FilaProveedorCsv('muchacho de Italika moto'),
  _FilaProveedorCsv('Jose ramon', direccion: 'tepec'),
  _FilaProveedorCsv('lucero'),
];
