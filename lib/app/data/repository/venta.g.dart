// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'venta.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class VentaImplAdapter extends TypeAdapter<_$VentaImpl> {
  @override
  final int typeId = 1;

  @override
  _$VentaImpl read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return _$VentaImpl(
      platosVendidos: (fields[0] as List).cast<PlatosVendidos>(),
      salario: fields[1] as double,
      utilidad: fields[2] as double,
      costo: fields[3] as double,
      venta: fields[4] as double,
      dia: fields[5] as String,
      otros: fields[6] as double,
    );
  }

  @override
  void write(BinaryWriter writer, _$VentaImpl obj) {
    writer
      ..writeByte(7)
      ..writeByte(1)
      ..write(obj.salario)
      ..writeByte(2)
      ..write(obj.utilidad)
      ..writeByte(3)
      ..write(obj.costo)
      ..writeByte(4)
      ..write(obj.venta)
      ..writeByte(5)
      ..write(obj.dia)
      ..writeByte(6)
      ..write(obj.otros)
      ..writeByte(0)
      ..write(obj.platosVendidos);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VentaImplAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class PlatosVendidosImplAdapter extends TypeAdapter<_$PlatosVendidosImpl> {
  @override
  final int typeId = 2;

  @override
  _$PlatosVendidosImpl read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return _$PlatosVendidosImpl(
      plato: fields[0] as Plato,
      cantidad: fields[1] as int,
    );
  }

  @override
  void write(BinaryWriter writer, _$PlatosVendidosImpl obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.plato)
      ..writeByte(1)
      ..write(obj.cantidad);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PlatosVendidosImplAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$VentaImpl _$$VentaImplFromJson(Map<String, dynamic> json) => _$VentaImpl(
      platosVendidos: (json['platosVendidos'] as List<dynamic>)
          .map((e) => PlatosVendidos.fromJson(e as Map<String, dynamic>))
          .toList(),
      salario: (json['salario'] as num).toDouble(),
      utilidad: (json['utilidad'] as num).toDouble(),
      costo: (json['costo'] as num).toDouble(),
      venta: (json['venta'] as num).toDouble(),
      dia: json['dia'] as String,
      otros: (json['otros'] as num).toDouble(),
    );

Map<String, dynamic> _$$VentaImplToJson(_$VentaImpl instance) =>
    <String, dynamic>{
      'platosVendidos': instance.platosVendidos,
      'salario': instance.salario,
      'utilidad': instance.utilidad,
      'costo': instance.costo,
      'venta': instance.venta,
      'dia': instance.dia,
      'otros': instance.otros,
    };

_$PlatosVendidosImpl _$$PlatosVendidosImplFromJson(Map<String, dynamic> json) =>
    _$PlatosVendidosImpl(
      plato: Plato.fromJson(json['plato'] as Map<String, dynamic>),
      cantidad: (json['cantidad'] as num).toInt(),
    );

Map<String, dynamic> _$$PlatosVendidosImplToJson(
        _$PlatosVendidosImpl instance) =>
    <String, dynamic>{
      'plato': instance.plato,
      'cantidad': instance.cantidad,
    };
