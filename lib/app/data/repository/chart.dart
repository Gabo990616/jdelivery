import 'package:freezed_annotation/freezed_annotation.dart';

part 'chart.freezed.dart';
part 'chart.g.dart';

@freezed
class DayValue with _$DayValue {
  const factory DayValue({required String day, required double value}) =
      _DayValue;

  factory DayValue.fromJson(Map<String, dynamic> json) =>
      _$DayValueFromJson(json);
}
