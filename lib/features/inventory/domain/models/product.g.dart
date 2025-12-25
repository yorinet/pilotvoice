// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MProductAdapter extends TypeAdapter<MProduct> {
  @override
  final int typeId = 0;

  @override
  MProduct read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MProduct(
      id: fields[0] as int,
      designation: fields[1] as String,
      subDesignation: fields[2] as String,
      categoryId: fields[3] as String,
      unit: fields[4] as String,
      barcode: fields[5] as String,
      priceVente: fields[6] as double,
    );
  }

  @override
  void write(BinaryWriter writer, MProduct obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.designation)
      ..writeByte(2)
      ..write(obj.subDesignation)
      ..writeByte(3)
      ..write(obj.categoryId)
      ..writeByte(4)
      ..write(obj.unit)
      ..writeByte(5)
      ..write(obj.barcode)
      ..writeByte(6)
      ..write(obj.priceVente);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MProductAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
