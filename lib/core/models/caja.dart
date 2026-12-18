/// Denominaciones de billetes y monedas que se cuentan en la caja.
///
/// Se mantiene el orden de mayor a menor para que la tabla sea fácil de leer.
const List<int> denominacionesCaja = [1000, 500, 200, 100, 50, 20, 10, 5, 2, 1];

/// Devuelve la fecha sin hora, que es la llave usada por los cierres de caja.
DateTime soloFecha(DateTime fecha) =>
    DateTime(fecha.year, fecha.month, fecha.day);

/// Formato `yyyy-MM-dd` con el que se guarda la fecha de un cierre.
String fechaCajaIso(DateTime fecha) {
  final dia = soloFecha(fecha);
  final mes = dia.month.toString().padLeft(2, '0');
  final anio = dia.year.toString().padLeft(4, '0');
  return '$anio-$mes-${dia.day.toString().padLeft(2, '0')}';
}

/// Valor contra el que se valida el dinero contado.
enum BaseValidacionCaja {
  /// Todas las ventas del día, aunque estén pendientes de pago.
  ventas('ventas', 'Ventas del día'),

  /// Abonos cobrados durante el día. Es lo que realmente entró a caja cuando
  /// existen ventas a crédito.
  cobros('cobros', 'Cobros del día');

  const BaseValidacionCaja(this.value, this.etiqueta);

  final String value;
  final String etiqueta;

  factory BaseValidacionCaja.fromValue(String? value) {
    return BaseValidacionCaja.values.firstWhere(
      (base) => base.value == value,
      orElse: () => BaseValidacionCaja.ventas,
    );
  }
}

/// Movimientos de efectivo que no provienen de una venta ni de un abono.
enum TipoMovimientoCaja {
  ingreso('ingreso', 'Ingreso'),
  retiro('retiro', 'Retiro'),
  gasto('gasto', 'Gasto');

  const TipoMovimientoCaja(this.value, this.etiqueta);

  final String value;
  final String etiqueta;

  factory TipoMovimientoCaja.fromValue(String? value) {
    return TipoMovimientoCaja.values.firstWhere(
      (tipo) => tipo.value == value,
      orElse: () => TipoMovimientoCaja.ingreso,
    );
  }
}

/// Ventas registradas en un día y abonos recibidos en ese mismo día.
///
/// Se usa como valor esperado contra el que se valida el conteo de caja.
class ResumenVentasDia {
  const ResumenVentasDia({
    this.numVentas = 0,
    this.totalVentas = 0,
    this.totalAbonos = 0,
    this.totalAbonosEfectivo = 0,
    this.totalAbonosDigital = 0,
  });

  final int numVentas;
  final double totalVentas;

  /// Abonos cobrados durante el día, sin importar la fecha de la venta.
  final double totalAbonos;

  /// Parte de los cobros recibidos en efectivo.
  final double totalAbonosEfectivo;

  /// Parte de los cobros recibidos en cuentas digitales.
  final double totalAbonosDigital;
}

/// Cierre de caja guardado para un día.
class Caja {
  const Caja({
    this.id,
    required this.fecha,
    this.totalVentas = 0,
    this.totalAbonos = 0,
    this.totalEfectivo = 0,
    this.totalDigital = 0,
    this.diferencia = 0,
    this.fondoInicial = 0,
    this.baseValidacion = BaseValidacionCaja.ventas,
    this.bloqueada = false,
    this.notas,
    this.motivoDiferencia,
    this.activo = true,
    this.deletedAt,
    this.updatedAt,
  });

  final int? id;
  final DateTime fecha;
  final double totalVentas;
  final double totalAbonos;
  final double totalEfectivo;
  final double totalDigital;
  final double diferencia;

  /// Efectivo con el que se abrió la caja antes de las ventas del día.
  final double fondoInicial;

  final BaseValidacionCaja baseValidacion;

