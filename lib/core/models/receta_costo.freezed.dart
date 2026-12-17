// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'receta_costo.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RecetaCosto {

@JsonKey(name: 'id_receta') int get idReceta;@JsonKey(name: 'nombre_receta') String get nombreReceta;@JsonKey(name: 'cantidad_base') double get cantidadBase;@JsonKey(name: 'producto_final') String get productoFinal;@JsonKey(name: 'id_producto_final') int get idProductoFinal; String get componente;@JsonKey(name: 'id_componente') int get idComponente;@JsonKey(name: 'cantidad_necesaria') double get cantidadNecesaria;@JsonKey(name: 'unidad_componente') String get unidadComponente;@JsonKey(name: 'costo_unitario_actual') double get costoUnitarioActual;@JsonKey(name: 'costo_componente') double get costoComponente;@JsonKey(name: 'costo_total_receta_estimado') double get costoTotalRecetaEstimado;
/// Create a copy of RecetaCosto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecetaCostoCopyWith<RecetaCosto> get copyWith => _$RecetaCostoCopyWithImpl<RecetaCosto>(this as RecetaCosto, _$identity);

  /// Serializes this RecetaCosto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecetaCosto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecetaCosto&&(identical(other.idReceta, _this.idReceta) || other.idReceta == _this.idReceta)&&(identical(other.nombreReceta, _this.nombreReceta) || other.nombreReceta == _this.nombreReceta)&&(identical(other.cantidadBase, _this.cantidadBase) || other.cantidadBase == _this.cantidadBase)&&(identical(other.productoFinal, _this.productoFinal) || other.productoFinal == _this.productoFinal)&&(identical(other.idProductoFinal, _this.idProductoFinal) || other.idProductoFinal == _this.idProductoFinal)&&(identical(other.componente, _this.componente) || other.componente == _this.componente)&&(identical(other.idComponente, _this.idComponente) || other.idComponente == _this.idComponente)&&(identical(other.cantidadNecesaria, _this.cantidadNecesaria) || other.cantidadNecesaria == _this.cantidadNecesaria)&&(identical(other.unidadComponente, _this.unidadComponente) || other.unidadComponente == _this.unidadComponente)&&(identical(other.costoUnitarioActual, _this.costoUnitarioActual) || other.costoUnitarioActual == _this.costoUnitarioActual)&&(identical(other.costoComponente, _this.costoComponente) || other.costoComponente == _this.costoComponente)&&(identical(other.costoTotalRecetaEstimado, _this.costoTotalRecetaEstimado) || other.costoTotalRecetaEstimado == _this.costoTotalRecetaEstimado));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecetaCosto;
  return Object.hash(runtimeType,_this.idReceta,_this.nombreReceta,_this.cantidadBase,_this.productoFinal,_this.idProductoFinal,_this.componente,_this.idComponente,_this.cantidadNecesaria,_this.unidadComponente,_this.costoUnitarioActual,_this.costoComponente,_this.costoTotalRecetaEstimado);
}

@override
String toString() {
  final _this = this as RecetaCosto;
  return 'RecetaCosto(idReceta: ${_this.idReceta}, nombreReceta: ${_this.nombreReceta}, cantidadBase: ${_this.cantidadBase}, productoFinal: ${_this.productoFinal}, idProductoFinal: ${_this.idProductoFinal}, componente: ${_this.componente}, idComponente: ${_this.idComponente}, cantidadNecesaria: ${_this.cantidadNecesaria}, unidadComponente: ${_this.unidadComponente}, costoUnitarioActual: ${_this.costoUnitarioActual}, costoComponente: ${_this.costoComponente}, costoTotalRecetaEstimado: ${_this.costoTotalRecetaEstimado})';
}


}

