import 'package:lingo_keep/core/error_handler/my_exception.dart';
import 'package:lingo_keep/core/utils/data_state.dart';
import 'package:lingo_keep/core/utils/usecase.dart';
import 'package:lingo_keep/features/quiz/domain/entity/quiz_entity.dart';
import 'package:lingo_keep/features/quiz/domain/repository/quiz_repository.dart';
import 'package:lingo_keep/features/quiz/params/quiz_params.dart';

class GetQuizzesUseCase implements UseCase<List<QuizEntity>, QuizParams> {
  final IQuizRepository _repository;

  const GetQuizzesUseCase(this._repository);

  @override
  Future<DataState<List<QuizEntity>, MyException>> call(QuizParams params) {
    return _repository.getQuizzes(params: params);
  }
}
