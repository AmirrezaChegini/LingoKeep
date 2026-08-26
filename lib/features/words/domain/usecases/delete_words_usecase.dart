import 'package:lingo_keep/core/error_handler/my_exception.dart';
import 'package:lingo_keep/core/utils/usecase.dart';
import 'package:lingo_keep/core/utils/data_state.dart';
import 'package:lingo_keep/features/words/domain/repository/words_repository.dart';
import 'package:lingo_keep/features/words/params/words_params.dart';

class DeleteWordsUseCase implements UseCase<String, WordsParams> {
  final IWordsRepository _repository;

  const DeleteWordsUseCase(this._repository);

  @override
  Future<DataState<String, MyException>> call(WordsParams params) {
    return _repository.deleteWord(params: params);
  }
}
