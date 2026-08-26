import 'package:lingo_keep/core/error_handler/my_exception.dart';
import 'package:lingo_keep/core/utils/data_state.dart';
import 'package:lingo_keep/features/quiz/domain/entity/quiz_entity.dart';
import 'package:lingo_keep/features/quiz/params/quiz_params.dart';

abstract class IQuizRepository {
  Future<DataState<QuizEntity, MyException>> createQuiz({
    required QuizParams params,
  });
  Future<DataState<String, MyException>> removeQuiz({
    required QuizParams params,
  });
  Future<DataState<List<QuizEntity>, MyException>> getQuizzes({
    required QuizParams params,
  });
}
