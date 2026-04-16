// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chart.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DayValue _$DayValueFromJson(Map<String, dynamic> json) {
  return _DayValue.fromJson(json);
}

/// @nodoc
mixin _$DayValue {
  String get day => throw _privateConstructorUsedError;
  double get value => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DayValueCopyWith<DayValue> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DayValueCopyWith<$Res> {
  factory $DayValueCopyWith(DayValue value, $Res Function(DayValue) then) =
      _$DayValueCopyWithImpl<$Res, DayValue>;
  @useResult
  $Res call({String day, double value});
}

/// @nodoc
class _$DayValueCopyWithImpl<$Res, $Val extends DayValue>
    implements $DayValueCopyWith<$Res> {
  _$DayValueCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? day = null,
    Object? value = null,
  }) {
    return _then(_value.copyWith(
      day: null == day
          ? _value.day
          : day // ignore: cast_nullable_to_non_nullable
              as String,
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DayValueImplCopyWith<$Res>
    implements $DayValueCopyWith<$Res> {
  factory _$$DayValueImplCopyWith(
          _$DayValueImpl value, $Res Function(_$DayValueImpl) then) =
      __$$DayValueImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String day, double value});
}

/// @nodoc
class __$$DayValueImplCopyWithImpl<$Res>
    extends _$DayValueCopyWithImpl<$Res, _$DayValueImpl>
    implements _$$DayValueImplCopyWith<$Res> {
  __$$DayValueImplCopyWithImpl(
      _$DayValueImpl _value, $Res Function(_$DayValueImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? day = null,
    Object? value = null,
  }) {
    return _then(_$DayValueImpl(
      day: null == day
          ? _value.day
          : day // ignore: cast_nullable_to_non_nullable
              as String,
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DayValueImpl implements _DayValue {
  const _$DayValueImpl({required this.day, required this.value});

  factory _$DayValueImpl.fromJson(Map<String, dynamic> json) =>
      _$$DayValueImplFromJson(json);

  @override
  final String day;
  @override
  final double value;

  @override
  String toString() {
    return 'DayValue(day: $day, value: $value)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DayValueImpl &&
            (identical(other.day, day) || other.day == day) &&
            (identical(other.value, value) || other.value == value));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, day, value);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DayValueImplCopyWith<_$DayValueImpl> get copyWith =>
      __$$DayValueImplCopyWithImpl<_$DayValueImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DayValueImplToJson(
      this,
    );
  }
}

abstract class _DayValue implements DayValue {
  const factory _DayValue(
      {required final String day,
      required final double value}) = _$DayValueImpl;

  factory _DayValue.fromJson(Map<String, dynamic> json) =
      _$DayValueImpl.fromJson;

  @override
  String get day;
  @override
  double get value;
  @override
  @JsonKey(ignore: true)
  _$$DayValueImplCopyWith<_$DayValueImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
