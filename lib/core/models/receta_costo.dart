import 'package:freezed_annotation/freezed_annotation.dart';

part 'receta_costo.freezed.dart';
part 'receta_costo.g.dart';

/// Una línea del desglose de costos de una receta.
///
/// Se lee desde la vista `v_recetas_detalle`, que calcula el costo de cada
/// componente con el `costo_unitario` actual del insumo y el total de la
/// receta. El costo por unidad producida se obtiene dividiendo el total entre
/// la cantidad base de la receta.
@freezed
abstract class RecetaCosto with _$RecetaCosto {
  const factory RecetaCosto({
    @JsonKey(name: 'id_receta') required int idReceta,
    @JsonKey(name: 'nombre_receta') required String nombreReceta,
    @JsonKey(name: 'cantidad_base') required double cantidadBase,
    @JsonKey(name: 'producto_final') required String productoFinal,
    @JsonKey(name: 'id_producto_final') required int idProductoFinal,
    required String componente,
    @JsonKey(name: 'id_componente') required int idComponente,
    @JsonKey(name: 'cantidad_necesaria') required double cantidadNecesaria,
    @JsonKey(name: 'unidad_componente') required String unidadComponente,
    @JsonKey(name: 'costo_unitario_actual') required double costoUnitarioActual,
    @JsonKey(name: 'costo_componente') required double costoComponente,
    @JsonKey(name: 'costo_total_receta_estimado')
    required double costoTotalRecetaEstimado,
  }) = _RecetaCosto;

  factory RecetaCosto.fromJson(Map<String, dynamic> json) =>
      _$RecetaCostoFromJson(json);
}
