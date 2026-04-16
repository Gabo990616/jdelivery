// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'venta.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Venta _$VentaFromJson(Map<String, dynamic> json) {
  return _Venta.fromJson(json);
}

/// @nodoc
mixin _$Venta {
  @HiveField(0)
  List<PlatosVendidos> get platosVendidos => throw _privateConstructorUsedError;
  @HiveField(1)
  double get salario => throw _privateConstructorUsedError;
  @HiveField(2)
  double get utilidad => throw _privateConstructorUsedError;
  @HiveField(3)
  double get costo => throw _privateConstructorUsedError;
  @HiveField(4)
  double get venta => throw _privateConstructorUsedError;
  @HiveField(5)
  String get dia => throw _privateConstructorUsedError;
  @HiveField(6)
  double get otros => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $VentaCopyWith<Venta> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VentaCopyWith<$Res> {
  factory $VentaCopyWith(Venta value, $Res Function(Venta) then) =
      _$VentaCopyWithImpl<$Res, Venta>;
  @useResult
  $Res call(
      {@HiveField(0) List<PlatosVendidos> platosVendidos,
      @HiveField(1) double salario,
      @HiveField(2) double utilidad,
      @HiveField(3) double costo,
      @HiveField(4) double venta,
      @HiveField(5) String dia,
      @HiveField(6) double otros});
}

/// @nodoc
class _$VentaCopyWithImpl<$Res, $Val extends Venta>
    implements $VentaCopyWith<$Res> {
  _$VentaCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? platosVendidos = null,
    Object? salario = null,
    Object? utilidad = null,
    Object? costo = null,
    Object? venta = null,
    Object? dia = null,
    Object? otros = null,
  }) {
    return _then(_value.copyWith(
      platosVendidos: null == platosVendidos
          ? _value.platosVendidos
          : platosVendidos // ignore: cast_nullable_to_non_nullable
              as List<PlatosVendidos>,
      salario: null == salario
          ? _value.salario
          : salario // ignore: cast_nullable_to_non_nullable
              as double,
      utilidad: null == utilidad
          ? _value.utilidad
          : utilidad // ignore: cast_nullable_to_non_nullable
              as double,
      costo: null == costo
          ? _value.costo
          : costo // ignore: cast_nullable_to_non_nullable
              as double,
      venta: null == venta
          ? _value.venta
          : venta // ignore: cast_nullable_to_non_nullable
              as double,
      dia: null == dia
          ? _value.dia
          : dia // ignore: cast_nullable_to_non_nullable
              as String,
      otros: null == otros
          ? _value.otros
          : otros // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$VentaImplCopyWith<$Res> implements $VentaCopyWith<$Res> {
  factory _$$VentaImplCopyWith(
          _$VentaImpl value, $Res Function(_$VentaImpl) then) =
      __$$VentaImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) List<PlatosVendidos> platosVendidos,
      @HiveField(1) double salario,
      @HiveField(2) double utilidad,
      @HiveField(3) double costo,
      @HiveField(4) double venta,
      @HiveField(5) String dia,
      @HiveField(6) double otros});
}

