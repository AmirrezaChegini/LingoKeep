// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz_entity.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class QuizEntityAdapter extends TypeAdapter<QuizEntity> {
  @override
  final typeId = 2;

  @override
  QuizEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return QuizEntity(
      id: (fields[0] as num?)?.toInt(),
      questions: (fields[1] as List?)?.cast<QuestionEntity>(),
      correctAnswers: (fields[2] as List?)?.cast<QuestionEntity>(),
      wrongAnswers: (fields[3] as List?)?.cast<QuestionEntity>(),
      createdAt: fields[4] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, QuizEntity obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.questions)
      ..writeByte(2)
      ..write(obj.correctAnswers)
      ..writeByte(3)
      ..write(obj.wrongAnswers)
      ..writeByte(4)
      ..write(obj.createdAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QuizEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
