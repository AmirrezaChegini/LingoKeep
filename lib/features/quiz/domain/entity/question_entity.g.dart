// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_entity.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class QuestionEntityAdapter extends TypeAdapter<QuestionEntity> {
  @override
  final typeId = 1;

  @override
  QuestionEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return QuestionEntity(
      id: (fields[0] as num?)?.toInt(),
      title: fields[1] as String?,
      answers: (fields[2] as List?)?.cast<String>(),
      correctAnswer: fields[3] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, QuestionEntity obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.answers)
      ..writeByte(3)
      ..write(obj.correctAnswer);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QuestionEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