/// @nodoc
class __$$VentaImplCopyWithImpl<$Res>
    extends _$VentaCopyWithImpl<$Res, _$VentaImpl>
    implements _$$VentaImplCopyWith<$Res> {
  __$$VentaImplCopyWithImpl(
      _$VentaImpl _value, $Res Function(_$VentaImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? platosVendidos = null,
    Object? salario = null,
    Object? utilidad = null,
    Object? costo = null,
    Object? venta = null,
    Object? dia = null,
    Object? otros = null,
  }) {
    return _then(_$VentaImpl(
      platosVendidos: null == platosVendidos
          ? _value._platosVendidos
          : platosVendidos // ignore: cast_nullable_to_non_nullable
              as List<PlatosVendidos>,
      salario: null == salario
          ? _value.salario
          : salario // ignore: cast_nullable_to_non_nullable
              as double,
      utilidad: null == utilidad
          ? _value.utilidad
          : utilidad // ignore: cast_nullable_to_non_nullable
              as double,
      costo: null == costo
          ? _value.costo
          : costo // ignore: cast_nullable_to_non_nullable
              as double,
      venta: null == venta
          ? _value.venta
          : venta // ignore: cast_nullable_to_non_nullable
              as double,
      dia: null == dia
          ? _value.dia
          : dia // ignore: cast_nullable_to_non_nullable
              as String,
      otros: null == otros
          ? _value.otros
          : otros // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
@HiveType(typeId: 1)
class _$VentaImpl implements _Venta {
  const _$VentaImpl(
      {@HiveField(0) required final List<PlatosVendidos> platosVendidos,
      @HiveField(1) required this.salario,
      @HiveField(2) required this.utilidad,
      @HiveField(3) required this.costo,
      @HiveField(4) required this.venta,
      @HiveField(5) required this.dia,
      @HiveField(6) required this.otros})
      : _platosVendidos = platosVendidos;

  factory _$VentaImpl.fromJson(Map<String, dynamic> json) =>
      _$$VentaImplFromJson(json);

  final List<PlatosVendidos> _platosVendidos;
  @override
  @HiveField(0)
  List<PlatosVendidos> get platosVendidos {
    if (_platosVendidos is EqualUnmodifiableListView) return _platosVendidos;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_platosVendidos);
  }

  @override
  @HiveField(1)
  final double salario;
  @override
  @HiveField(2)
  final double utilidad;
  @override
  @HiveField(3)
  final double costo;
  @override
  @HiveField(4)
  final double venta;
  @override
  @HiveField(5)
  final String dia;
  @override
  @HiveField(6)
  final double otros;

  @override
  String toString() {
    return 'Venta(platosVendidos: $platosVendidos, salario: $salario, utilidad: $utilidad, costo: $costo, venta: $venta, dia: $dia, otros: $otros)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VentaImpl &&
            const DeepCollectionEquality()
                .equals(other._platosVendidos, _platosVendidos) &&
            (identical(other.salario, salario) || other.salario == salario) &&
            (identical(other.utilidad, utilidad) ||
                other.utilidad == utilidad) &&
            (identical(other.costo, costo) || other.costo == costo) &&
            (identical(other.venta, venta) || other.venta == venta) &&
            (identical(other.dia, dia) || other.dia == dia) &&
            (identical(other.otros, otros) || other.otros == otros));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_platosVendidos),
      salario,
      utilidad,
      costo,
      venta,
      dia,
      otros);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$VentaImplCopyWith<_$VentaImpl> get copyWith =>
      __$$VentaImplCopyWithImpl<_$VentaImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VentaImplToJson(
      this,
    );
  }
}

abstract class _Venta implements Venta {
  const factory _Venta(
      {@HiveField(0) required final List<PlatosVendidos> platosVendidos,
      @HiveField(1) required final double salario,
      @HiveField(2) required final double utilidad,
      @HiveField(3) required final double costo,
      @HiveField(4) required final double venta,
      @HiveField(5) required final String dia,
      @HiveField(6) required final double otros}) = _$VentaImpl;

  factory _Venta.fromJson(Map<String, dynamic> json) = _$VentaImpl.fromJson;

