// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'receta_costo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RecetaCosto _$RecetaCostoFromJson(Map<String, dynamic> json) => _RecetaCosto(
  idReceta: (json['id_receta'] as num).toInt(),
  nombreReceta: json['nombre_receta'] as String,
  cantidadBase: (json['cantidad_base'] as num).toDouble(),
  productoFinal: json['producto_final'] as String,
  idProductoFinal: (json['id_producto_final'] as num).toInt(),
  componente: json['componente'] as String,
  idComponente: (json['id_componente'] as num).toInt(),
  cantidadNecesaria: (json['cantidad_necesaria'] as num).toDouble(),
  unidadComponente: json['unidad_componente'] as String,
  costoUnitarioActual: (json['costo_unitario_actual'] as num).toDouble(),
  costoComponente: (json['costo_componente'] as num).toDouble(),
  costoTotalRecetaEstimado: (json['costo_total_receta_estimado'] as num)
      .toDouble(),
);

Map<String, dynamic> _$RecetaCostoToJson(_RecetaCosto instance) =>
    <String, dynamic>{
      'id_receta': instance.idReceta,
      'nombre_receta': instance.nombreReceta,
      'cantidad_base': instance.cantidadBase,
      'producto_final': instance.productoFinal,
      'id_producto_final': instance.idProductoFinal,
      'componente': instance.componente,
      'id_componente': instance.idComponente,
      'cantidad_necesaria': instance.cantidadNecesaria,
      'unidad_componente': instance.unidadComponente,
      'costo_unitario_actual': instance.costoUnitarioActual,
      'costo_componente': instance.costoComponente,
      'costo_total_receta_estimado': instance.costoTotalRecetaEstimado,
    };