/// @nodoc
abstract mixin class $RecetaCostoCopyWith<$Res>  {
  factory $RecetaCostoCopyWith(RecetaCosto value, $Res Function(RecetaCosto) _then) = _$RecetaCostoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id_receta') int idReceta,@JsonKey(name: 'nombre_receta') String nombreReceta,@JsonKey(name: 'cantidad_base') double cantidadBase,@JsonKey(name: 'producto_final') String productoFinal,@JsonKey(name: 'id_producto_final') int idProductoFinal, String componente,@JsonKey(name: 'id_componente') int idComponente,@JsonKey(name: 'cantidad_necesaria') double cantidadNecesaria,@JsonKey(name: 'unidad_componente') String unidadComponente,@JsonKey(name: 'costo_unitario_actual') double costoUnitarioActual,@JsonKey(name: 'costo_componente') double costoComponente,@JsonKey(name: 'costo_total_receta_estimado') double costoTotalRecetaEstimado
});




}
/// @nodoc
class _$RecetaCostoCopyWithImpl<$Res>
    implements $RecetaCostoCopyWith<$Res> {
  _$RecetaCostoCopyWithImpl(this._self, this._then);

  final RecetaCosto _self;
  final $Res Function(RecetaCosto) _then;

/// Create a copy of RecetaCosto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? idReceta = null,Object? nombreReceta = null,Object? cantidadBase = null,Object? productoFinal = null,Object? idProductoFinal = null,Object? componente = null,Object? idComponente = null,Object? cantidadNecesaria = null,Object? unidadComponente = null,Object? costoUnitarioActual = null,Object? costoComponente = null,Object? costoTotalRecetaEstimado = null,}) {
  return _then(RecetaCosto(
idReceta: null == idReceta ? _self.idReceta : idReceta // ignore: cast_nullable_to_non_nullable
as int,nombreReceta: null == nombreReceta ? _self.nombreReceta : nombreReceta // ignore: cast_nullable_to_non_nullable
as String,cantidadBase: null == cantidadBase ? _self.cantidadBase : cantidadBase // ignore: cast_nullable_to_non_nullable
as double,productoFinal: null == productoFinal ? _self.productoFinal : productoFinal // ignore: cast_nullable_to_non_nullable
as String,idProductoFinal: null == idProductoFinal ? _self.idProductoFinal : idProductoFinal // ignore: cast_nullable_to_non_nullable
as int,componente: null == componente ? _self.componente : componente // ignore: cast_nullable_to_non_nullable
as String,idComponente: null == idComponente ? _self.idComponente : idComponente // ignore: cast_nullable_to_non_nullable
as int,cantidadNecesaria: null == cantidadNecesaria ? _self.cantidadNecesaria : cantidadNecesaria // ignore: cast_nullable_to_non_nullable
as double,unidadComponente: null == unidadComponente ? _self.unidadComponente : unidadComponente // ignore: cast_nullable_to_non_nullable
as String,costoUnitarioActual: null == costoUnitarioActual ? _self.costoUnitarioActual : costoUnitarioActual // ignore: cast_nullable_to_non_nullable
as double,costoComponente: null == costoComponente ? _self.costoComponente : costoComponente // ignore: cast_nullable_to_non_nullable
as double,costoTotalRecetaEstimado: null == costoTotalRecetaEstimado ? _self.costoTotalRecetaEstimado : costoTotalRecetaEstimado // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [RecetaCosto].
extension RecetaCostoPatterns on RecetaCosto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecetaCosto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecetaCosto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecetaCosto value)  $default,){
final _that = this;
switch (_that) {
case _RecetaCosto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecetaCosto value)?  $default,){
final _that = this;
switch (_that) {
case _RecetaCosto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id_receta')  int idReceta, @JsonKey(name: 'nombre_receta')  String nombreReceta, @JsonKey(name: 'cantidad_base')  double cantidadBase, @JsonKey(name: 'producto_final')  String productoFinal, @JsonKey(name: 'id_producto_final')  int idProductoFinal,  String componente, @JsonKey(name: 'id_componente')  int idComponente, @JsonKey(name: 'cantidad_necesaria')  double cantidadNecesaria, @JsonKey(name: 'unidad_componente')  String unidadComponente, @JsonKey(name: 'costo_unitario_actual')  double costoUnitarioActual, @JsonKey(name: 'costo_componente')  double costoComponente, @JsonKey(name: 'costo_total_receta_estimado')  double costoTotalRecetaEstimado)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecetaCosto() when $default != null:
return $default(_that.idReceta,_that.nombreReceta,_that.cantidadBase,_that.productoFinal,_that.idProductoFinal,_that.componente,_that.idComponente,_that.cantidadNecesaria,_that.unidadComponente,_that.costoUnitarioActual,_that.costoComponente,_that.costoTotalRecetaEstimado);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id_receta')  int idReceta, @JsonKey(name: 'nombre_receta')  String nombreReceta, @JsonKey(name: 'cantidad_base')  double cantidadBase, @JsonKey(name: 'producto_final')  String productoFinal, @JsonKey(name: 'id_producto_final')  int idProductoFinal,  String componente, @JsonKey(name: 'id_componente')  int idComponente, @JsonKey(name: 'cantidad_necesaria')  double cantidadNecesaria, @JsonKey(name: 'unidad_componente')  String unidadComponente, @JsonKey(name: 'costo_unitario_actual')  double costoUnitarioActual, @JsonKey(name: 'costo_componente')  double costoComponente, @JsonKey(name: 'costo_total_receta_estimado')  double costoTotalRecetaEstimado)  $default,) {final _that = this;
switch (_that) {
case _RecetaCosto():
return $default(_that.idReceta,_that.nombreReceta,_that.cantidadBase,_that.productoFinal,_that.idProductoFinal,_that.componente,_that.idComponente,_that.cantidadNecesaria,_that.unidadComponente,_that.costoUnitarioActual,_that.costoComponente,_that.costoTotalRecetaEstimado);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id_receta')  int idReceta, @JsonKey(name: 'nombre_receta')  String nombreReceta, @JsonKey(name: 'cantidad_base')  double cantidadBase, @JsonKey(name: 'producto_final')  String productoFinal, @JsonKey(name: 'id_producto_final')  int idProductoFinal,  String componente, @JsonKey(name: 'id_componente')  int idComponente, @JsonKey(name: 'cantidad_necesaria')  double cantidadNecesaria, @JsonKey(name: 'unidad_componente')  String unidadComponente, @JsonKey(name: 'costo_unitario_actual')  double costoUnitarioActual, @JsonKey(name: 'costo_componente')  double costoComponente, @JsonKey(name: 'costo_total_receta_estimado')  double costoTotalRecetaEstimado)?  $default,) {final _that = this;
switch (_that) {
case _RecetaCosto() when $default != null:
return $default(_that.idReceta,_that.nombreReceta,_that.cantidadBase,_that.productoFinal,_that.idProductoFinal,_that.componente,_that.idComponente,_that.cantidadNecesaria,_that.unidadComponente,_that.costoUnitarioActual,_that.costoComponente,_that.costoTotalRecetaEstimado);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RecetaCosto implements RecetaCosto {
  const _RecetaCosto({@JsonKey(name: 'id_receta') required this.idReceta, @JsonKey(name: 'nombre_receta') required this.nombreReceta, @JsonKey(name: 'cantidad_base') required this.cantidadBase, @JsonKey(name: 'producto_final') required this.productoFinal, @JsonKey(name: 'id_producto_final') required this.idProductoFinal, required this.componente, @JsonKey(name: 'id_componente') required this.idComponente, @JsonKey(name: 'cantidad_necesaria') required this.cantidadNecesaria, @JsonKey(name: 'unidad_componente') required this.unidadComponente, @JsonKey(name: 'costo_unitario_actual') required this.costoUnitarioActual, @JsonKey(name: 'costo_componente') required this.costoComponente, @JsonKey(name: 'costo_total_receta_estimado') required this.costoTotalRecetaEstimado});
  factory _RecetaCosto.fromJson(Map<String, dynamic> json) => _$RecetaCostoFromJson(json);

@override@JsonKey(name: 'id_receta') final  int idReceta;
@override@JsonKey(name: 'nombre_receta') final  String nombreReceta;
@override@JsonKey(name: 'cantidad_base') final  double cantidadBase;
@override@JsonKey(name: 'producto_final') final  String productoFinal;
@override@JsonKey(name: 'id_producto_final') final  int idProductoFinal;
@override final  String componente;
@override@JsonKey(name: 'id_componente') final  int idComponente;
@override@JsonKey(name: 'cantidad_necesaria') final  double cantidadNecesaria;
@override@JsonKey(name: 'unidad_componente') final  String unidadComponente;
@override@JsonKey(name: 'costo_unitario_actual') final  double costoUnitarioActual;
@override@JsonKey(name: 'costo_componente') final  double costoComponente;
@override@JsonKey(name: 'costo_total_receta_estimado') final  double costoTotalRecetaEstimado;

/// Create a copy of RecetaCosto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecetaCostoCopyWith<_RecetaCosto> get copyWith => __$RecetaCostoCopyWithImpl<_RecetaCosto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecetaCostoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecetaCosto&&(identical(other.idReceta, idReceta) || other.idReceta == idReceta)&&(identical(other.nombreReceta, nombreReceta) || other.nombreReceta == nombreReceta)&&(identical(other.cantidadBase, cantidadBase) || other.cantidadBase == cantidadBase)&&(identical(other.productoFinal, productoFinal) || other.productoFinal == productoFinal)&&(identical(other.idProductoFinal, idProductoFinal) || other.idProductoFinal == idProductoFinal)&&(identical(other.componente, componente) || other.componente == componente)&&(identical(other.idComponente, idComponente) || other.idComponente == idComponente)&&(identical(other.cantidadNecesaria, cantidadNecesaria) || other.cantidadNecesaria == cantidadNecesaria)&&(identical(other.unidadComponente, unidadComponente) || other.unidadComponente == unidadComponente)&&(identical(other.costoUnitarioActual, costoUnitarioActual) || other.costoUnitarioActual == costoUnitarioActual)&&(identical(other.costoComponente, costoComponente) || other.costoComponente == costoComponente)&&(identical(other.costoTotalRecetaEstimado, costoTotalRecetaEstimado) || other.costoTotalRecetaEstimado == costoTotalRecetaEstimado));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,idReceta,nombreReceta,cantidadBase,productoFinal,idProductoFinal,componente,idComponente,cantidadNecesaria,unidadComponente,costoUnitarioActual,costoComponente,costoTotalRecetaEstimado);
}

@override
String toString() {
    return 'RecetaCosto(idReceta: $idReceta, nombreReceta: $nombreReceta, cantidadBase: $cantidadBase, productoFinal: $productoFinal, idProductoFinal: $idProductoFinal, componente: $componente, idComponente: $idComponente, cantidadNecesaria: $cantidadNecesaria, unidadComponente: $unidadComponente, costoUnitarioActual: $costoUnitarioActual, costoComponente: $costoComponente, costoTotalRecetaEstimado: $costoTotalRecetaEstimado)';
}


}

/// @nodoc
abstract mixin class _$RecetaCostoCopyWith<$Res> implements $RecetaCostoCopyWith<$Res> {
  factory _$RecetaCostoCopyWith(_RecetaCosto value, $Res Function(_RecetaCosto) _then) = __$RecetaCostoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id_receta') int idReceta,@JsonKey(name: 'nombre_receta') String nombreReceta,@JsonKey(name: 'cantidad_base') double cantidadBase,@JsonKey(name: 'producto_final') String productoFinal,@JsonKey(name: 'id_producto_final') int idProductoFinal, String componente,@JsonKey(name: 'id_componente') int idComponente,@JsonKey(name: 'cantidad_necesaria') double cantidadNecesaria,@JsonKey(name: 'unidad_componente') String unidadComponente,@JsonKey(name: 'costo_unitario_actual') double costoUnitarioActual,@JsonKey(name: 'costo_componente') double costoComponente,@JsonKey(name: 'costo_total_receta_estimado') double costoTotalRecetaEstimado
});




}
/// @nodoc
class __$RecetaCostoCopyWithImpl<$Res>
    implements _$RecetaCostoCopyWith<$Res> {
  __$RecetaCostoCopyWithImpl(this._self, this._then);

  final _RecetaCosto _self;
  final $Res Function(_RecetaCosto) _then;

/// Create a copy of RecetaCosto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? idReceta = null,Object? nombreReceta = null,Object? cantidadBase = null,Object? productoFinal = null,Object? idProductoFinal = null,Object? componente = null,Object? idComponente = null,Object? cantidadNecesaria = null,Object? unidadComponente = null,Object? costoUnitarioActual = null,Object? costoComponente = null,Object? costoTotalRecetaEstimado = null,}) {
  return _then(_RecetaCosto(
idReceta: null == idReceta ? _self.idReceta : idReceta // ignore: cast_nullable_to_non_nullable
as int,nombreReceta: null == nombreReceta ? _self.nombreReceta : nombreReceta // ignore: cast_nullable_to_non_nullable
as String,cantidadBase: null == cantidadBase ? _self.cantidadBase : cantidadBase // ignore: cast_nullable_to_non_nullable
as double,productoFinal: null == productoFinal ? _self.productoFinal : productoFinal // ignore: cast_nullable_to_non_nullable
as String,idProductoFinal: null == idProductoFinal ? _self.idProductoFinal : idProductoFinal // ignore: cast_nullable_to_non_nullable
as int,componente: null == componente ? _self.componente : componente // ignore: cast_nullable_to_non_nullable
as String,idComponente: null == idComponente ? _self.idComponente : idComponente // ignore: cast_nullable_to_non_nullable
as int,cantidadNecesaria: null == cantidadNecesaria ? _self.cantidadNecesaria : cantidadNecesaria // ignore: cast_nullable_to_non_nullable
as double,unidadComponente: null == unidadComponente ? _self.unidadComponente : unidadComponente // ignore: cast_nullable_to_non_nullable
as String,costoUnitarioActual: null == costoUnitarioActual ? _self.costoUnitarioActual : costoUnitarioActual // ignore: cast_nullable_to_non_nullable
as double,costoComponente: null == costoComponente ? _self.costoComponente : costoComponente // ignore: cast_nullable_to_non_nullable
as double,costoTotalRecetaEstimado: null == costoTotalRecetaEstimado ? _self.costoTotalRecetaEstimado : costoTotalRecetaEstimado // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