  /// Un cierre guardado queda bloqueado para evitar ediciones accidentales.
  final bool bloqueada;

  final String? notas;

  /// Explicación cuando el conteo no coincide con lo esperado.
  final String? motivoDiferencia;
  final bool activo;
  final DateTime? deletedAt;
  final DateTime? updatedAt;

  double get totalContado => totalEfectivo + totalDigital;

  bool get cuadrada => diferencia.abs() < 0.005;

  factory Caja.fromJson(Map<String, dynamic> json) {
    return Caja(
      id: _aInt(json['id_caja']),
      fecha: _aFecha(json['fecha']) ?? DateTime.now(),
      totalVentas: _aDouble(json['total_ventas']),
      totalAbonos: _aDouble(json['total_abonos']),
      totalEfectivo: _aDouble(json['total_efectivo']),
      totalDigital: _aDouble(json['total_digital']),
      diferencia: _aDouble(json['diferencia']),
      fondoInicial: _aDouble(json['fondo_inicial']),
      baseValidacion: BaseValidacionCaja.fromValue(
        json['base_validacion']?.toString(),
      ),
      bloqueada: _aBool(json['bloqueada']),
      notas: json['notas']?.toString(),
      motivoDiferencia: json['motivo_diferencia']?.toString(),
      activo: _aBool(json['activo']),
      deletedAt: _aFecha(json['deleted_at']),
      updatedAt: _aFecha(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id_caja': id,
    'fecha': fechaCajaIso(fecha),
    'total_ventas': totalVentas,
    'total_abonos': totalAbonos,
    'total_efectivo': totalEfectivo,
    'total_digital': totalDigital,
    'diferencia': diferencia,
    'fondo_inicial': fondoInicial,
    'base_validacion': baseValidacion.value,
    'bloqueada': bloqueada ? 1 : 0,
    'notas': _textoONulo(notas),
    'motivo_diferencia': _textoONulo(motivoDiferencia),
    'activo': activo ? 1 : 0,
    'deleted_at': deletedAt?.toIso8601String(),
    'updated_at': updatedAt?.toIso8601String(),
  };
}

/// Cantidad contada de una denominación dentro de un cierre.
class CajaDenominacion {
  const CajaDenominacion({
    this.id,
    required this.idCaja,
    required this.denominacion,
    required this.cantidad,
    this.activo = true,
  });

  final int? id;
  final int idCaja;
  final int denominacion;
  final int cantidad;
  final bool activo;

  double get subtotal => (denominacion * cantidad).toDouble();

  factory CajaDenominacion.fromJson(Map<String, dynamic> json) {
    return CajaDenominacion(
      id: _aInt(json['id_caja_denominacion']),
      idCaja: _aInt(json['id_caja']) ?? 0,
      denominacion: _aInt(json['denominacion']) ?? 0,
      cantidad: _aInt(json['cantidad']) ?? 0,
      activo: _aBool(json['activo']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id_caja_denominacion': id,
    'id_caja': idCaja,
    'denominacion': denominacion,
    'cantidad': cantidad,
    'activo': activo ? 1 : 0,
  };
}

/// Saldo de una cuenta digital dentro de un cierre.
class CajaCuenta {
  const CajaCuenta({
    this.id,
    required this.idCaja,
    required this.idCuenta,
    required this.saldo,
    this.activo = true,
  });

  final int? id;
  final int idCaja;
  final int idCuenta;
  final double saldo;
  final bool activo;

  factory CajaCuenta.fromJson(Map<String, dynamic> json) {
    return CajaCuenta(
      id: _aInt(json['id_caja_cuenta']),
      idCaja: _aInt(json['id_caja']) ?? 0,
      idCuenta: _aInt(json['id_cuenta']) ?? 0,
      saldo: _aDouble(json['saldo']),
      activo: _aBool(json['activo']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id_caja_cuenta': id,
    'id_caja': idCaja,
    'id_cuenta': idCuenta,
    'saldo': saldo,
    'activo': activo ? 1 : 0,
  };
}

/// Movimiento de efectivo guardado dentro de un cierre.
class CajaMovimiento {
  const CajaMovimiento({
    this.id,
    required this.idCaja,
    required this.tipo,
    required this.monto,
    this.nota,
    this.activo = true,
    this.updatedAt,
  });

  final int? id;
  final int idCaja;
  final TipoMovimientoCaja tipo;
  final double monto;
  final String? nota;
  final bool activo;
  final DateTime? updatedAt;

  /// Signo con el que el movimiento afecta el efectivo esperado.
  double get impacto {
    return switch (tipo) {
      TipoMovimientoCaja.ingreso => monto,
      TipoMovimientoCaja.retiro || TipoMovimientoCaja.gasto => -monto,
    };
  }

  factory CajaMovimiento.fromJson(Map<String, dynamic> json) {
    return CajaMovimiento(
      id: _aInt(json['id_movimiento']),
      idCaja: _aInt(json['id_caja']) ?? 0,
      tipo: TipoMovimientoCaja.fromValue(json['tipo']?.toString()),
      monto: _aDouble(json['monto']),
      nota: json['nota']?.toString(),
      activo: _aBool(json['activo']),
      updatedAt: _aFecha(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id_movimiento': id,
    'id_caja': idCaja,
    'tipo': tipo.value,
    'monto': monto,
    'nota': _textoONulo(nota),
    'activo': activo ? 1 : 0,
    'updated_at': updatedAt?.toIso8601String(),
  };
}

/// Datos completos de la caja de un día: cabecera, denominaciones, cuentas y
/// movimientos de efectivo.
///
/// [caja] es `null` cuando todavía no se ha guardado un cierre para la fecha.
class CajaCompleta {
  const CajaCompleta({
    this.caja,
    this.cantidades = const {},
    this.saldosCuenta = const {},
    this.movimientos = const [],
  });

  final Caja? caja;
  final Map<int, int> cantidades;
  final Map<int, double> saldosCuenta;
  final List<CajaMovimiento> movimientos;

  double get totalEfectivo {
    return cantidades.entries.fold<double>(
      0,
      (total, entrada) => total + entrada.key * entrada.value,
    );
  }

  double get totalDigital {
    return saldosCuenta.values.fold<double>(0, (total, saldo) => total + saldo);
  }

  double get totalIngresos {
    return movimientos
        .where((movimiento) => movimiento.tipo == TipoMovimientoCaja.ingreso)
        .fold<double>(0, (total, movimiento) => total + movimiento.monto);
  }

  double get totalRetiros {
    return movimientos
        .where((movimiento) => movimiento.tipo == TipoMovimientoCaja.retiro)
        .fold<double>(0, (total, movimiento) => total + movimiento.monto);
  }

  double get totalGastos {
    return movimientos
        .where((movimiento) => movimiento.tipo == TipoMovimientoCaja.gasto)
        .fold<double>(0, (total, movimiento) => total + movimiento.monto);
  }

  double get totalMovimientos => totalIngresos - totalRetiros - totalGastos;
}

int? _aInt(dynamic valor) {
  if (valor is num) return valor.toInt();
  return int.tryParse(valor?.toString() ?? '');
}

double _aDouble(dynamic valor) {
  if (valor is num) return valor.toDouble();
  return double.tryParse(valor?.toString() ?? '') ?? 0;
}

bool _aBool(dynamic valor) {
  if (valor is bool) return valor;
  if (valor is num) return valor == 1;
  return valor?.toString() == '1';
}

DateTime? _aFecha(dynamic valor) {
  if (valor == null) return null;
  if (valor is DateTime) return valor;
  return DateTime.tryParse(valor.toString());
}

String? _textoONulo(String? valor) {
  final limpio = valor?.trim();
  return (limpio == null || limpio.isEmpty) ? null : limpio;
}
