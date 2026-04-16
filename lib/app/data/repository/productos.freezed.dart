// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'productos.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Producto _$ProductoFromJson(Map<String, dynamic> json) {
  return _Producto.fromJson(json);
}

/// @nodoc
mixin _$Producto {
  @HiveField(0)
  String get name => throw _privateConstructorUsedError;
  @HiveField(1)
  double get precio => throw _privateConstructorUsedError;
  @HiveField(2)
  String get unidad => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProductoCopyWith<Producto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductoCopyWith<$Res> {
  factory $ProductoCopyWith(Producto value, $Res Function(Producto) then) =
      _$ProductoCopyWithImpl<$Res, Producto>;
  @useResult
  $Res call(
      {@HiveField(0) String name,
      @HiveField(1) double precio,
      @HiveField(2) String unidad});
}

/// @nodoc
class _$ProductoCopyWithImpl<$Res, $Val extends Producto>
    implements $ProductoCopyWith<$Res> {
  _$ProductoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? precio = null,
    Object? unidad = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      precio: null == precio
          ? _value.precio
          : precio // ignore: cast_nullable_to_non_nullable
              as double,
      unidad: null == unidad
          ? _value.unidad
          : unidad // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProductoImplCopyWith<$Res>
    implements $ProductoCopyWith<$Res> {
  factory _$$ProductoImplCopyWith(
          _$ProductoImpl value, $Res Function(_$ProductoImpl) then) =
      __$$ProductoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) String name,
      @HiveField(1) double precio,
      @HiveField(2) String unidad});
}

