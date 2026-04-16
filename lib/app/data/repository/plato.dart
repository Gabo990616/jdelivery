import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_flutter/hive_flutter.dart';

part 'plato.freezed.dart';
part 'plato.g.dart';

@freezed
class Plato with _$Plato {
  @HiveType(typeId: 0)
  const factory Plato({
    @HiveField(0) required String name,
    @HiveField(1) required double price,
    @HiveField(2) required double cost,
  }) = _Plato;

  factory Plato.fromJson(Map<String, dynamic> json) => _$PlatoFromJson(json);
}
