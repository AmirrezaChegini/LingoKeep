import 'package:lingo_keep/core/error_handler/my_exception.dart';
import 'package:lingo_keep/core/utils/data_state.dart';
import 'package:lingo_keep/core/utils/usecase.dart';
import 'package:lingo_keep/features/quiz/domain/repository/quiz_repository.dart';
import 'package:lingo_keep/features/quiz/params/quiz_params.dart';

class RemoveQuizUseCase implements UseCase<String, QuizParams> {
  final IQuizRepository _repository;

  const RemoveQuizUseCase(this._repository);

  @override
  Future<DataState<String, MyException>> call(QuizParams params) {
    return _repository.removeQuiz(params: params);
  }
}