  @override
  @HiveField(0)
  List<PlatosVendidos> get platosVendidos;
  @override
  @HiveField(1)
  double get salario;
  @override
  @HiveField(2)
  double get utilidad;
  @override
  @HiveField(3)
  double get costo;
  @override
  @HiveField(4)
  double get venta;
  @override
  @HiveField(5)
  String get dia;
  @override
  @HiveField(6)
  double get otros;
  @override
  @JsonKey(ignore: true)
  _$$VentaImplCopyWith<_$VentaImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PlatosVendidos _$PlatosVendidosFromJson(Map<String, dynamic> json) {
  return _PlatosVendidos.fromJson(json);
}

/// @nodoc
mixin _$PlatosVendidos {
  @HiveField(0)
  Plato get plato => throw _privateConstructorUsedError;
  @HiveField(1)
  int get cantidad => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PlatosVendidosCopyWith<PlatosVendidos> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlatosVendidosCopyWith<$Res> {
  factory $PlatosVendidosCopyWith(
          PlatosVendidos value, $Res Function(PlatosVendidos) then) =
      _$PlatosVendidosCopyWithImpl<$Res, PlatosVendidos>;
  @useResult
  $Res call({@HiveField(0) Plato plato, @HiveField(1) int cantidad});

  $PlatoCopyWith<$Res> get plato;
}

/// @nodoc
class _$PlatosVendidosCopyWithImpl<$Res, $Val extends PlatosVendidos>
    implements $PlatosVendidosCopyWith<$Res> {
  _$PlatosVendidosCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? plato = null,
    Object? cantidad = null,
  }) {
    return _then(_value.copyWith(
      plato: null == plato
          ? _value.plato
          : plato // ignore: cast_nullable_to_non_nullable
              as Plato,
      cantidad: null == cantidad
          ? _value.cantidad
          : cantidad // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $PlatoCopyWith<$Res> get plato {
    return $PlatoCopyWith<$Res>(_value.plato, (value) {
      return _then(_value.copyWith(plato: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PlatosVendidosImplCopyWith<$Res>
    implements $PlatosVendidosCopyWith<$Res> {
  factory _$$PlatosVendidosImplCopyWith(_$PlatosVendidosImpl value,
          $Res Function(_$PlatosVendidosImpl) then) =
      __$$PlatosVendidosImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@HiveField(0) Plato plato, @HiveField(1) int cantidad});

  @override
  $PlatoCopyWith<$Res> get plato;
}

/// @nodoc
class __$$PlatosVendidosImplCopyWithImpl<$Res>
    extends _$PlatosVendidosCopyWithImpl<$Res, _$PlatosVendidosImpl>
    implements _$$PlatosVendidosImplCopyWith<$Res> {
  __$$PlatosVendidosImplCopyWithImpl(
      _$PlatosVendidosImpl _value, $Res Function(_$PlatosVendidosImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? plato = null,
    Object? cantidad = null,
  }) {
    return _then(_$PlatosVendidosImpl(
      plato: null == plato
          ? _value.plato
          : plato // ignore: cast_nullable_to_non_nullable
              as Plato,
      cantidad: null == cantidad
          ? _value.cantidad
          : cantidad // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
@HiveType(typeId: 2)
class _$PlatosVendidosImpl implements _PlatosVendidos {
  const _$PlatosVendidosImpl(
      {@HiveField(0) required this.plato,
      @HiveField(1) required this.cantidad});

  factory _$PlatosVendidosImpl.fromJson(Map<String, dynamic> json) =>
      _$$PlatosVendidosImplFromJson(json);

  @override
  @HiveField(0)
  final Plato plato;
  @override
  @HiveField(1)
  final int cantidad;

  @override
  String toString() {
    return 'PlatosVendidos(plato: $plato, cantidad: $cantidad)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlatosVendidosImpl &&
            (identical(other.plato, plato) || other.plato == plato) &&
            (identical(other.cantidad, cantidad) ||
                other.cantidad == cantidad));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, plato, cantidad);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PlatosVendidosImplCopyWith<_$PlatosVendidosImpl> get copyWith =>
      __$$PlatosVendidosImplCopyWithImpl<_$PlatosVendidosImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PlatosVendidosImplToJson(
      this,
    );
  }
}

abstract class _PlatosVendidos implements PlatosVendidos {
  const factory _PlatosVendidos(
      {@HiveField(0) required final Plato plato,
      @HiveField(1) required final int cantidad}) = _$PlatosVendidosImpl;

  factory _PlatosVendidos.fromJson(Map<String, dynamic> json) =
      _$PlatosVendidosImpl.fromJson;

  @override
  @HiveField(0)
  Plato get plato;
  @override
  @HiveField(1)
  int get cantidad;
  @override
  @JsonKey(ignore: true)
  _$$PlatosVendidosImplCopyWith<_$PlatosVendidosImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
