import 'package:cafe_valdivia/core/models/rango_fechas.dart';
import 'package:intl/intl.dart';

/// Rangos de fecha usados por la vista de estadísticas del Home.
///
/// Las fechas se devuelven en `yyyy-MM-dd`, el formato que esperan los
/// providers y las vistas SQL de la aplicación.
class RangoFechasUtil {
  const RangoFechasUtil._();

  static final DateFormat _formato = DateFormat('yyyy-MM-dd');

  /// Rango que cubre el mes completo al que pertenece [fecha].
  static RangoFechas mes(DateTime fecha) {
    final inicio = DateTime(fecha.year, fecha.month, 1);
    // El día 0 del mes siguiente es el último día del mes actual.
    final fin = DateTime(fecha.year, fecha.month + 1, 0);
    return RangoFechas(_formato.format(inicio), _formato.format(fin));
  }

  /// Rango que cubre todo el año [anio].
  static RangoFechas anio(int anio) => RangoFechas(
    _formato.format(DateTime(anio, 1, 1)),
    _formato.format(DateTime(anio, 12, 31)),
  );

  /// Rango lo suficientemente amplio para incluir todos los movimientos.
  static const RangoFechas historico = RangoFechas('1900-01-01', '2999-12-31');
}
