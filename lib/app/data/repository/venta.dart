import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:jdelivery/app/data/repository/repository.dart';

part 'venta.freezed.dart';
part 'venta.g.dart';

@freezed
class Venta with _$Venta {
  @HiveType(typeId: 1)
  const factory Venta({
    @HiveField(0) required List<PlatosVendidos> platosVendidos,
    @HiveField(1) required double salario,
    @HiveField(2) required double utilidad,
    @HiveField(3) required double costo,
    @HiveField(4) required double venta,
    @HiveField(5) required String dia,
    @HiveField(6) required double otros,
  }) = _Venta;

  factory Venta.fromJson(Map<String, dynamic> json) => _$VentaFromJson(json);
}

@freezed
class PlatosVendidos with _$PlatosVendidos {
  @HiveType(typeId: 2)
  const factory PlatosVendidos({
    @HiveField(0) required Plato plato,
    @HiveField(1) required int cantidad,
  }) = _PlatosVendidos;

  factory PlatosVendidos.fromJson(Map<String, dynamic> json) =>
      _$PlatosVendidosFromJson(json);
}
