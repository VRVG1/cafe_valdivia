// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'articulo.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Articulo {

@JsonKey(name: 'id_articulo') int? get id; String get nombre; String? get descripcion; ArticuloTipo get tipo;@JsonKey(name: 'id_unidad') int get idUnidad;@JsonKey(name: 'costo_unitario') double get costoUnitario;@JsonKey(name: 'precio_venta') double get precioVenta;@JsonKey(name: 'precio_distribuidor') double get precioDistribuidor; double get stock;@JsonKey(name: 'stock_minimo') double get stockMinimo;@IntToBoolConverter() bool get activo;@JsonKey(name: 'deleted_at') DateTime? get deletedAt;@JsonKey(name: 'updated_at') DateTime? get updatedAt;
/// Create a copy of Articulo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArticuloCopyWith<Articulo> get copyWith => _$ArticuloCopyWithImpl<Articulo>(this as Articulo, _$identity);

  /// Serializes this Articulo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Articulo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Articulo&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nombre, _this.nombre) || other.nombre == _this.nombre)&&(identical(other.descripcion, _this.descripcion) || other.descripcion == _this.descripcion)&&(identical(other.tipo, _this.tipo) || other.tipo == _this.tipo)&&(identical(other.idUnidad, _this.idUnidad) || other.idUnidad == _this.idUnidad)&&(identical(other.costoUnitario, _this.costoUnitario) || other.costoUnitario == _this.costoUnitario)&&(identical(other.precioVenta, _this.precioVenta) || other.precioVenta == _this.precioVenta)&&(identical(other.precioDistribuidor, _this.precioDistribuidor) || other.precioDistribuidor == _this.precioDistribuidor)&&(identical(other.stock, _this.stock) || other.stock == _this.stock)&&(identical(other.stockMinimo, _this.stockMinimo) || other.stockMinimo == _this.stockMinimo)&&(identical(other.activo, _this.activo) || other.activo == _this.activo)&&(identical(other.deletedAt, _this.deletedAt) || other.deletedAt == _this.deletedAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Articulo;
  return Object.hash(runtimeType,_this.id,_this.nombre,_this.descripcion,_this.tipo,_this.idUnidad,_this.costoUnitario,_this.precioVenta,_this.precioDistribuidor,_this.stock,_this.stockMinimo,_this.activo,_this.deletedAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as Articulo;
  return 'Articulo(id: ${_this.id}, nombre: ${_this.nombre}, descripcion: ${_this.descripcion}, tipo: ${_this.tipo}, idUnidad: ${_this.idUnidad}, costoUnitario: ${_this.costoUnitario}, precioVenta: ${_this.precioVenta}, precioDistribuidor: ${_this.precioDistribuidor}, stock: ${_this.stock}, stockMinimo: ${_this.stockMinimo}, activo: ${_this.activo}, deletedAt: ${_this.deletedAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $ArticuloCopyWith<$Res>  {
  factory $ArticuloCopyWith(Articulo value, $Res Function(Articulo) _then) = _$ArticuloCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id_articulo') int? id, String nombre, String? descripcion, ArticuloTipo tipo,@JsonKey(name: 'id_unidad') int idUnidad,@JsonKey(name: 'costo_unitario') double costoUnitario,@JsonKey(name: 'precio_venta') double precioVenta,@JsonKey(name: 'precio_distribuidor') double precioDistribuidor, double stock,@JsonKey(name: 'stock_minimo') double stockMinimo,@IntToBoolConverter() bool activo,@JsonKey(name: 'deleted_at') DateTime? deletedAt,@JsonKey(name: 'updated_at') DateTime? updatedAt
});




}
/// @nodoc
class _$ArticuloCopyWithImpl<$Res>
    implements $ArticuloCopyWith<$Res> {
  _$ArticuloCopyWithImpl(this._self, this._then);

  final Articulo _self;
  final $Res Function(Articulo) _then;

/// Create a copy of Articulo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? nombre = null,Object? descripcion = freezed,Object? tipo = null,Object? idUnidad = null,Object? costoUnitario = null,Object? precioVenta = null,Object? precioDistribuidor = null,Object? stock = null,Object? stockMinimo = null,Object? activo = null,Object? deletedAt = freezed,Object? updatedAt = freezed,}) {
  return _then(Articulo(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,descripcion: freezed == descripcion ? _self.descripcion : descripcion // ignore: cast_nullable_to_non_nullable
as String?,tipo: null == tipo ? _self.tipo : tipo // ignore: cast_nullable_to_non_nullable
as ArticuloTipo,idUnidad: null == idUnidad ? _self.idUnidad : idUnidad // ignore: cast_nullable_to_non_nullable
as int,costoUnitario: null == costoUnitario ? _self.costoUnitario : costoUnitario // ignore: cast_nullable_to_non_nullable
as double,precioVenta: null == precioVenta ? _self.precioVenta : precioVenta // ignore: cast_nullable_to_non_nullable
as double,precioDistribuidor: null == precioDistribuidor ? _self.precioDistribuidor : precioDistribuidor // ignore: cast_nullable_to_non_nullable
as double,stock: null == stock ? _self.stock : stock // ignore: cast_nullable_to_non_nullable
as double,stockMinimo: null == stockMinimo ? _self.stockMinimo : stockMinimo // ignore: cast_nullable_to_non_nullable
as double,activo: null == activo ? _self.activo : activo // ignore: cast_nullable_to_non_nullable
as bool,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Articulo].
extension ArticuloPatterns on Articulo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Articulo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Articulo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Articulo value)  $default,){
final _that = this;
switch (_that) {
case _Articulo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Articulo value)?  $default,){
final _that = this;
switch (_that) {
case _Articulo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id_articulo')  int? id,  String nombre,  String? descripcion,  ArticuloTipo tipo, @JsonKey(name: 'id_unidad')  int idUnidad, @JsonKey(name: 'costo_unitario')  double costoUnitario, @JsonKey(name: 'precio_venta')  double precioVenta, @JsonKey(name: 'precio_distribuidor')  double precioDistribuidor,  double stock, @JsonKey(name: 'stock_minimo')  double stockMinimo, @IntToBoolConverter()  bool activo, @JsonKey(name: 'deleted_at')  DateTime? deletedAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Articulo() when $default != null:
return $default(_that.id,_that.nombre,_that.descripcion,_that.tipo,_that.idUnidad,_that.costoUnitario,_that.precioVenta,_that.precioDistribuidor,_that.stock,_that.stockMinimo,_that.activo,_that.deletedAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id_articulo')  int? id,  String nombre,  String? descripcion,  ArticuloTipo tipo, @JsonKey(name: 'id_unidad')  int idUnidad, @JsonKey(name: 'costo_unitario')  double costoUnitario, @JsonKey(name: 'precio_venta')  double precioVenta, @JsonKey(name: 'precio_distribuidor')  double precioDistribuidor,  double stock, @JsonKey(name: 'stock_minimo')  double stockMinimo, @IntToBoolConverter()  bool activo, @JsonKey(name: 'deleted_at')  DateTime? deletedAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _Articulo():
return $default(_that.id,_that.nombre,_that.descripcion,_that.tipo,_that.idUnidad,_that.costoUnitario,_that.precioVenta,_that.precioDistribuidor,_that.stock,_that.stockMinimo,_that.activo,_that.deletedAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id_articulo')  int? id,  String nombre,  String? descripcion,  ArticuloTipo tipo, @JsonKey(name: 'id_unidad')  int idUnidad, @JsonKey(name: 'costo_unitario')  double costoUnitario, @JsonKey(name: 'precio_venta')  double precioVenta, @JsonKey(name: 'precio_distribuidor')  double precioDistribuidor,  double stock, @JsonKey(name: 'stock_minimo')  double stockMinimo, @IntToBoolConverter()  bool activo, @JsonKey(name: 'deleted_at')  DateTime? deletedAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _Articulo() when $default != null:
return $default(_that.id,_that.nombre,_that.descripcion,_that.tipo,_that.idUnidad,_that.costoUnitario,_that.precioVenta,_that.precioDistribuidor,_that.stock,_that.stockMinimo,_that.activo,_that.deletedAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Articulo implements Articulo {
  const _Articulo({@JsonKey(name: 'id_articulo') this.id, required this.nombre, this.descripcion, required this.tipo, @JsonKey(name: 'id_unidad') required this.idUnidad, @JsonKey(name: 'costo_unitario') required this.costoUnitario, @JsonKey(name: 'precio_venta') required this.precioVenta, @JsonKey(name: 'precio_distribuidor') this.precioDistribuidor = 0.0, required this.stock, @JsonKey(name: 'stock_minimo') this.stockMinimo = 0.0, @IntToBoolConverter() this.activo = true, @JsonKey(name: 'deleted_at') this.deletedAt, @JsonKey(name: 'updated_at') this.updatedAt});
  factory _Articulo.fromJson(Map<String, dynamic> json) => _$ArticuloFromJson(json);

@override@JsonKey(name: 'id_articulo') final  int? id;
@override final  String nombre;
@override final  String? descripcion;
@override final  ArticuloTipo tipo;
@override@JsonKey(name: 'id_unidad') final  int idUnidad;
@override@JsonKey(name: 'costo_unitario') final  double costoUnitario;
@override@JsonKey(name: 'precio_venta') final  double precioVenta;
@override@JsonKey(name: 'precio_distribuidor') final  double precioDistribuidor;
@override final  double stock;
@override@JsonKey(name: 'stock_minimo') final  double stockMinimo;
@override@JsonKey()@IntToBoolConverter() final  bool activo;
@override@JsonKey(name: 'deleted_at') final  DateTime? deletedAt;
@override@JsonKey(name: 'updated_at') final  DateTime? updatedAt;

/// Create a copy of Articulo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ArticuloCopyWith<_Articulo> get copyWith => __$ArticuloCopyWithImpl<_Articulo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ArticuloToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Articulo&&(identical(other.id, id) || other.id == id)&&(identical(other.nombre, nombre) || other.nombre == nombre)&&(identical(other.descripcion, descripcion) || other.descripcion == descripcion)&&(identical(other.tipo, tipo) || other.tipo == tipo)&&(identical(other.idUnidad, idUnidad) || other.idUnidad == idUnidad)&&(identical(other.costoUnitario, costoUnitario) || other.costoUnitario == costoUnitario)&&(identical(other.precioVenta, precioVenta) || other.precioVenta == precioVenta)&&(identical(other.precioDistribuidor, precioDistribuidor) || other.precioDistribuidor == precioDistribuidor)&&(identical(other.stock, stock) || other.stock == stock)&&(identical(other.stockMinimo, stockMinimo) || other.stockMinimo == stockMinimo)&&(identical(other.activo, activo) || other.activo == activo)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,nombre,descripcion,tipo,idUnidad,costoUnitario,precioVenta,precioDistribuidor,stock,stockMinimo,activo,deletedAt,updatedAt);
}

@override
String toString() {
    return 'Articulo(id: $id, nombre: $nombre, descripcion: $descripcion, tipo: $tipo, idUnidad: $idUnidad, costoUnitario: $costoUnitario, precioVenta: $precioVenta, precioDistribuidor: $precioDistribuidor, stock: $stock, stockMinimo: $stockMinimo, activo: $activo, deletedAt: $deletedAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$ArticuloCopyWith<$Res> implements $ArticuloCopyWith<$Res> {
  factory _$ArticuloCopyWith(_Articulo value, $Res Function(_Articulo) _then) = __$ArticuloCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id_articulo') int? id, String nombre, String? descripcion, ArticuloTipo tipo,@JsonKey(name: 'id_unidad') int idUnidad,@JsonKey(name: 'costo_unitario') double costoUnitario,@JsonKey(name: 'precio_venta') double precioVenta,@JsonKey(name: 'precio_distribuidor') double precioDistribuidor, double stock,@JsonKey(name: 'stock_minimo') double stockMinimo,@IntToBoolConverter() bool activo,@JsonKey(name: 'deleted_at') DateTime? deletedAt,@JsonKey(name: 'updated_at') DateTime? updatedAt
});




}
/// @nodoc
class __$ArticuloCopyWithImpl<$Res>
    implements _$ArticuloCopyWith<$Res> {
  __$ArticuloCopyWithImpl(this._self, this._then);

  final _Articulo _self;
  final $Res Function(_Articulo) _then;

/// Create a copy of Articulo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? nombre = null,Object? descripcion = freezed,Object? tipo = null,Object? idUnidad = null,Object? costoUnitario = null,Object? precioVenta = null,Object? precioDistribuidor = null,Object? stock = null,Object? stockMinimo = null,Object? activo = null,Object? deletedAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_Articulo(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,descripcion: freezed == descripcion ? _self.descripcion : descripcion // ignore: cast_nullable_to_non_nullable
as String?,tipo: null == tipo ? _self.tipo : tipo // ignore: cast_nullable_to_non_nullable
as ArticuloTipo,idUnidad: null == idUnidad ? _self.idUnidad : idUnidad // ignore: cast_nullable_to_non_nullable
as int,costoUnitario: null == costoUnitario ? _self.costoUnitario : costoUnitario // ignore: cast_nullable_to_non_nullable
as double,precioVenta: null == precioVenta ? _self.precioVenta : precioVenta // ignore: cast_nullable_to_non_nullable
as double,precioDistribuidor: null == precioDistribuidor ? _self.precioDistribuidor : precioDistribuidor // ignore: cast_nullable_to_non_nullable
as double,stock: null == stock ? _self.stock : stock // ignore: cast_nullable_to_non_nullable
as double,stockMinimo: null == stockMinimo ? _self.stockMinimo : stockMinimo // ignore: cast_nullable_to_non_nullable
as double,activo: null == activo ? _self.activo : activo // ignore: cast_nullable_to_non_nullable
as bool,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
