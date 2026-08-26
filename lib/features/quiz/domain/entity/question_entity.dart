import 'package:hive_ce/hive_ce.dart';

part 'question_entity.g.dart';

@HiveType(typeId: 1)
class QuestionEntity extends HiveObject {
  @HiveField(0)
  int? id;
  @HiveField(1)
  String? title;
  @HiveField(2)
  List<String>? answers;
  @HiveField(3)
  String? correctAnswer;

  QuestionEntity({this.id, this.title, this.answers, this.correctAnswer});
}
