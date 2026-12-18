// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ajuste_inventario.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AjusteInventario {

@JsonKey(name: 'id_ajuste') int? get id;@JsonKey(name: 'id_articulo') int get idArticulo; AjusteInventarioTipo get tipo; double get cantidad;@JsonKey(name: 'stock_anterior') double get stockAnterior;@JsonKey(name: 'stock_nuevo') double get stockNuevo; String? get nota; DateTime get fecha;@IntToBoolConverter() bool get activo;@JsonKey(name: 'deleted_at') DateTime? get deletedAt;@JsonKey(name: 'updated_at') DateTime? get updatedAt;
/// Create a copy of AjusteInventario
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AjusteInventarioCopyWith<AjusteInventario> get copyWith => _$AjusteInventarioCopyWithImpl<AjusteInventario>(this as AjusteInventario, _$identity);

  /// Serializes this AjusteInventario to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AjusteInventario;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AjusteInventario&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.idArticulo, _this.idArticulo) || other.idArticulo == _this.idArticulo)&&(identical(other.tipo, _this.tipo) || other.tipo == _this.tipo)&&(identical(other.cantidad, _this.cantidad) || other.cantidad == _this.cantidad)&&(identical(other.stockAnterior, _this.stockAnterior) || other.stockAnterior == _this.stockAnterior)&&(identical(other.stockNuevo, _this.stockNuevo) || other.stockNuevo == _this.stockNuevo)&&(identical(other.nota, _this.nota) || other.nota == _this.nota)&&(identical(other.fecha, _this.fecha) || other.fecha == _this.fecha)&&(identical(other.activo, _this.activo) || other.activo == _this.activo)&&(identical(other.deletedAt, _this.deletedAt) || other.deletedAt == _this.deletedAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AjusteInventario;
  return Object.hash(runtimeType,_this.id,_this.idArticulo,_this.tipo,_this.cantidad,_this.stockAnterior,_this.stockNuevo,_this.nota,_this.fecha,_this.activo,_this.deletedAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as AjusteInventario;
  return 'AjusteInventario(id: ${_this.id}, idArticulo: ${_this.idArticulo}, tipo: ${_this.tipo}, cantidad: ${_this.cantidad}, stockAnterior: ${_this.stockAnterior}, stockNuevo: ${_this.stockNuevo}, nota: ${_this.nota}, fecha: ${_this.fecha}, activo: ${_this.activo}, deletedAt: ${_this.deletedAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $AjusteInventarioCopyWith<$Res>  {
  factory $AjusteInventarioCopyWith(AjusteInventario value, $Res Function(AjusteInventario) _then) = _$AjusteInventarioCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id_ajuste') int? id,@JsonKey(name: 'id_articulo') int idArticulo, AjusteInventarioTipo tipo, double cantidad,@JsonKey(name: 'stock_anterior') double stockAnterior,@JsonKey(name: 'stock_nuevo') double stockNuevo, String? nota, DateTime fecha,@IntToBoolConverter() bool activo,@JsonKey(name: 'deleted_at') DateTime? deletedAt,@JsonKey(name: 'updated_at') DateTime? updatedAt
});




}
/// @nodoc
class _$AjusteInventarioCopyWithImpl<$Res>
    implements $AjusteInventarioCopyWith<$Res> {
  _$AjusteInventarioCopyWithImpl(this._self, this._then);

  final AjusteInventario _self;
  final $Res Function(AjusteInventario) _then;

/// Create a copy of AjusteInventario
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? idArticulo = null,Object? tipo = null,Object? cantidad = null,Object? stockAnterior = null,Object? stockNuevo = null,Object? nota = freezed,Object? fecha = null,Object? activo = null,Object? deletedAt = freezed,Object? updatedAt = freezed,}) {
  return _then(AjusteInventario(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,idArticulo: null == idArticulo ? _self.idArticulo : idArticulo // ignore: cast_nullable_to_non_nullable
as int,tipo: null == tipo ? _self.tipo : tipo // ignore: cast_nullable_to_non_nullable
as AjusteInventarioTipo,cantidad: null == cantidad ? _self.cantidad : cantidad // ignore: cast_nullable_to_non_nullable
as double,stockAnterior: null == stockAnterior ? _self.stockAnterior : stockAnterior // ignore: cast_nullable_to_non_nullable
as double,stockNuevo: null == stockNuevo ? _self.stockNuevo : stockNuevo // ignore: cast_nullable_to_non_nullable
as double,nota: freezed == nota ? _self.nota : nota // ignore: cast_nullable_to_non_nullable
as String?,fecha: null == fecha ? _self.fecha : fecha // ignore: cast_nullable_to_non_nullable
as DateTime,activo: null == activo ? _self.activo : activo // ignore: cast_nullable_to_non_nullable
as bool,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [AjusteInventario].
extension AjusteInventarioPatterns on AjusteInventario {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AjusteInventario value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AjusteInventario() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AjusteInventario value)  $default,){
final _that = this;
switch (_that) {
case _AjusteInventario():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AjusteInventario value)?  $default,){
final _that = this;
switch (_that) {
case _AjusteInventario() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id_ajuste')  int? id, @JsonKey(name: 'id_articulo')  int idArticulo,  AjusteInventarioTipo tipo,  double cantidad, @JsonKey(name: 'stock_anterior')  double stockAnterior, @JsonKey(name: 'stock_nuevo')  double stockNuevo,  String? nota,  DateTime fecha, @IntToBoolConverter()  bool activo, @JsonKey(name: 'deleted_at')  DateTime? deletedAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AjusteInventario() when $default != null:
return $default(_that.id,_that.idArticulo,_that.tipo,_that.cantidad,_that.stockAnterior,_that.stockNuevo,_that.nota,_that.fecha,_that.activo,_that.deletedAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id_ajuste')  int? id, @JsonKey(name: 'id_articulo')  int idArticulo,  AjusteInventarioTipo tipo,  double cantidad, @JsonKey(name: 'stock_anterior')  double stockAnterior, @JsonKey(name: 'stock_nuevo')  double stockNuevo,  String? nota,  DateTime fecha, @IntToBoolConverter()  bool activo, @JsonKey(name: 'deleted_at')  DateTime? deletedAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _AjusteInventario():
return $default(_that.id,_that.idArticulo,_that.tipo,_that.cantidad,_that.stockAnterior,_that.stockNuevo,_that.nota,_that.fecha,_that.activo,_that.deletedAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id_ajuste')  int? id, @JsonKey(name: 'id_articulo')  int idArticulo,  AjusteInventarioTipo tipo,  double cantidad, @JsonKey(name: 'stock_anterior')  double stockAnterior, @JsonKey(name: 'stock_nuevo')  double stockNuevo,  String? nota,  DateTime fecha, @IntToBoolConverter()  bool activo, @JsonKey(name: 'deleted_at')  DateTime? deletedAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _AjusteInventario() when $default != null:
return $default(_that.id,_that.idArticulo,_that.tipo,_that.cantidad,_that.stockAnterior,_that.stockNuevo,_that.nota,_that.fecha,_that.activo,_that.deletedAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AjusteInventario implements AjusteInventario {
  const _AjusteInventario({@JsonKey(name: 'id_ajuste') this.id, @JsonKey(name: 'id_articulo') required this.idArticulo, required this.tipo, required this.cantidad, @JsonKey(name: 'stock_anterior') required this.stockAnterior, @JsonKey(name: 'stock_nuevo') required this.stockNuevo, this.nota, required this.fecha, @IntToBoolConverter() this.activo = true, @JsonKey(name: 'deleted_at') this.deletedAt, @JsonKey(name: 'updated_at') this.updatedAt});
  factory _AjusteInventario.fromJson(Map<String, dynamic> json) => _$AjusteInventarioFromJson(json);

@override@JsonKey(name: 'id_ajuste') final  int? id;
@override@JsonKey(name: 'id_articulo') final  int idArticulo;
@override final  AjusteInventarioTipo tipo;
@override final  double cantidad;
@override@JsonKey(name: 'stock_anterior') final  double stockAnterior;
@override@JsonKey(name: 'stock_nuevo') final  double stockNuevo;
@override final  String? nota;
@override final  DateTime fecha;
@override@JsonKey()@IntToBoolConverter() final  bool activo;
@override@JsonKey(name: 'deleted_at') final  DateTime? deletedAt;
@override@JsonKey(name: 'updated_at') final  DateTime? updatedAt;

/// Create a copy of AjusteInventario
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AjusteInventarioCopyWith<_AjusteInventario> get copyWith => __$AjusteInventarioCopyWithImpl<_AjusteInventario>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AjusteInventarioToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AjusteInventario&&(identical(other.id, id) || other.id == id)&&(identical(other.idArticulo, idArticulo) || other.idArticulo == idArticulo)&&(identical(other.tipo, tipo) || other.tipo == tipo)&&(identical(other.cantidad, cantidad) || other.cantidad == cantidad)&&(identical(other.stockAnterior, stockAnterior) || other.stockAnterior == stockAnterior)&&(identical(other.stockNuevo, stockNuevo) || other.stockNuevo == stockNuevo)&&(identical(other.nota, nota) || other.nota == nota)&&(identical(other.fecha, fecha) || other.fecha == fecha)&&(identical(other.activo, activo) || other.activo == activo)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,idArticulo,tipo,cantidad,stockAnterior,stockNuevo,nota,fecha,activo,deletedAt,updatedAt);
}

@override
String toString() {
    return 'AjusteInventario(id: $id, idArticulo: $idArticulo, tipo: $tipo, cantidad: $cantidad, stockAnterior: $stockAnterior, stockNuevo: $stockNuevo, nota: $nota, fecha: $fecha, activo: $activo, deletedAt: $deletedAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$AjusteInventarioCopyWith<$Res> implements $AjusteInventarioCopyWith<$Res> {
  factory _$AjusteInventarioCopyWith(_AjusteInventario value, $Res Function(_AjusteInventario) _then) = __$AjusteInventarioCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id_ajuste') int? id,@JsonKey(name: 'id_articulo') int idArticulo, AjusteInventarioTipo tipo, double cantidad,@JsonKey(name: 'stock_anterior') double stockAnterior,@JsonKey(name: 'stock_nuevo') double stockNuevo, String? nota, DateTime fecha,@IntToBoolConverter() bool activo,@JsonKey(name: 'deleted_at') DateTime? deletedAt,@JsonKey(name: 'updated_at') DateTime? updatedAt
});




}
/// @nodoc
class __$AjusteInventarioCopyWithImpl<$Res>
    implements _$AjusteInventarioCopyWith<$Res> {
  __$AjusteInventarioCopyWithImpl(this._self, this._then);

  final _AjusteInventario _self;
  final $Res Function(_AjusteInventario) _then;

/// Create a copy of AjusteInventario
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? idArticulo = null,Object? tipo = null,Object? cantidad = null,Object? stockAnterior = null,Object? stockNuevo = null,Object? nota = freezed,Object? fecha = null,Object? activo = null,Object? deletedAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_AjusteInventario(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,idArticulo: null == idArticulo ? _self.idArticulo : idArticulo // ignore: cast_nullable_to_non_nullable
as int,tipo: null == tipo ? _self.tipo : tipo // ignore: cast_nullable_to_non_nullable
as AjusteInventarioTipo,cantidad: null == cantidad ? _self.cantidad : cantidad // ignore: cast_nullable_to_non_nullable
as double,stockAnterior: null == stockAnterior ? _self.stockAnterior : stockAnterior // ignore: cast_nullable_to_non_nullable
as double,stockNuevo: null == stockNuevo ? _self.stockNuevo : stockNuevo // ignore: cast_nullable_to_non_nullable
as double,nota: freezed == nota ? _self.nota : nota // ignore: cast_nullable_to_non_nullable
as String?,fecha: null == fecha ? _self.fecha : fecha // ignore: cast_nullable_to_non_nullable
as DateTime,activo: null == activo ? _self.activo : activo // ignore: cast_nullable_to_non_nullable
as bool,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
