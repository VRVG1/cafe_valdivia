/// Abono parcial registrado sobre una venta.
///
/// Clase simple (sin Freezed) para no tener que ejecutar `build_runner` en esta
/// mejora. La fecha guardada es la del abono, no la de la venta.
class AbonoVenta {
  const AbonoVenta({
    this.id,
    required this.idVenta,
    required this.monto,
    required this.fecha,
    this.nota,
    this.metodoPago = 'efectivo',
    this.idCuenta,
    this.activo = true,
    this.deletedAt,
    this.updatedAt,
  });

  final int? id;
  final int idVenta;
  final double monto;
  final DateTime fecha;
  final String? nota;

  /// `efectivo` o `digital`.
  final String metodoPago;

  /// Cuenta digital usada cuando [metodoPago] es `digital`.
  final int? idCuenta;
  final bool activo;
  final DateTime? deletedAt;
  final DateTime? updatedAt;

  factory AbonoVenta.fromJson(Map<String, dynamic> json) {
    return AbonoVenta(
      id: _aInt(json['id_abono']),
      idVenta: _aInt(json['id_venta']),
      monto: _aDouble(json['monto']),
      fecha: _aFecha(json['fecha']) ?? DateTime.now(),
      nota: json['nota']?.toString(),
      metodoPago: (json['metodo_pago']?.toString().isNotEmpty ?? false)
          ? json['metodo_pago'].toString()
          : 'efectivo',
      idCuenta: json['id_cuenta'] == null ? null : _aInt(json['id_cuenta']),
      activo: _aBool(json['activo']),
      deletedAt: _aFecha(json['deleted_at']),
      updatedAt: _aFecha(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id_abono': id,
    'id_venta': idVenta,
    'monto': monto,
    'fecha': fecha.toIso8601String(),
    'nota': nota,
    'metodo_pago': metodoPago,
    'id_cuenta': idCuenta,
    'activo': activo ? 1 : 0,
    'deleted_at': deletedAt?.toIso8601String(),
    'updated_at': updatedAt?.toIso8601String(),
  };

  static int _aInt(dynamic valor) {
    if (valor is num) return valor.toInt();
    return int.tryParse(valor?.toString() ?? '') ?? 0;
  }

  static double _aDouble(dynamic valor) {
    if (valor is num) return valor.toDouble();
    return double.tryParse(valor?.toString() ?? '') ?? 0;
  }

  static bool _aBool(dynamic valor) {
    if (valor is bool) return valor;
    if (valor is num) return valor == 1;
    return valor?.toString() == '1';
  }

  static DateTime? _aFecha(dynamic valor) {
    if (valor == null) return null;
    if (valor is DateTime) return valor;
    return DateTime.tryParse(valor.toString());
  }
}
