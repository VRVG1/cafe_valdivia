// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'detalle_venta.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DetalleVenta {

@JsonKey(name: 'id_detalle_venta') int? get id;@JsonKey(name: 'id_venta') int get idVenta;@JsonKey(name: 'id_articulo') int get idArticulo; double get cantidad;@JsonKey(name: 'precio_unitario_venta') double get precioUnitarioVenta;/// Costo unitario del artículo al momento de la venta.
///
/// Es null en ventas anteriores a la migración v21; en ese caso la vista
/// de rentabilidad usa el `costo_unitario` actual del artículo.
@JsonKey(name: 'costo_unitario_venta') double? get costoUnitarioVenta; bool get activo;@JsonKey(name: 'deleted_at') DateTime? get deletedAt;@JsonKey(name: 'updated_at') DateTime? get updatedAt;
/// Create a copy of DetalleVenta
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DetalleVentaCopyWith<DetalleVenta> get copyWith => _$DetalleVentaCopyWithImpl<DetalleVenta>(this as DetalleVenta, _$identity);

  /// Serializes this DetalleVenta to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DetalleVenta;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DetalleVenta&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.idVenta, _this.idVenta) || other.idVenta == _this.idVenta)&&(identical(other.idArticulo, _this.idArticulo) || other.idArticulo == _this.idArticulo)&&(identical(other.cantidad, _this.cantidad) || other.cantidad == _this.cantidad)&&(identical(other.precioUnitarioVenta, _this.precioUnitarioVenta) || other.precioUnitarioVenta == _this.precioUnitarioVenta)&&(identical(other.costoUnitarioVenta, _this.costoUnitarioVenta) || other.costoUnitarioVenta == _this.costoUnitarioVenta)&&(identical(other.activo, _this.activo) || other.activo == _this.activo)&&(identical(other.deletedAt, _this.deletedAt) || other.deletedAt == _this.deletedAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DetalleVenta;
  return Object.hash(runtimeType,_this.id,_this.idVenta,_this.idArticulo,_this.cantidad,_this.precioUnitarioVenta,_this.costoUnitarioVenta,_this.activo,_this.deletedAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as DetalleVenta;
  return 'DetalleVenta(id: ${_this.id}, idVenta: ${_this.idVenta}, idArticulo: ${_this.idArticulo}, cantidad: ${_this.cantidad}, precioUnitarioVenta: ${_this.precioUnitarioVenta}, costoUnitarioVenta: ${_this.costoUnitarioVenta}, activo: ${_this.activo}, deletedAt: ${_this.deletedAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $DetalleVentaCopyWith<$Res>  {
  factory $DetalleVentaCopyWith(DetalleVenta value, $Res Function(DetalleVenta) _then) = _$DetalleVentaCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id_detalle_venta') int? id,@JsonKey(name: 'id_venta') int idVenta,@JsonKey(name: 'id_articulo') int idArticulo, double cantidad,@JsonKey(name: 'precio_unitario_venta') double precioUnitarioVenta,@JsonKey(name: 'costo_unitario_venta') double? costoUnitarioVenta, bool activo,@JsonKey(name: 'deleted_at') DateTime? deletedAt,@JsonKey(name: 'updated_at') DateTime? updatedAt
});




}
/// @nodoc
class _$DetalleVentaCopyWithImpl<$Res>
    implements $DetalleVentaCopyWith<$Res> {
  _$DetalleVentaCopyWithImpl(this._self, this._then);

  final DetalleVenta _self;
  final $Res Function(DetalleVenta) _then;

/// Create a copy of DetalleVenta
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? idVenta = null,Object? idArticulo = null,Object? cantidad = null,Object? precioUnitarioVenta = null,Object? costoUnitarioVenta = freezed,Object? activo = null,Object? deletedAt = freezed,Object? updatedAt = freezed,}) {
  return _then(DetalleVenta(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,idVenta: null == idVenta ? _self.idVenta : idVenta // ignore: cast_nullable_to_non_nullable
as int,idArticulo: null == idArticulo ? _self.idArticulo : idArticulo // ignore: cast_nullable_to_non_nullable
as int,cantidad: null == cantidad ? _self.cantidad : cantidad // ignore: cast_nullable_to_non_nullable
as double,precioUnitarioVenta: null == precioUnitarioVenta ? _self.precioUnitarioVenta : precioUnitarioVenta // ignore: cast_nullable_to_non_nullable
as double,costoUnitarioVenta: freezed == costoUnitarioVenta ? _self.costoUnitarioVenta : costoUnitarioVenta // ignore: cast_nullable_to_non_nullable
as double?,activo: null == activo ? _self.activo : activo // ignore: cast_nullable_to_non_nullable
as bool,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [DetalleVenta].
extension DetalleVentaPatterns on DetalleVenta {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DetalleVenta value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DetalleVenta() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DetalleVenta value)  $default,){
final _that = this;
switch (_that) {
case _DetalleVenta():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DetalleVenta value)?  $default,){
final _that = this;
switch (_that) {
case _DetalleVenta() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id_detalle_venta')  int? id, @JsonKey(name: 'id_venta')  int idVenta, @JsonKey(name: 'id_articulo')  int idArticulo,  double cantidad, @JsonKey(name: 'precio_unitario_venta')  double precioUnitarioVenta, @JsonKey(name: 'costo_unitario_venta')  double? costoUnitarioVenta,  bool activo, @JsonKey(name: 'deleted_at')  DateTime? deletedAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DetalleVenta() when $default != null:
return $default(_that.id,_that.idVenta,_that.idArticulo,_that.cantidad,_that.precioUnitarioVenta,_that.costoUnitarioVenta,_that.activo,_that.deletedAt,_that.updatedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id_detalle_venta')  int? id, @JsonKey(name: 'id_venta')  int idVenta, @JsonKey(name: 'id_articulo')  int idArticulo,  double cantidad, @JsonKey(name: 'precio_unitario_venta')  double precioUnitarioVenta, @JsonKey(name: 'costo_unitario_venta')  double? costoUnitarioVenta,  bool activo, @JsonKey(name: 'deleted_at')  DateTime? deletedAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _DetalleVenta():
return $default(_that.id,_that.idVenta,_that.idArticulo,_that.cantidad,_that.precioUnitarioVenta,_that.costoUnitarioVenta,_that.activo,_that.deletedAt,_that.updatedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id_detalle_venta')  int? id, @JsonKey(name: 'id_venta')  int idVenta, @JsonKey(name: 'id_articulo')  int idArticulo,  double cantidad, @JsonKey(name: 'precio_unitario_venta')  double precioUnitarioVenta, @JsonKey(name: 'costo_unitario_venta')  double? costoUnitarioVenta,  bool activo, @JsonKey(name: 'deleted_at')  DateTime? deletedAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _DetalleVenta() when $default != null:
return $default(_that.id,_that.idVenta,_that.idArticulo,_that.cantidad,_that.precioUnitarioVenta,_that.costoUnitarioVenta,_that.activo,_that.deletedAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DetalleVenta implements DetalleVenta {
  const _DetalleVenta({@JsonKey(name: 'id_detalle_venta') this.id, @JsonKey(name: 'id_venta') required this.idVenta, @JsonKey(name: 'id_articulo') required this.idArticulo, required this.cantidad, @JsonKey(name: 'precio_unitario_venta') required this.precioUnitarioVenta, @JsonKey(name: 'costo_unitario_venta') this.costoUnitarioVenta, this.activo = true, @JsonKey(name: 'deleted_at') this.deletedAt, @JsonKey(name: 'updated_at') this.updatedAt});
  factory _DetalleVenta.fromJson(Map<String, dynamic> json) => _$DetalleVentaFromJson(json);

@override@JsonKey(name: 'id_detalle_venta') final  int? id;
@override@JsonKey(name: 'id_venta') final  int idVenta;
@override@JsonKey(name: 'id_articulo') final  int idArticulo;
@override final  double cantidad;
@override@JsonKey(name: 'precio_unitario_venta') final  double precioUnitarioVenta;
/// Costo unitario del artículo al momento de la venta.
///
/// Es null en ventas anteriores a la migración v21; en ese caso la vista
/// de rentabilidad usa el `costo_unitario` actual del artículo.
@override@JsonKey(name: 'costo_unitario_venta') final  double? costoUnitarioVenta;
@override@JsonKey() final  bool activo;
@override@JsonKey(name: 'deleted_at') final  DateTime? deletedAt;
@override@JsonKey(name: 'updated_at') final  DateTime? updatedAt;

/// Create a copy of DetalleVenta
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DetalleVentaCopyWith<_DetalleVenta> get copyWith => __$DetalleVentaCopyWithImpl<_DetalleVenta>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DetalleVentaToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DetalleVenta&&(identical(other.id, id) || other.id == id)&&(identical(other.idVenta, idVenta) || other.idVenta == idVenta)&&(identical(other.idArticulo, idArticulo) || other.idArticulo == idArticulo)&&(identical(other.cantidad, cantidad) || other.cantidad == cantidad)&&(identical(other.precioUnitarioVenta, precioUnitarioVenta) || other.precioUnitarioVenta == precioUnitarioVenta)&&(identical(other.costoUnitarioVenta, costoUnitarioVenta) || other.costoUnitarioVenta == costoUnitarioVenta)&&(identical(other.activo, activo) || other.activo == activo)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,idVenta,idArticulo,cantidad,precioUnitarioVenta,costoUnitarioVenta,activo,deletedAt,updatedAt);
}

@override
String toString() {
    return 'DetalleVenta(id: $id, idVenta: $idVenta, idArticulo: $idArticulo, cantidad: $cantidad, precioUnitarioVenta: $precioUnitarioVenta, costoUnitarioVenta: $costoUnitarioVenta, activo: $activo, deletedAt: $deletedAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$DetalleVentaCopyWith<$Res> implements $DetalleVentaCopyWith<$Res> {
  factory _$DetalleVentaCopyWith(_DetalleVenta value, $Res Function(_DetalleVenta) _then) = __$DetalleVentaCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id_detalle_venta') int? id,@JsonKey(name: 'id_venta') int idVenta,@JsonKey(name: 'id_articulo') int idArticulo, double cantidad,@JsonKey(name: 'precio_unitario_venta') double precioUnitarioVenta,@JsonKey(name: 'costo_unitario_venta') double? costoUnitarioVenta, bool activo,@JsonKey(name: 'deleted_at') DateTime? deletedAt,@JsonKey(name: 'updated_at') DateTime? updatedAt
});




}
/// @nodoc
class __$DetalleVentaCopyWithImpl<$Res>
    implements _$DetalleVentaCopyWith<$Res> {
  __$DetalleVentaCopyWithImpl(this._self, this._then);

  final _DetalleVenta _self;
  final $Res Function(_DetalleVenta) _then;

/// Create a copy of DetalleVenta
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? idVenta = null,Object? idArticulo = null,Object? cantidad = null,Object? precioUnitarioVenta = null,Object? costoUnitarioVenta = freezed,Object? activo = null,Object? deletedAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_DetalleVenta(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,idVenta: null == idVenta ? _self.idVenta : idVenta // ignore: cast_nullable_to_non_nullable
as int,idArticulo: null == idArticulo ? _self.idArticulo : idArticulo // ignore: cast_nullable_to_non_nullable
as int,cantidad: null == cantidad ? _self.cantidad : cantidad // ignore: cast_nullable_to_non_nullable
as double,precioUnitarioVenta: null == precioUnitarioVenta ? _self.precioUnitarioVenta : precioUnitarioVenta // ignore: cast_nullable_to_non_nullable
as double,costoUnitarioVenta: freezed == costoUnitarioVenta ? _self.costoUnitarioVenta : costoUnitarioVenta // ignore: cast_nullable_to_non_nullable
as double?,activo: null == activo ? _self.activo : activo // ignore: cast_nullable_to_non_nullable
as bool,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
