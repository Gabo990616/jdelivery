import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_flutter/hive_flutter.dart';

part 'productos.freezed.dart';
part 'productos.g.dart';

@freezed
class Producto with _$Producto {
  @HiveType(typeId: 3)
  const factory Producto({
    @HiveField(0) required String name,
    @HiveField(1) required double precio,
    @HiveField(2) required String unidad,
  }) = _Producto;

  factory Producto.fromJson(Map<String, dynamic> json) =>
      _$ProductoFromJson(json);
}

@freezed
class CompraProducto with _$CompraProducto {
  @HiveType(typeId: 4)
  const factory CompraProducto({
    @HiveField(0) required List<ProductoComprado> productosComprados,
    @HiveField(1) required double totalCompra,
    @HiveField(2) required String dia,
  }) = _CompraProducto;

  factory CompraProducto.fromJson(Map<String, dynamic> json) =>
      _$CompraProductoFromJson(json);
}

@freezed
class ProductoComprado with _$ProductoComprado {
  @HiveType(typeId: 5)
  const factory ProductoComprado({
    @HiveField(0) required Producto producto,
    @HiveField(1) required double cantidad,
  }) = _ProductoComprado;

  factory ProductoComprado.fromJson(Map<String, dynamic> json) =>
      _$ProductoCompradoFromJson(json);
}
