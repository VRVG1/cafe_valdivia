/// Clientes iniciales usados por `seedDatabase`.
///
/// El nombre completo y el lugar provienen de `Cafe 2.0 - Clientes.csv`;
/// el teléfono y el email se conservan del seed anterior porque el CSV no los
/// incluye.
///
/// La tabla `Cliente` no tiene una columna para el lugar, así que:
/// - Si el nombre completo tiene varias palabras, la primera es el nombre y
///   el resto el apellido.
/// - Si solo hay una palabra (negocios o apodos), se usa el lugar como
///   apellido; si viene vacío o con `???`, se usa `Sin lugar`.
List<Map<String, dynamic>> clientesIniciales() {
  return [for (final fila in _filasClientesCsv) _construirCliente(fila)];
}

/// Índice de cada nombre completo original dentro de [clientesIniciales].
///
/// Las ventas iniciales usan el nombre completo tal como aparece en los CSV;
/// este mapa permite traducirlo al ID generado al insertar el cliente.
Map<String, int> clientesIndicePorNombreCompleto() {
  return {
    for (var i = 0; i < _filasClientesCsv.length; i++)
      _filasClientesCsv[i].nombreCompleto.trim(): i,
  };
}

Map<String, dynamic> _construirCliente(_FilaClienteCsv fila) {
  final partes = fila.nombreCompleto.trim().split(RegExp(r'\s+'));
  final nombre = _titulo(partes.first);
  final apellido = partes.length > 1
      ? _titulo(partes.skip(1).join(' '))
      : _apellidoDesdeLugar(fila.lugar);

  return {
    'nombre': nombre,
    'apellido': apellido,
    'telefono': fila.telefono,
    'email': fila.email,
  };
}

String _apellidoDesdeLugar(String? lugar) {
  final limpio = (lugar ?? '').trim();
  if (limpio.isEmpty || limpio == '???') return 'Sin lugar';
  return _titulo(limpio);
}

/// Capitaliza la primera letra de cada palabra sin tocar el resto.
String _titulo(String texto) {
  return texto
      .trim()
      .split(RegExp(r'\s+'))
      .map(
        (parte) =>
            parte.isEmpty ? parte : parte[0].toUpperCase() + parte.substring(1),
      )
      .join(' ');
}

/// Una fila del CSV con los datos de contacto usados por el seed.
class _FilaClienteCsv {
  final String nombreCompleto;
  final String? lugar;
  final String telefono;
  final String email;

  const _FilaClienteCsv(
    this.nombreCompleto,
    this.lugar,
    this.telefono,
    this.email,
  );
}

const List<_FilaClienteCsv> _filasClientesCsv = [
  _FilaClienteCsv(
    'Vicente Valdivia',
    'Amacueca',
    '3330000001',
    'vicente.valdivia@email.com',
  ),
  _FilaClienteCsv(
    'Rafael Valdivia',
    'Amacueca',
    '3330000002',
    'rafael.valdivia@email.com',
  ),
  _FilaClienteCsv(
    'Sofia Valdivia',
    'Amacueca',
    '3330000003',
    'sofia.valdivia@email.com',
  ),
  _FilaClienteCsv(
    'Veronica Valdivia',
    'Ciudad Guzman',
    '3330000004',
    'veronica.valdivia@email.com',
  ),
  _FilaClienteCsv(
    'Emmanuel Valdivia',
    'Ciudad Guzman',
    '3330000005',
    'emmanuel.valdivia@email.com',
  ),
  _FilaClienteCsv(
    'Veronica Gomez',
    '???',
    '3330000006',
    'veronica.gomez@email.com',
  ),
  _FilaClienteCsv(
    'Tienda Rolon',
    '???',
    '3330000007',
    'tienda.rolon@email.com',
  ),
  _FilaClienteCsv(
    'Restaurante Buen Sason',
    '???',
    '3330000008',
    'buensason@email.com',
  ),
  _FilaClienteCsv(
    'Guadalupana',
    'Sayula',
    '3330000009',
    'guadalupana@email.com',
  ),
  _FilaClienteCsv('San Bartolo', null, '3330000010', 'san.bartolo@email.com'),
  _FilaClienteCsv('Marcos', null, '3330000011', 'marcos@email.com'),
  _FilaClienteCsv(
    'Chava Alvarez',
    null,
    '3330000012',
    'chava.alvarez@email.com',
  ),
  _FilaClienteCsv(
    'Panaderia Tapalpa',
    'Tapalpa',
    '3330000013',
    'panaderia.tapalpa@email.com',
  ),
  _FilaClienteCsv('Rabago', 'Autlan', '3330000014', 'rabago@email.com'),
  _FilaClienteCsv(
    'Super Vicky',
    'Autlan',
    '3330000015',
    'super.vicky@email.com',
  ),
  _FilaClienteCsv('Tia Cruz', 'Autlan', '3330000016', 'tia.cruz@email.com'),
  _FilaClienteCsv('Carmelilia', 'Autlan', '3330000017', 'carmelilia@email.com'),
  _FilaClienteCsv('Dulce', 'Ciudad Guzman', '3330000018', 'dulce@email.com'),
  _FilaClienteCsv(
    'Tienda esquina',
    'Ciudad Guzman',
    '3330000019',
    'tienda.esquina@email.com',
  ),
  _FilaClienteCsv(
    'Eriberto',
    'Ciudad Guzman',
    '3330000020',
    'eriberto@email.com',
  ),
  _FilaClienteCsv(
    'Luis Manuel',
    'Guadalajara',
    '3330000021',
    'luis.manuel@email.com',
  ),
  _FilaClienteCsv(
    'Cereales Zacoalco',
    'Zacoalco',
    '3330000022',
    'cereales.zacoalco@email.com',
  ),
  _FilaClienteCsv(
    'Micheladas',
    'Tapalpa',
    '3330000023',
    'micheladas@email.com',
  ),
  _FilaClienteCsv('Yoy', 'Piedra pesada', '3330000024', 'yoy@email.com'),
  _FilaClienteCsv(
    'Miguel algo',
    'Zacoalco',
    '3330000025',
    'miguel.algo@email.com',
  ),
  _FilaClienteCsv(
    'Senora chayo',
    'Ciudad guzman',
    '3330000026',
    'senora.chayo@email.com',
  ),
  _FilaClienteCsv('Alonso', 'Autlan', '3330000027', 'alonso@email.com'),
  _FilaClienteCsv('Pedro', 'Ciudad guzman', '3330000028', 'pedro@email.com'),
  _FilaClienteCsv('Paco', 'Amacueca', '3330000029', 'paco@email.com'),
  _FilaClienteCsv('Diana rey', '???', '3330000030', 'diana.rey@email.com'),
  _FilaClienteCsv(
    'Victor Valdivia',
    'Amacueca',
    '3330000777',
    'victorvaldivia@email.com',
  ),
  _FilaClienteCsv(
    'mayordomía',
    'ciudad Guzmán',
    '3332200777',
    'mayordomiaGuzman@email.com',
  ),
];
