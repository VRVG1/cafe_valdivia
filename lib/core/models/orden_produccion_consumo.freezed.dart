// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'orden_produccion_consumo.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrdenProduccionConsumo {

@JsonKey(name: 'id_consumo') int? get id;@JsonKey(name: 'id_orden_produccion') int get idOrdenProduccion;@JsonKey(name: 'id_articulo') int get idArticulo;@JsonKey(name: 'cantidad_usada') double get cantidadUsada;@JsonKey(name: 'costo_articulo_momento') double get costoArticuloMomento;@IntToBoolConverter() bool get activo;@JsonKey(name: 'deleted_at') DateTime? get deletedAt;@JsonKey(name: 'updated_at') DateTime? get updatedAt;
/// Create a copy of OrdenProduccionConsumo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrdenProduccionConsumoCopyWith<OrdenProduccionConsumo> get copyWith => _$OrdenProduccionConsumoCopyWithImpl<OrdenProduccionConsumo>(this as OrdenProduccionConsumo, _$identity);

  /// Serializes this OrdenProduccionConsumo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrdenProduccionConsumo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrdenProduccionConsumo&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.idOrdenProduccion, _this.idOrdenProduccion) || other.idOrdenProduccion == _this.idOrdenProduccion)&&(identical(other.idArticulo, _this.idArticulo) || other.idArticulo == _this.idArticulo)&&(identical(other.cantidadUsada, _this.cantidadUsada) || other.cantidadUsada == _this.cantidadUsada)&&(identical(other.costoArticuloMomento, _this.costoArticuloMomento) || other.costoArticuloMomento == _this.costoArticuloMomento)&&(identical(other.activo, _this.activo) || other.activo == _this.activo)&&(identical(other.deletedAt, _this.deletedAt) || other.deletedAt == _this.deletedAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrdenProduccionConsumo;
  return Object.hash(runtimeType,_this.id,_this.idOrdenProduccion,_this.idArticulo,_this.cantidadUsada,_this.costoArticuloMomento,_this.activo,_this.deletedAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as OrdenProduccionConsumo;
  return 'OrdenProduccionConsumo(id: ${_this.id}, idOrdenProduccion: ${_this.idOrdenProduccion}, idArticulo: ${_this.idArticulo}, cantidadUsada: ${_this.cantidadUsada}, costoArticuloMomento: ${_this.costoArticuloMomento}, activo: ${_this.activo}, deletedAt: ${_this.deletedAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $OrdenProduccionConsumoCopyWith<$Res>  {
  factory $OrdenProduccionConsumoCopyWith(OrdenProduccionConsumo value, $Res Function(OrdenProduccionConsumo) _then) = _$OrdenProduccionConsumoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id_consumo') int? id,@JsonKey(name: 'id_orden_produccion') int idOrdenProduccion,@JsonKey(name: 'id_articulo') int idArticulo,@JsonKey(name: 'cantidad_usada') double cantidadUsada,@JsonKey(name: 'costo_articulo_momento') double costoArticuloMomento,@IntToBoolConverter() bool activo,@JsonKey(name: 'deleted_at') DateTime? deletedAt,@JsonKey(name: 'updated_at') DateTime? updatedAt
});




}
/// @nodoc
class _$OrdenProduccionConsumoCopyWithImpl<$Res>
    implements $OrdenProduccionConsumoCopyWith<$Res> {
  _$OrdenProduccionConsumoCopyWithImpl(this._self, this._then);

  final OrdenProduccionConsumo _self;
  final $Res Function(OrdenProduccionConsumo) _then;

/// Create a copy of OrdenProduccionConsumo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? idOrdenProduccion = null,Object? idArticulo = null,Object? cantidadUsada = null,Object? costoArticuloMomento = null,Object? activo = null,Object? deletedAt = freezed,Object? updatedAt = freezed,}) {
  return _then(OrdenProduccionConsumo(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,idOrdenProduccion: null == idOrdenProduccion ? _self.idOrdenProduccion : idOrdenProduccion // ignore: cast_nullable_to_non_nullable
as int,idArticulo: null == idArticulo ? _self.idArticulo : idArticulo // ignore: cast_nullable_to_non_nullable
as int,cantidadUsada: null == cantidadUsada ? _self.cantidadUsada : cantidadUsada // ignore: cast_nullable_to_non_nullable
as double,costoArticuloMomento: null == costoArticuloMomento ? _self.costoArticuloMomento : costoArticuloMomento // ignore: cast_nullable_to_non_nullable
as double,activo: null == activo ? _self.activo : activo // ignore: cast_nullable_to_non_nullable
as bool,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrdenProduccionConsumo].
extension OrdenProduccionConsumoPatterns on OrdenProduccionConsumo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrdenProduccionConsumo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrdenProduccionConsumo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrdenProduccionConsumo value)  $default,){
final _that = this;
switch (_that) {
case _OrdenProduccionConsumo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrdenProduccionConsumo value)?  $default,){
final _that = this;
switch (_that) {
case _OrdenProduccionConsumo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id_consumo')  int? id, @JsonKey(name: 'id_orden_produccion')  int idOrdenProduccion, @JsonKey(name: 'id_articulo')  int idArticulo, @JsonKey(name: 'cantidad_usada')  double cantidadUsada, @JsonKey(name: 'costo_articulo_momento')  double costoArticuloMomento, @IntToBoolConverter()  bool activo, @JsonKey(name: 'deleted_at')  DateTime? deletedAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrdenProduccionConsumo() when $default != null:
return $default(_that.id,_that.idOrdenProduccion,_that.idArticulo,_that.cantidadUsada,_that.costoArticuloMomento,_that.activo,_that.deletedAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id_consumo')  int? id, @JsonKey(name: 'id_orden_produccion')  int idOrdenProduccion, @JsonKey(name: 'id_articulo')  int idArticulo, @JsonKey(name: 'cantidad_usada')  double cantidadUsada, @JsonKey(name: 'costo_articulo_momento')  double costoArticuloMomento, @IntToBoolConverter()  bool activo, @JsonKey(name: 'deleted_at')  DateTime? deletedAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _OrdenProduccionConsumo():
return $default(_that.id,_that.idOrdenProduccion,_that.idArticulo,_that.cantidadUsada,_that.costoArticuloMomento,_that.activo,_that.deletedAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id_consumo')  int? id, @JsonKey(name: 'id_orden_produccion')  int idOrdenProduccion, @JsonKey(name: 'id_articulo')  int idArticulo, @JsonKey(name: 'cantidad_usada')  double cantidadUsada, @JsonKey(name: 'costo_articulo_momento')  double costoArticuloMomento, @IntToBoolConverter()  bool activo, @JsonKey(name: 'deleted_at')  DateTime? deletedAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _OrdenProduccionConsumo() when $default != null:
return $default(_that.id,_that.idOrdenProduccion,_that.idArticulo,_that.cantidadUsada,_that.costoArticuloMomento,_that.activo,_that.deletedAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrdenProduccionConsumo implements OrdenProduccionConsumo {
  const _OrdenProduccionConsumo({@JsonKey(name: 'id_consumo') this.id, @JsonKey(name: 'id_orden_produccion') required this.idOrdenProduccion, @JsonKey(name: 'id_articulo') required this.idArticulo, @JsonKey(name: 'cantidad_usada') required this.cantidadUsada, @JsonKey(name: 'costo_articulo_momento') required this.costoArticuloMomento, @IntToBoolConverter() this.activo = true, @JsonKey(name: 'deleted_at') this.deletedAt, @JsonKey(name: 'updated_at') this.updatedAt});
  factory _OrdenProduccionConsumo.fromJson(Map<String, dynamic> json) => _$OrdenProduccionConsumoFromJson(json);

@override@JsonKey(name: 'id_consumo') final  int? id;
@override@JsonKey(name: 'id_orden_produccion') final  int idOrdenProduccion;
@override@JsonKey(name: 'id_articulo') final  int idArticulo;
@override@JsonKey(name: 'cantidad_usada') final  double cantidadUsada;
@override@JsonKey(name: 'costo_articulo_momento') final  double costoArticuloMomento;
@override@JsonKey()@IntToBoolConverter() final  bool activo;
@override@JsonKey(name: 'deleted_at') final  DateTime? deletedAt;
@override@JsonKey(name: 'updated_at') final  DateTime? updatedAt;

/// Create a copy of OrdenProduccionConsumo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrdenProduccionConsumoCopyWith<_OrdenProduccionConsumo> get copyWith => __$OrdenProduccionConsumoCopyWithImpl<_OrdenProduccionConsumo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrdenProduccionConsumoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrdenProduccionConsumo&&(identical(other.id, id) || other.id == id)&&(identical(other.idOrdenProduccion, idOrdenProduccion) || other.idOrdenProduccion == idOrdenProduccion)&&(identical(other.idArticulo, idArticulo) || other.idArticulo == idArticulo)&&(identical(other.cantidadUsada, cantidadUsada) || other.cantidadUsada == cantidadUsada)&&(identical(other.costoArticuloMomento, costoArticuloMomento) || other.costoArticuloMomento == costoArticuloMomento)&&(identical(other.activo, activo) || other.activo == activo)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,idOrdenProduccion,idArticulo,cantidadUsada,costoArticuloMomento,activo,deletedAt,updatedAt);
}

@override
String toString() {
    return 'OrdenProduccionConsumo(id: $id, idOrdenProduccion: $idOrdenProduccion, idArticulo: $idArticulo, cantidadUsada: $cantidadUsada, costoArticuloMomento: $costoArticuloMomento, activo: $activo, deletedAt: $deletedAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$OrdenProduccionConsumoCopyWith<$Res> implements $OrdenProduccionConsumoCopyWith<$Res> {
  factory _$OrdenProduccionConsumoCopyWith(_OrdenProduccionConsumo value, $Res Function(_OrdenProduccionConsumo) _then) = __$OrdenProduccionConsumoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id_consumo') int? id,@JsonKey(name: 'id_orden_produccion') int idOrdenProduccion,@JsonKey(name: 'id_articulo') int idArticulo,@JsonKey(name: 'cantidad_usada') double cantidadUsada,@JsonKey(name: 'costo_articulo_momento') double costoArticuloMomento,@IntToBoolConverter() bool activo,@JsonKey(name: 'deleted_at') DateTime? deletedAt,@JsonKey(name: 'updated_at') DateTime? updatedAt
});




}
/// @nodoc
class __$OrdenProduccionConsumoCopyWithImpl<$Res>
    implements _$OrdenProduccionConsumoCopyWith<$Res> {
  __$OrdenProduccionConsumoCopyWithImpl(this._self, this._then);

  final _OrdenProduccionConsumo _self;
  final $Res Function(_OrdenProduccionConsumo) _then;

/// Create a copy of OrdenProduccionConsumo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? idOrdenProduccion = null,Object? idArticulo = null,Object? cantidadUsada = null,Object? costoArticuloMomento = null,Object? activo = null,Object? deletedAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_OrdenProduccionConsumo(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,idOrdenProduccion: null == idOrdenProduccion ? _self.idOrdenProduccion : idOrdenProduccion // ignore: cast_nullable_to_non_nullable
as int,idArticulo: null == idArticulo ? _self.idArticulo : idArticulo // ignore: cast_nullable_to_non_nullable
as int,cantidadUsada: null == cantidadUsada ? _self.cantidadUsada : cantidadUsada // ignore: cast_nullable_to_non_nullable
as double,costoArticuloMomento: null == costoArticuloMomento ? _self.costoArticuloMomento : costoArticuloMomento // ignore: cast_nullable_to_non_nullable
as double,activo: null == activo ? _self.activo : activo // ignore: cast_nullable_to_non_nullable
as bool,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
