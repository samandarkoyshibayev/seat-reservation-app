// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seat_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SeatModelAdapter extends TypeAdapter<SeatModel> {
  @override
  final typeId = 1;

  @override
  SeatModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SeatModel(
      id: fields[0] as String,
      index: (fields[1] as num).toInt(),
      status: fields[2] as SeatStatusModel,
      lockedBy: fields[3] as String?,
      lockExpirationTime: fields[4] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, SeatModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.index)
      ..writeByte(2)
      ..write(obj.status)
      ..writeByte(3)
      ..write(obj.lockedBy)
      ..writeByte(4)
      ..write(obj.lockExpirationTime);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SeatModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class SeatStatusModelAdapter extends TypeAdapter<SeatStatusModel> {
  @override
  final typeId = 0;

  @override
  SeatStatusModel read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return SeatStatusModel.available;
      case 1:
        return SeatStatusModel.locked;
      case 2:
        return SeatStatusModel.reserved;
      default:
        return SeatStatusModel.available;
    }
  }

  @override
  void write(BinaryWriter writer, SeatStatusModel obj) {
    switch (obj) {
      case SeatStatusModel.available:
        writer.writeByte(0);
      case SeatStatusModel.locked:
        writer.writeByte(1);
      case SeatStatusModel.reserved:
        writer.writeByte(2);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SeatStatusModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
