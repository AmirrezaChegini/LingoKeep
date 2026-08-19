import 'package:lingo_keep/features/quiz/domain/entity/quiz_entity.dart';

class QuizModel extends QuizEntity {
  const QuizModel({
    super.id,
  });

  factory QuizModel.fromJson(Map<String, dynamic> json) {
    return QuizModel(
      id: json['id'],
    );
  }
}
