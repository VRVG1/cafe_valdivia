import 'package:freezed_annotation/freezed_annotation.dart';
part 'detalle_venta.freezed.dart';
part 'detalle_venta.g.dart';

@freezed
abstract class DetalleVenta with _$DetalleVenta {
  const factory DetalleVenta({
    @JsonKey(name: 'id_detalle_venta') int? id,
    @JsonKey(name: 'id_venta') required int idVenta,
    @JsonKey(name: 'id_articulo') required int idArticulo,
    required double cantidad,
    @JsonKey(name: 'precio_unitario_venta') required double precioUnitarioVenta,

    /// Costo unitario del artículo al momento de la venta.
    ///
    /// Es null en ventas anteriores a la migración v21; en ese caso la vista
    /// de rentabilidad usa el `costo_unitario` actual del artículo.
    @JsonKey(name: 'costo_unitario_venta') double? costoUnitarioVenta,
    @Default(true) bool activo,
    @JsonKey(name: 'deleted_at') DateTime? deletedAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _DetalleVenta;

  factory DetalleVenta.fromJson(Map<String, dynamic> json) =>
      _$DetalleVentaFromJson(json);
}
