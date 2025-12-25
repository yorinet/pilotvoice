// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_entry.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MInventaireAdapter extends TypeAdapter<MInventaire> {
  @override
  final int typeId = 1;

  @override
  MInventaire read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MInventaire(
      productId: fields[0] as int,
      quantity: fields[1] as double,
      date: fields[2] as DateTime,
      note: fields[3] as String,
      motif: fields[4] as String,
    );
  }

  @override
  void write(BinaryWriter writer, MInventaire obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.productId)
      ..writeByte(1)
      ..write(obj.quantity)
      ..writeByte(2)
      ..write(obj.date)
      ..writeByte(3)
      ..write(obj.note)
      ..writeByte(4)
      ..write(obj.motif);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MInventaireAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
