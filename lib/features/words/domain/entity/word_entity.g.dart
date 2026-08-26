// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'word_entity.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class WordEntityAdapter extends TypeAdapter<WordEntity> {
  @override
  final typeId = 0;

  @override
  WordEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return WordEntity(
      id: (fields[0] as num?)?.toInt(),
      word: fields[1] as String?,
      meaning: fields[2] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, WordEntity obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.word)
      ..writeByte(2)
      ..write(obj.meaning);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WordEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
