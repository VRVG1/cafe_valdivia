import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:cafe_valdivia/core/models/converters.dart';

part 'ajuste_inventario.freezed.dart';
part 'ajuste_inventario.g.dart';

/// Movimiento manual de inventario: merma, consumo interno o conteo físico.
///
/// [cantidad] se guarda como delta firmado: negativo cuando el ajuste quita
/// stock y positivo cuando lo suma. [stockAnterior] y [stockNuevo] permiten
/// reconstruir el historial sin depender de otros movimientos.
@freezed
abstract class AjusteInventario with _$AjusteInventario {
  const factory AjusteInventario({
    @JsonKey(name: 'id_ajuste') int? id,
    @JsonKey(name: 'id_articulo') required int idArticulo,
    required AjusteInventarioTipo tipo,
    required double cantidad,
    @JsonKey(name: 'stock_anterior') required double stockAnterior,
    @JsonKey(name: 'stock_nuevo') required double stockNuevo,
    String? nota,
    required DateTime fecha,
    @IntToBoolConverter() @Default(true) bool activo,
    @JsonKey(name: 'deleted_at') DateTime? deletedAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _AjusteInventario;

  factory AjusteInventario.fromJson(Map<String, dynamic> json) =>
      _$AjusteInventarioFromJson(json);
}

@JsonEnum()
enum AjusteInventarioTipo {
  @JsonValue('MERMA')
  merma('MERMA', 'Merma'),
  @JsonValue('CONSUMO_INTERNO')
  consumoInterno('CONSUMO_INTERNO', 'Consumo interno'),
  @JsonValue('CONTEO_FISICO')
  conteoFisico('CONTEO_FISICO', 'Conteo físico');

  final String value;
  final String displayName;

  const AjusteInventarioTipo(this.value, this.displayName);

  factory AjusteInventarioTipo.fromValue(String value) {
    return AjusteInventarioTipo.values.firstWhere(
      (tipo) => tipo.value == value,
      orElse: () =>
          throw ArgumentError('Tipo de ajuste de inventario desconocido: $value'),
    );
  }
}
