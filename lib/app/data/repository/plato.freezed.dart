// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'plato.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Plato _$PlatoFromJson(Map<String, dynamic> json) {
  return _Plato.fromJson(json);
}

/// @nodoc
mixin _$Plato {
  @HiveField(0)
  String get name => throw _privateConstructorUsedError;
  @HiveField(1)
  double get price => throw _privateConstructorUsedError;
  @HiveField(2)
  double get cost => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PlatoCopyWith<Plato> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlatoCopyWith<$Res> {
  factory $PlatoCopyWith(Plato value, $Res Function(Plato) then) =
      _$PlatoCopyWithImpl<$Res, Plato>;
  @useResult
  $Res call(
      {@HiveField(0) String name,
      @HiveField(1) double price,
      @HiveField(2) double cost});
}

/// @nodoc
class _$PlatoCopyWithImpl<$Res, $Val extends Plato>
    implements $PlatoCopyWith<$Res> {
  _$PlatoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? price = null,
    Object? cost = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double,
      cost: null == cost
          ? _value.cost
          : cost // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PlatoImplCopyWith<$Res> implements $PlatoCopyWith<$Res> {
  factory _$$PlatoImplCopyWith(
          _$PlatoImpl value, $Res Function(_$PlatoImpl) then) =
      __$$PlatoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) String name,
      @HiveField(1) double price,
      @HiveField(2) double cost});
}

/// @nodoc
class __$$PlatoImplCopyWithImpl<$Res>
    extends _$PlatoCopyWithImpl<$Res, _$PlatoImpl>
    implements _$$PlatoImplCopyWith<$Res> {
  __$$PlatoImplCopyWithImpl(
      _$PlatoImpl _value, $Res Function(_$PlatoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? price = null,
    Object? cost = null,
  }) {
    return _then(_$PlatoImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double,
      cost: null == cost
          ? _value.cost
          : cost // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
@HiveType(typeId: 0)
class _$PlatoImpl implements _Plato {
  const _$PlatoImpl(
      {@HiveField(0) required this.name,
      @HiveField(1) required this.price,
      @HiveField(2) required this.cost});

  factory _$PlatoImpl.fromJson(Map<String, dynamic> json) =>
      _$$PlatoImplFromJson(json);

  @override
  @HiveField(0)
  final String name;
  @override
  @HiveField(1)
  final double price;
  @override
  @HiveField(2)
  final double cost;

  @override
  String toString() {
    return 'Plato(name: $name, price: $price, cost: $cost)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlatoImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.cost, cost) || other.cost == cost));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, name, price, cost);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PlatoImplCopyWith<_$PlatoImpl> get copyWith =>
      __$$PlatoImplCopyWithImpl<_$PlatoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PlatoImplToJson(
      this,
    );
  }
}

abstract class _Plato implements Plato {
  const factory _Plato(
      {@HiveField(0) required final String name,
      @HiveField(1) required final double price,
      @HiveField(2) required final double cost}) = _$PlatoImpl;

  factory _Plato.fromJson(Map<String, dynamic> json) = _$PlatoImpl.fromJson;

  @override
  @HiveField(0)
  String get name;
  @override
  @HiveField(1)
  double get price;
  @override
  @HiveField(2)
  double get cost;
  @override
  @JsonKey(ignore: true)
  _$$PlatoImplCopyWith<_$PlatoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