/// @nodoc
class __$$ProductoImplCopyWithImpl<$Res>
    extends _$ProductoCopyWithImpl<$Res, _$ProductoImpl>
    implements _$$ProductoImplCopyWith<$Res> {
  __$$ProductoImplCopyWithImpl(
      _$ProductoImpl _value, $Res Function(_$ProductoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? precio = null,
    Object? unidad = null,
  }) {
    return _then(_$ProductoImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      precio: null == precio
          ? _value.precio
          : precio // ignore: cast_nullable_to_non_nullable
              as double,
      unidad: null == unidad
          ? _value.unidad
          : unidad // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
@HiveType(typeId: 3)
class _$ProductoImpl implements _Producto {
  const _$ProductoImpl(
      {@HiveField(0) required this.name,
      @HiveField(1) required this.precio,
      @HiveField(2) required this.unidad});

  factory _$ProductoImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductoImplFromJson(json);

  @override
  @HiveField(0)
  final String name;
  @override
  @HiveField(1)
  final double precio;
  @override
  @HiveField(2)
  final String unidad;

  @override
  String toString() {
    return 'Producto(name: $name, precio: $precio, unidad: $unidad)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductoImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.precio, precio) || other.precio == precio) &&
            (identical(other.unidad, unidad) || other.unidad == unidad));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, name, precio, unidad);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductoImplCopyWith<_$ProductoImpl> get copyWith =>
      __$$ProductoImplCopyWithImpl<_$ProductoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductoImplToJson(
      this,
    );
  }
}

abstract class _Producto implements Producto {
  const factory _Producto(
      {@HiveField(0) required final String name,
      @HiveField(1) required final double precio,
      @HiveField(2) required final String unidad}) = _$ProductoImpl;

  factory _Producto.fromJson(Map<String, dynamic> json) =
      _$ProductoImpl.fromJson;

  @override
  @HiveField(0)
  String get name;
  @override
  @HiveField(1)
  double get precio;
  @override
  @HiveField(2)
  String get unidad;
  @override
  @JsonKey(ignore: true)
  _$$ProductoImplCopyWith<_$ProductoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CompraProducto _$CompraProductoFromJson(Map<String, dynamic> json) {
  return _CompraProducto.fromJson(json);
}

/// @nodoc
mixin _$CompraProducto {
  @HiveField(0)
  List<ProductoComprado> get productosComprados =>
      throw _privateConstructorUsedError;
  @HiveField(1)
  double get totalCompra => throw _privateConstructorUsedError;
  @HiveField(2)
  String get dia => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CompraProductoCopyWith<CompraProducto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CompraProductoCopyWith<$Res> {
  factory $CompraProductoCopyWith(
          CompraProducto value, $Res Function(CompraProducto) then) =
      _$CompraProductoCopyWithImpl<$Res, CompraProducto>;
  @useResult
  $Res call(
      {@HiveField(0) List<ProductoComprado> productosComprados,
      @HiveField(1) double totalCompra,
      @HiveField(2) String dia});
}

/// @nodoc
class _$CompraProductoCopyWithImpl<$Res, $Val extends CompraProducto>
    implements $CompraProductoCopyWith<$Res> {
  _$CompraProductoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? productosComprados = null,
    Object? totalCompra = null,
    Object? dia = null,
  }) {
    return _then(_value.copyWith(
      productosComprados: null == productosComprados
          ? _value.productosComprados
          : productosComprados // ignore: cast_nullable_to_non_nullable
              as List<ProductoComprado>,
      totalCompra: null == totalCompra
          ? _value.totalCompra
          : totalCompra // ignore: cast_nullable_to_non_nullable
              as double,
      dia: null == dia
          ? _value.dia
          : dia // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CompraProductoImplCopyWith<$Res>
    implements $CompraProductoCopyWith<$Res> {
  factory _$$CompraProductoImplCopyWith(_$CompraProductoImpl value,
          $Res Function(_$CompraProductoImpl) then) =
      __$$CompraProductoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) List<ProductoComprado> productosComprados,
      @HiveField(1) double totalCompra,
      @HiveField(2) String dia});
}

/// @nodoc
class __$$CompraProductoImplCopyWithImpl<$Res>
    extends _$CompraProductoCopyWithImpl<$Res, _$CompraProductoImpl>
    implements _$$CompraProductoImplCopyWith<$Res> {
  __$$CompraProductoImplCopyWithImpl(
      _$CompraProductoImpl _value, $Res Function(_$CompraProductoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? productosComprados = null,
    Object? totalCompra = null,
    Object? dia = null,
  }) {
    return _then(_$CompraProductoImpl(
      productosComprados: null == productosComprados
          ? _value._productosComprados
          : productosComprados // ignore: cast_nullable_to_non_nullable
              as List<ProductoComprado>,
      totalCompra: null == totalCompra
          ? _value.totalCompra
          : totalCompra // ignore: cast_nullable_to_non_nullable
              as double,
      dia: null == dia
          ? _value.dia
          : dia // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
@HiveType(typeId: 4)
class _$CompraProductoImpl implements _CompraProducto {
  const _$CompraProductoImpl(
      {@HiveField(0) required final List<ProductoComprado> productosComprados,
      @HiveField(1) required this.totalCompra,
      @HiveField(2) required this.dia})
      : _productosComprados = productosComprados;

  factory _$CompraProductoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CompraProductoImplFromJson(json);

  final List<ProductoComprado> _productosComprados;
  @override
  @HiveField(0)
  List<ProductoComprado> get productosComprados {
    if (_productosComprados is EqualUnmodifiableListView)
      return _productosComprados;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_productosComprados);
  }

  @override
  @HiveField(1)
  final double totalCompra;
  @override
  @HiveField(2)
  final String dia;

  @override
  String toString() {
    return 'CompraProducto(productosComprados: $productosComprados, totalCompra: $totalCompra, dia: $dia)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CompraProductoImpl &&
            const DeepCollectionEquality()
                .equals(other._productosComprados, _productosComprados) &&
            (identical(other.totalCompra, totalCompra) ||
                other.totalCompra == totalCompra) &&
            (identical(other.dia, dia) || other.dia == dia));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_productosComprados),
      totalCompra,
      dia);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CompraProductoImplCopyWith<_$CompraProductoImpl> get copyWith =>
      __$$CompraProductoImplCopyWithImpl<_$CompraProductoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CompraProductoImplToJson(
      this,
    );
  }
}

abstract class _CompraProducto implements CompraProducto {
  const factory _CompraProducto(
      {@HiveField(0) required final List<ProductoComprado> productosComprados,
      @HiveField(1) required final double totalCompra,
      @HiveField(2) required final String dia}) = _$CompraProductoImpl;

  factory _CompraProducto.fromJson(Map<String, dynamic> json) =
      _$CompraProductoImpl.fromJson;

  @override
  @HiveField(0)
  List<ProductoComprado> get productosComprados;
  @override
  @HiveField(1)
  double get totalCompra;
  @override
  @HiveField(2)
  String get dia;
  @override
  @JsonKey(ignore: true)
  _$$CompraProductoImplCopyWith<_$CompraProductoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ProductoComprado _$ProductoCompradoFromJson(Map<String, dynamic> json) {
  return _ProductoComprado.fromJson(json);
}

/// @nodoc
mixin _$ProductoComprado {
  @HiveField(0)
  Producto get producto => throw _privateConstructorUsedError;
  @HiveField(1)
  double get cantidad => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProductoCompradoCopyWith<ProductoComprado> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductoCompradoCopyWith<$Res> {
  factory $ProductoCompradoCopyWith(
          ProductoComprado value, $Res Function(ProductoComprado) then) =
      _$ProductoCompradoCopyWithImpl<$Res, ProductoComprado>;
  @useResult
  $Res call({@HiveField(0) Producto producto, @HiveField(1) double cantidad});

  $ProductoCopyWith<$Res> get producto;
}

/// @nodoc
class _$ProductoCompradoCopyWithImpl<$Res, $Val extends ProductoComprado>
    implements $ProductoCompradoCopyWith<$Res> {
  _$ProductoCompradoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? producto = null,
    Object? cantidad = null,
  }) {
    return _then(_value.copyWith(
      producto: null == producto
          ? _value.producto
          : producto // ignore: cast_nullable_to_non_nullable
              as Producto,
      cantidad: null == cantidad
          ? _value.cantidad
          : cantidad // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ProductoCopyWith<$Res> get producto {
    return $ProductoCopyWith<$Res>(_value.producto, (value) {
      return _then(_value.copyWith(producto: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ProductoCompradoImplCopyWith<$Res>
    implements $ProductoCompradoCopyWith<$Res> {
  factory _$$ProductoCompradoImplCopyWith(_$ProductoCompradoImpl value,
          $Res Function(_$ProductoCompradoImpl) then) =
      __$$ProductoCompradoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@HiveField(0) Producto producto, @HiveField(1) double cantidad});

  @override
  $ProductoCopyWith<$Res> get producto;
}

/// @nodoc
class __$$ProductoCompradoImplCopyWithImpl<$Res>
    extends _$ProductoCompradoCopyWithImpl<$Res, _$ProductoCompradoImpl>
    implements _$$ProductoCompradoImplCopyWith<$Res> {
  __$$ProductoCompradoImplCopyWithImpl(_$ProductoCompradoImpl _value,
      $Res Function(_$ProductoCompradoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? producto = null,
    Object? cantidad = null,
  }) {
    return _then(_$ProductoCompradoImpl(
      producto: null == producto
          ? _value.producto
          : producto // ignore: cast_nullable_to_non_nullable
              as Producto,
      cantidad: null == cantidad
          ? _value.cantidad
          : cantidad // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
@HiveType(typeId: 5)
class _$ProductoCompradoImpl implements _ProductoComprado {
  const _$ProductoCompradoImpl(
      {@HiveField(0) required this.producto,
      @HiveField(1) required this.cantidad});

  factory _$ProductoCompradoImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductoCompradoImplFromJson(json);

  @override
  @HiveField(0)
  final Producto producto;
  @override
  @HiveField(1)
  final double cantidad;

  @override
  String toString() {
    return 'ProductoComprado(producto: $producto, cantidad: $cantidad)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductoCompradoImpl &&
            (identical(other.producto, producto) ||
                other.producto == producto) &&
            (identical(other.cantidad, cantidad) ||
                other.cantidad == cantidad));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, producto, cantidad);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductoCompradoImplCopyWith<_$ProductoCompradoImpl> get copyWith =>
      __$$ProductoCompradoImplCopyWithImpl<_$ProductoCompradoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductoCompradoImplToJson(
      this,
    );
  }
}

abstract class _ProductoComprado implements ProductoComprado {
  const factory _ProductoComprado(
      {@HiveField(0) required final Producto producto,
      @HiveField(1) required final double cantidad}) = _$ProductoCompradoImpl;

  factory _ProductoComprado.fromJson(Map<String, dynamic> json) =
      _$ProductoCompradoImpl.fromJson;

  @override
  @HiveField(0)
  Producto get producto;
  @override
  @HiveField(1)
  double get cantidad;
  @override
  @JsonKey(ignore: true)
  _$$ProductoCompradoImplCopyWith<_$ProductoCompradoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
