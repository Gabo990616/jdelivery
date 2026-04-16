// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'productos.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ProductoImplAdapter extends TypeAdapter<_$ProductoImpl> {
  @override
  final int typeId = 3;

  @override
  _$ProductoImpl read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return _$ProductoImpl(
      name: fields[0] as String,
      precio: fields[1] as double,
      unidad: fields[2] as String,
    );
  }

  @override
  void write(BinaryWriter writer, _$ProductoImpl obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.precio)
      ..writeByte(2)
      ..write(obj.unidad);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProductoImplAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class CompraProductoImplAdapter extends TypeAdapter<_$CompraProductoImpl> {
  @override
  final int typeId = 4;

  @override
  _$CompraProductoImpl read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return _$CompraProductoImpl(
      productosComprados: (fields[0] as List).cast<ProductoComprado>(),
      totalCompra: fields[1] as double,
      dia: fields[2] as String,
    );
  }

  @override
  void write(BinaryWriter writer, _$CompraProductoImpl obj) {
    writer
      ..writeByte(3)
      ..writeByte(1)
      ..write(obj.totalCompra)
      ..writeByte(2)
      ..write(obj.dia)
      ..writeByte(0)
      ..write(obj.productosComprados);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CompraProductoImplAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ProductoCompradoImplAdapter extends TypeAdapter<_$ProductoCompradoImpl> {
  @override
  final int typeId = 5;

  @override
  _$ProductoCompradoImpl read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return _$ProductoCompradoImpl(
      producto: fields[0] as Producto,
      cantidad: fields[1] as double,
    );
  }

  @override
  void write(BinaryWriter writer, _$ProductoCompradoImpl obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.producto)
      ..writeByte(1)
      ..write(obj.cantidad);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProductoCompradoImplAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProductoImpl _$$ProductoImplFromJson(Map<String, dynamic> json) =>
    _$ProductoImpl(
      name: json['name'] as String,
      precio: (json['precio'] as num).toDouble(),
      unidad: json['unidad'] as String,
    );

Map<String, dynamic> _$$ProductoImplToJson(_$ProductoImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'precio': instance.precio,
      'unidad': instance.unidad,
    };

_$CompraProductoImpl _$$CompraProductoImplFromJson(Map<String, dynamic> json) =>
    _$CompraProductoImpl(
      productosComprados: (json['productosComprados'] as List<dynamic>)
          .map((e) => ProductoComprado.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalCompra: (json['totalCompra'] as num).toDouble(),
      dia: json['dia'] as String,
    );

Map<String, dynamic> _$$CompraProductoImplToJson(
        _$CompraProductoImpl instance) =>
    <String, dynamic>{
      'productosComprados': instance.productosComprados,
      'totalCompra': instance.totalCompra,
      'dia': instance.dia,
    };

_$ProductoCompradoImpl _$$ProductoCompradoImplFromJson(
        Map<String, dynamic> json) =>
    _$ProductoCompradoImpl(
      producto: Producto.fromJson(json['producto'] as Map<String, dynamic>),
      cantidad: (json['cantidad'] as num).toDouble(),
    );

Map<String, dynamic> _$$ProductoCompradoImplToJson(
        _$ProductoCompradoImpl instance) =>
    <String, dynamic>{
      'producto': instance.producto,
      'cantidad': instance.cantidad,
    };
