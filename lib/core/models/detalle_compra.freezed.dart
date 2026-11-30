// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'detalle_compra.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DetalleCompra {

@JsonKey(name: 'id_detalle_compra') int? get id;@JsonKey(name: 'id_compra') int get idCompra;@JsonKey(name: 'id_articulo') int get idArticulo; double get cantidad;@JsonKey(name: 'precio_unitario_compra') double get precioUnitarioCompra; bool get activo;@JsonKey(name: 'deleted_at') DateTime? get deletedAt;@JsonKey(name: 'updated_at') DateTime? get updatedAt;
/// Create a copy of DetalleCompra
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DetalleCompraCopyWith<DetalleCompra> get copyWith => _$DetalleCompraCopyWithImpl<DetalleCompra>(this as DetalleCompra, _$identity);

  /// Serializes this DetalleCompra to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DetalleCompra;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DetalleCompra&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.idCompra, _this.idCompra) || other.idCompra == _this.idCompra)&&(identical(other.idArticulo, _this.idArticulo) || other.idArticulo == _this.idArticulo)&&(identical(other.cantidad, _this.cantidad) || other.cantidad == _this.cantidad)&&(identical(other.precioUnitarioCompra, _this.precioUnitarioCompra) || other.precioUnitarioCompra == _this.precioUnitarioCompra)&&(identical(other.activo, _this.activo) || other.activo == _this.activo)&&(identical(other.deletedAt, _this.deletedAt) || other.deletedAt == _this.deletedAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DetalleCompra;
  return Object.hash(runtimeType,_this.id,_this.idCompra,_this.idArticulo,_this.cantidad,_this.precioUnitarioCompra,_this.activo,_this.deletedAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as DetalleCompra;
  return 'DetalleCompra(id: ${_this.id}, idCompra: ${_this.idCompra}, idArticulo: ${_this.idArticulo}, cantidad: ${_this.cantidad}, precioUnitarioCompra: ${_this.precioUnitarioCompra}, activo: ${_this.activo}, deletedAt: ${_this.deletedAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $DetalleCompraCopyWith<$Res>  {
  factory $DetalleCompraCopyWith(DetalleCompra value, $Res Function(DetalleCompra) _then) = _$DetalleCompraCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id_detalle_compra') int? id,@JsonKey(name: 'id_compra') int idCompra,@JsonKey(name: 'id_articulo') int idArticulo, double cantidad,@JsonKey(name: 'precio_unitario_compra') double precioUnitarioCompra, bool activo,@JsonKey(name: 'deleted_at') DateTime? deletedAt,@JsonKey(name: 'updated_at') DateTime? updatedAt
});




}
/// @nodoc
class _$DetalleCompraCopyWithImpl<$Res>
    implements $DetalleCompraCopyWith<$Res> {
  _$DetalleCompraCopyWithImpl(this._self, this._then);

  final DetalleCompra _self;
  final $Res Function(DetalleCompra) _then;

/// Create a copy of DetalleCompra
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? idCompra = null,Object? idArticulo = null,Object? cantidad = null,Object? precioUnitarioCompra = null,Object? activo = null,Object? deletedAt = freezed,Object? updatedAt = freezed,}) {
  return _then(DetalleCompra(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,idCompra: null == idCompra ? _self.idCompra : idCompra // ignore: cast_nullable_to_non_nullable
as int,idArticulo: null == idArticulo ? _self.idArticulo : idArticulo // ignore: cast_nullable_to_non_nullable
as int,cantidad: null == cantidad ? _self.cantidad : cantidad // ignore: cast_nullable_to_non_nullable
as double,precioUnitarioCompra: null == precioUnitarioCompra ? _self.precioUnitarioCompra : precioUnitarioCompra // ignore: cast_nullable_to_non_nullable
as double,activo: null == activo ? _self.activo : activo // ignore: cast_nullable_to_non_nullable
as bool,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [DetalleCompra].
extension DetalleCompraPatterns on DetalleCompra {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DetalleCompra value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DetalleCompra() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DetalleCompra value)  $default,){
final _that = this;
switch (_that) {
case _DetalleCompra():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DetalleCompra value)?  $default,){
final _that = this;
switch (_that) {
case _DetalleCompra() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id_detalle_compra')  int? id, @JsonKey(name: 'id_compra')  int idCompra, @JsonKey(name: 'id_articulo')  int idArticulo,  double cantidad, @JsonKey(name: 'precio_unitario_compra')  double precioUnitarioCompra,  bool activo, @JsonKey(name: 'deleted_at')  DateTime? deletedAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DetalleCompra() when $default != null:
return $default(_that.id,_that.idCompra,_that.idArticulo,_that.cantidad,_that.precioUnitarioCompra,_that.activo,_that.deletedAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id_detalle_compra')  int? id, @JsonKey(name: 'id_compra')  int idCompra, @JsonKey(name: 'id_articulo')  int idArticulo,  double cantidad, @JsonKey(name: 'precio_unitario_compra')  double precioUnitarioCompra,  bool activo, @JsonKey(name: 'deleted_at')  DateTime? deletedAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _DetalleCompra():
return $default(_that.id,_that.idCompra,_that.idArticulo,_that.cantidad,_that.precioUnitarioCompra,_that.activo,_that.deletedAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id_detalle_compra')  int? id, @JsonKey(name: 'id_compra')  int idCompra, @JsonKey(name: 'id_articulo')  int idArticulo,  double cantidad, @JsonKey(name: 'precio_unitario_compra')  double precioUnitarioCompra,  bool activo, @JsonKey(name: 'deleted_at')  DateTime? deletedAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _DetalleCompra() when $default != null:
return $default(_that.id,_that.idCompra,_that.idArticulo,_that.cantidad,_that.precioUnitarioCompra,_that.activo,_that.deletedAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DetalleCompra implements DetalleCompra {
  const _DetalleCompra({@JsonKey(name: 'id_detalle_compra') this.id, @JsonKey(name: 'id_compra') required this.idCompra, @JsonKey(name: 'id_articulo') required this.idArticulo, required this.cantidad, @JsonKey(name: 'precio_unitario_compra') required this.precioUnitarioCompra, this.activo = true, @JsonKey(name: 'deleted_at') this.deletedAt, @JsonKey(name: 'updated_at') this.updatedAt});
  factory _DetalleCompra.fromJson(Map<String, dynamic> json) => _$DetalleCompraFromJson(json);

@override@JsonKey(name: 'id_detalle_compra') final  int? id;
@override@JsonKey(name: 'id_compra') final  int idCompra;
@override@JsonKey(name: 'id_articulo') final  int idArticulo;
@override final  double cantidad;
@override@JsonKey(name: 'precio_unitario_compra') final  double precioUnitarioCompra;
@override@JsonKey() final  bool activo;
@override@JsonKey(name: 'deleted_at') final  DateTime? deletedAt;
@override@JsonKey(name: 'updated_at') final  DateTime? updatedAt;

/// Create a copy of DetalleCompra
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DetalleCompraCopyWith<_DetalleCompra> get copyWith => __$DetalleCompraCopyWithImpl<_DetalleCompra>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DetalleCompraToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DetalleCompra&&(identical(other.id, id) || other.id == id)&&(identical(other.idCompra, idCompra) || other.idCompra == idCompra)&&(identical(other.idArticulo, idArticulo) || other.idArticulo == idArticulo)&&(identical(other.cantidad, cantidad) || other.cantidad == cantidad)&&(identical(other.precioUnitarioCompra, precioUnitarioCompra) || other.precioUnitarioCompra == precioUnitarioCompra)&&(identical(other.activo, activo) || other.activo == activo)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,idCompra,idArticulo,cantidad,precioUnitarioCompra,activo,deletedAt,updatedAt);
}

@override
String toString() {
    return 'DetalleCompra(id: $id, idCompra: $idCompra, idArticulo: $idArticulo, cantidad: $cantidad, precioUnitarioCompra: $precioUnitarioCompra, activo: $activo, deletedAt: $deletedAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$DetalleCompraCopyWith<$Res> implements $DetalleCompraCopyWith<$Res> {
  factory _$DetalleCompraCopyWith(_DetalleCompra value, $Res Function(_DetalleCompra) _then) = __$DetalleCompraCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id_detalle_compra') int? id,@JsonKey(name: 'id_compra') int idCompra,@JsonKey(name: 'id_articulo') int idArticulo, double cantidad,@JsonKey(name: 'precio_unitario_compra') double precioUnitarioCompra, bool activo,@JsonKey(name: 'deleted_at') DateTime? deletedAt,@JsonKey(name: 'updated_at') DateTime? updatedAt
});




}
/// @nodoc
class __$DetalleCompraCopyWithImpl<$Res>
    implements _$DetalleCompraCopyWith<$Res> {
  __$DetalleCompraCopyWithImpl(this._self, this._then);

  final _DetalleCompra _self;
  final $Res Function(_DetalleCompra) _then;

/// Create a copy of DetalleCompra
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? idCompra = null,Object? idArticulo = null,Object? cantidad = null,Object? precioUnitarioCompra = null,Object? activo = null,Object? deletedAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_DetalleCompra(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,idCompra: null == idCompra ? _self.idCompra : idCompra // ignore: cast_nullable_to_non_nullable
as int,idArticulo: null == idArticulo ? _self.idArticulo : idArticulo // ignore: cast_nullable_to_non_nullable
as int,cantidad: null == cantidad ? _self.cantidad : cantidad // ignore: cast_nullable_to_non_nullable
as double,precioUnitarioCompra: null == precioUnitarioCompra ? _self.precioUnitarioCompra : precioUnitarioCompra // ignore: cast_nullable_to_non_nullable
as double,activo: null == activo ? _self.activo : activo // ignore: cast_nullable_to_non_nullable
as bool,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
