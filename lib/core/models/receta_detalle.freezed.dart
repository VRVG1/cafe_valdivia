// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'receta_detalle.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RecetaDetalle {

@JsonKey(name: 'id_receta_detalle') int? get id;@JsonKey(name: 'id_receta') int get idReceta;@JsonKey(name: 'id_articulo_componente') int get idArticulo; double get cantidad;@JsonKey(name: 'id_unidad') int get idUnidad;@IntToBoolConverter() bool get activo;@JsonKey(name: 'deleted_at') DateTime? get deletedAt;@JsonKey(name: 'updated_at') DateTime? get updatedAt;
/// Create a copy of RecetaDetalle
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecetaDetalleCopyWith<RecetaDetalle> get copyWith => _$RecetaDetalleCopyWithImpl<RecetaDetalle>(this as RecetaDetalle, _$identity);

  /// Serializes this RecetaDetalle to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecetaDetalle;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecetaDetalle&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.idReceta, _this.idReceta) || other.idReceta == _this.idReceta)&&(identical(other.idArticulo, _this.idArticulo) || other.idArticulo == _this.idArticulo)&&(identical(other.cantidad, _this.cantidad) || other.cantidad == _this.cantidad)&&(identical(other.idUnidad, _this.idUnidad) || other.idUnidad == _this.idUnidad)&&(identical(other.activo, _this.activo) || other.activo == _this.activo)&&(identical(other.deletedAt, _this.deletedAt) || other.deletedAt == _this.deletedAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecetaDetalle;
  return Object.hash(runtimeType,_this.id,_this.idReceta,_this.idArticulo,_this.cantidad,_this.idUnidad,_this.activo,_this.deletedAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as RecetaDetalle;
  return 'RecetaDetalle(id: ${_this.id}, idReceta: ${_this.idReceta}, idArticulo: ${_this.idArticulo}, cantidad: ${_this.cantidad}, idUnidad: ${_this.idUnidad}, activo: ${_this.activo}, deletedAt: ${_this.deletedAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $RecetaDetalleCopyWith<$Res>  {
  factory $RecetaDetalleCopyWith(RecetaDetalle value, $Res Function(RecetaDetalle) _then) = _$RecetaDetalleCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id_receta_detalle') int? id,@JsonKey(name: 'id_receta') int idReceta,@JsonKey(name: 'id_articulo_componente') int idArticulo, double cantidad,@JsonKey(name: 'id_unidad') int idUnidad,@IntToBoolConverter() bool activo,@JsonKey(name: 'deleted_at') DateTime? deletedAt,@JsonKey(name: 'updated_at') DateTime? updatedAt
});




}
/// @nodoc
class _$RecetaDetalleCopyWithImpl<$Res>
    implements $RecetaDetalleCopyWith<$Res> {
  _$RecetaDetalleCopyWithImpl(this._self, this._then);

  final RecetaDetalle _self;
  final $Res Function(RecetaDetalle) _then;

/// Create a copy of RecetaDetalle
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? idReceta = null,Object? idArticulo = null,Object? cantidad = null,Object? idUnidad = null,Object? activo = null,Object? deletedAt = freezed,Object? updatedAt = freezed,}) {
  return _then(RecetaDetalle(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,idReceta: null == idReceta ? _self.idReceta : idReceta // ignore: cast_nullable_to_non_nullable
as int,idArticulo: null == idArticulo ? _self.idArticulo : idArticulo // ignore: cast_nullable_to_non_nullable
as int,cantidad: null == cantidad ? _self.cantidad : cantidad // ignore: cast_nullable_to_non_nullable
as double,idUnidad: null == idUnidad ? _self.idUnidad : idUnidad // ignore: cast_nullable_to_non_nullable
as int,activo: null == activo ? _self.activo : activo // ignore: cast_nullable_to_non_nullable
as bool,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [RecetaDetalle].
extension RecetaDetallePatterns on RecetaDetalle {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecetaDetalle value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecetaDetalle() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecetaDetalle value)  $default,){
final _that = this;
switch (_that) {
case _RecetaDetalle():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecetaDetalle value)?  $default,){
final _that = this;
switch (_that) {
case _RecetaDetalle() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id_receta_detalle')  int? id, @JsonKey(name: 'id_receta')  int idReceta, @JsonKey(name: 'id_articulo_componente')  int idArticulo,  double cantidad, @JsonKey(name: 'id_unidad')  int idUnidad, @IntToBoolConverter()  bool activo, @JsonKey(name: 'deleted_at')  DateTime? deletedAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecetaDetalle() when $default != null:
return $default(_that.id,_that.idReceta,_that.idArticulo,_that.cantidad,_that.idUnidad,_that.activo,_that.deletedAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id_receta_detalle')  int? id, @JsonKey(name: 'id_receta')  int idReceta, @JsonKey(name: 'id_articulo_componente')  int idArticulo,  double cantidad, @JsonKey(name: 'id_unidad')  int idUnidad, @IntToBoolConverter()  bool activo, @JsonKey(name: 'deleted_at')  DateTime? deletedAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _RecetaDetalle():
return $default(_that.id,_that.idReceta,_that.idArticulo,_that.cantidad,_that.idUnidad,_that.activo,_that.deletedAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id_receta_detalle')  int? id, @JsonKey(name: 'id_receta')  int idReceta, @JsonKey(name: 'id_articulo_componente')  int idArticulo,  double cantidad, @JsonKey(name: 'id_unidad')  int idUnidad, @IntToBoolConverter()  bool activo, @JsonKey(name: 'deleted_at')  DateTime? deletedAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _RecetaDetalle() when $default != null:
return $default(_that.id,_that.idReceta,_that.idArticulo,_that.cantidad,_that.idUnidad,_that.activo,_that.deletedAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RecetaDetalle implements RecetaDetalle {
  const _RecetaDetalle({@JsonKey(name: 'id_receta_detalle') this.id, @JsonKey(name: 'id_receta') required this.idReceta, @JsonKey(name: 'id_articulo_componente') required this.idArticulo, required this.cantidad, @JsonKey(name: 'id_unidad') required this.idUnidad, @IntToBoolConverter() this.activo = true, @JsonKey(name: 'deleted_at') this.deletedAt, @JsonKey(name: 'updated_at') this.updatedAt});
  factory _RecetaDetalle.fromJson(Map<String, dynamic> json) => _$RecetaDetalleFromJson(json);

@override@JsonKey(name: 'id_receta_detalle') final  int? id;
@override@JsonKey(name: 'id_receta') final  int idReceta;
@override@JsonKey(name: 'id_articulo_componente') final  int idArticulo;
@override final  double cantidad;
@override@JsonKey(name: 'id_unidad') final  int idUnidad;
@override@JsonKey()@IntToBoolConverter() final  bool activo;
@override@JsonKey(name: 'deleted_at') final  DateTime? deletedAt;
@override@JsonKey(name: 'updated_at') final  DateTime? updatedAt;

/// Create a copy of RecetaDetalle
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecetaDetalleCopyWith<_RecetaDetalle> get copyWith => __$RecetaDetalleCopyWithImpl<_RecetaDetalle>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecetaDetalleToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecetaDetalle&&(identical(other.id, id) || other.id == id)&&(identical(other.idReceta, idReceta) || other.idReceta == idReceta)&&(identical(other.idArticulo, idArticulo) || other.idArticulo == idArticulo)&&(identical(other.cantidad, cantidad) || other.cantidad == cantidad)&&(identical(other.idUnidad, idUnidad) || other.idUnidad == idUnidad)&&(identical(other.activo, activo) || other.activo == activo)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,idReceta,idArticulo,cantidad,idUnidad,activo,deletedAt,updatedAt);
}

@override
String toString() {
    return 'RecetaDetalle(id: $id, idReceta: $idReceta, idArticulo: $idArticulo, cantidad: $cantidad, idUnidad: $idUnidad, activo: $activo, deletedAt: $deletedAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$RecetaDetalleCopyWith<$Res> implements $RecetaDetalleCopyWith<$Res> {
  factory _$RecetaDetalleCopyWith(_RecetaDetalle value, $Res Function(_RecetaDetalle) _then) = __$RecetaDetalleCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id_receta_detalle') int? id,@JsonKey(name: 'id_receta') int idReceta,@JsonKey(name: 'id_articulo_componente') int idArticulo, double cantidad,@JsonKey(name: 'id_unidad') int idUnidad,@IntToBoolConverter() bool activo,@JsonKey(name: 'deleted_at') DateTime? deletedAt,@JsonKey(name: 'updated_at') DateTime? updatedAt
});




}
/// @nodoc
class __$RecetaDetalleCopyWithImpl<$Res>
    implements _$RecetaDetalleCopyWith<$Res> {
  __$RecetaDetalleCopyWithImpl(this._self, this._then);

  final _RecetaDetalle _self;
  final $Res Function(_RecetaDetalle) _then;

/// Create a copy of RecetaDetalle
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? idReceta = null,Object? idArticulo = null,Object? cantidad = null,Object? idUnidad = null,Object? activo = null,Object? deletedAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_RecetaDetalle(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,idReceta: null == idReceta ? _self.idReceta : idReceta // ignore: cast_nullable_to_non_nullable
as int,idArticulo: null == idArticulo ? _self.idArticulo : idArticulo // ignore: cast_nullable_to_non_nullable
as int,cantidad: null == cantidad ? _self.cantidad : cantidad // ignore: cast_nullable_to_non_nullable
as double,idUnidad: null == idUnidad ? _self.idUnidad : idUnidad // ignore: cast_nullable_to_non_nullable
as int,activo: null == activo ? _self.activo : activo // ignore: cast_nullable_to_non_nullable
as bool,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
