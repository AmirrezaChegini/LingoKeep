import 'package:hive_ce/hive_ce.dart';
import 'package:lingo_keep/features/quiz/domain/entity/question_entity.dart';

part 'quiz_entity.g.dart';

@HiveType(typeId: 2)
class QuizEntity extends HiveObject {
  @HiveField(0)
  int? id;
  @HiveField(1)
  List<QuestionEntity>? questions;
  @HiveField(2)
  List<QuestionEntity>? correctAnswers;
  @HiveField(3)
  List<QuestionEntity>? wrongAnswers;
  @HiveField(4)
  DateTime? createdAt;

  QuizEntity({
    this.id,
    this.questions,
    this.correctAnswers,
    this.wrongAnswers,
    this.createdAt,
  });
}
