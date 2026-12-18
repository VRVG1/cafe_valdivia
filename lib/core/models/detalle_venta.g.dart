// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'detalle_venta.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DetalleVenta _$DetalleVentaFromJson(Map<String, dynamic> json) =>
    _DetalleVenta(
      id: (json['id_detalle_venta'] as num?)?.toInt(),
      idVenta: (json['id_venta'] as num).toInt(),
      idArticulo: (json['id_articulo'] as num).toInt(),
      cantidad: (json['cantidad'] as num).toDouble(),
      precioUnitarioVenta: (json['precio_unitario_venta'] as num).toDouble(),
      costoUnitarioVenta: (json['costo_unitario_venta'] as num?)?.toDouble(),
      activo: json['activo'] as bool? ?? true,
      deletedAt: json['deleted_at'] == null
          ? null
          : DateTime.parse(json['deleted_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$DetalleVentaToJson(_DetalleVenta instance) =>
    <String, dynamic>{
      'id_detalle_venta': instance.id,
      'id_venta': instance.idVenta,
      'id_articulo': instance.idArticulo,
      'cantidad': instance.cantidad,
      'precio_unitario_venta': instance.precioUnitarioVenta,
      'costo_unitario_venta': instance.costoUnitarioVenta,
      'activo': instance.activo,
      'deleted_at': instance.deletedAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };
