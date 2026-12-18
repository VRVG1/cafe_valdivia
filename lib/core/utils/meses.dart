/// Nombres cortos de los meses, indexados por número de mes (1..12).
///
/// Única fuente de estas etiquetas: el repositorio de movimientos las usa para
/// completar los meses sin datos y para sobrescribir cualquier valor que
/// pudiera venir de la base de datos.
const List<String> nombresMesesCortos = [
  'Ene',
  'Feb',
  'Mar',
  'Abr',
  'May',
  'Jun',
  'Jul',
  'Ago',
  'Sep',
  'Oct',
  'Nov',
  'Dic',
];

/// Devuelve el nombre corto del mes [mes] (1 = enero, 12 = diciembre).
String nombreMesCorto(int mes) => nombresMesesCortos[mes - 1];
