/// Tipos de cuenta digital que se pueden registrar en la caja.
enum TipoCuentaDigital {
  banco('banco', 'Banco'),
  tarjeta('tarjeta', 'Tarjeta'),
  billetera('billetera', 'Billetera digital'),
  otro('otro', 'Otro');

  const TipoCuentaDigital(this.value, this.etiqueta);

  /// Valor guardado en la base de datos.
  final String value;

  /// Texto que se muestra en la interfaz.
  final String etiqueta;

  factory TipoCuentaDigital.fromValue(String? value) {
    return TipoCuentaDigital.values.firstWhere(
      (tipo) => tipo.value == value,
      orElse: () => TipoCuentaDigital.otro,
    );
  }
}

/// Banco, tarjeta o billetera digital del negocio.
///
/// El catálogo es permanente, pero el saldo no vive aquí: cada cierre de caja
/// guarda el saldo que tenía la cuenta ese día. Así editar una cuenta hoy no
/// cambia los cierres anteriores.
class CuentaDigital {
  const CuentaDigital({
    this.id,
    required this.nombre,
    this.tipo = TipoCuentaDigital.banco,
    this.activo = true,
    this.deletedAt,
    this.updatedAt,
  });

  final int? id;
  final String nombre;
  final TipoCuentaDigital tipo;
  final bool activo;
  final DateTime? deletedAt;
  final DateTime? updatedAt;

  CuentaDigital copyWith({
    int? id,
    String? nombre,
    TipoCuentaDigital? tipo,
    bool? activo,
    DateTime? deletedAt,
    DateTime? updatedAt,
  }) {
    return CuentaDigital(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      tipo: tipo ?? this.tipo,
      activo: activo ?? this.activo,
      deletedAt: deletedAt ?? this.deletedAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  factory CuentaDigital.fromJson(Map<String, dynamic> json) {
    return CuentaDigital(
      id: _aInt(json['id_cuenta']),
      nombre: json['nombre']?.toString() ?? '',
      tipo: TipoCuentaDigital.fromValue(json['tipo']?.toString()),
      activo: _aBool(json['activo']),
      deletedAt: _aFecha(json['deleted_at']),
      updatedAt: _aFecha(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id_cuenta': id,
    'nombre': nombre.trim(),
    'tipo': tipo.value,
    'activo': activo ? 1 : 0,
    'deleted_at': deletedAt?.toIso8601String(),
    'updated_at': updatedAt?.toIso8601String(),
  };

  static int? _aInt(dynamic valor) {
    if (valor is num) return valor.toInt();
    return int.tryParse(valor?.toString() ?? '');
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
