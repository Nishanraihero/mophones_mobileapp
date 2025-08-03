// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'iphone_ad.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class IphoneAdAdapter extends TypeAdapter<IphoneAd> {
  @override
  final int typeId = 0;

  @override
  IphoneAd read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return IphoneAd(
      model: fields[0] as String,
      price: fields[1] as String,
      description: fields[2] as String,
      imagePath: fields[3] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, IphoneAd obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.model)
      ..writeByte(1)
      ..write(obj.price)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.imagePath);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is IphoneAdAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
