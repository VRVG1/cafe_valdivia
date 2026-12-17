// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ajuste_inventario.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AjusteInventario _$AjusteInventarioFromJson(Map<String, dynamic> json) =>
    _AjusteInventario(
      id: (json['id_ajuste'] as num?)?.toInt(),
      idArticulo: (json['id_articulo'] as num).toInt(),
      tipo: $enumDecode(_$AjusteInventarioTipoEnumMap, json['tipo']),
      cantidad: (json['cantidad'] as num).toDouble(),
      stockAnterior: (json['stock_anterior'] as num).toDouble(),
      stockNuevo: (json['stock_nuevo'] as num).toDouble(),
      nota: json['nota'] as String?,
      fecha: DateTime.parse(json['fecha'] as String),
      activo: json['activo'] == null
          ? true
          : const IntToBoolConverter().fromJson(
              (json['activo'] as num).toInt(),
            ),
      deletedAt: json['deleted_at'] == null
          ? null
          : DateTime.parse(json['deleted_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$AjusteInventarioToJson(_AjusteInventario instance) =>
    <String, dynamic>{
      'id_ajuste': instance.id,
      'id_articulo': instance.idArticulo,
      'tipo': _$AjusteInventarioTipoEnumMap[instance.tipo]!,
      'cantidad': instance.cantidad,
      'stock_anterior': instance.stockAnterior,
      'stock_nuevo': instance.stockNuevo,
      'nota': instance.nota,
      'fecha': instance.fecha.toIso8601String(),
      'activo': const IntToBoolConverter().toJson(instance.activo),
      'deleted_at': instance.deletedAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };

const _$AjusteInventarioTipoEnumMap = {
  AjusteInventarioTipo.merma: 'MERMA',
  AjusteInventarioTipo.consumoInterno: 'CONSUMO_INTERNO',
  AjusteInventarioTipo.conteoFisico: 'CONTEO_FISICO',
};
