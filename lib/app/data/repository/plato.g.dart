// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plato.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PlatoImplAdapter extends TypeAdapter<_$PlatoImpl> {
  @override
  final int typeId = 0;

  @override
  _$PlatoImpl read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return _$PlatoImpl(
      name: fields[0] as String,
      price: fields[1] as double,
      cost: fields[2] as double,
    );
  }

  @override
  void write(BinaryWriter writer, _$PlatoImpl obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.price)
      ..writeByte(2)
      ..write(obj.cost);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PlatoImplAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PlatoImpl _$$PlatoImplFromJson(Map<String, dynamic> json) => _$PlatoImpl(
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(),
      cost: (json['cost'] as num).toDouble(),
    );

Map<String, dynamic> _$$PlatoImplToJson(_$PlatoImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'price': instance.price,
      'cost': instance.cost,
    };
