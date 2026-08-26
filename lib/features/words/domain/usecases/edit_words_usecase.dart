import 'package:lingo_keep/core/error_handler/my_exception.dart';
import 'package:lingo_keep/core/utils/usecase.dart';
import 'package:lingo_keep/core/utils/data_state.dart';
import 'package:lingo_keep/features/words/domain/entity/word_entity.dart';
import 'package:lingo_keep/features/words/domain/repository/words_repository.dart';
import 'package:lingo_keep/features/words/params/words_params.dart';

class EditWordsUseCase implements UseCase<WordEntity, WordsParams> {
  final IWordsRepository _repository;

  const EditWordsUseCase(this._repository);

  @override
  Future<DataState<WordEntity, MyException>> call(WordsParams params) {
    return _repository.editWord(params: params);
  }
}
