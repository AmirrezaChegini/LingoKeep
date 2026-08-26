import 'package:lingo_keep/core/error_handler/my_exception.dart';
import 'package:lingo_keep/core/utils/data_state.dart';
import 'package:lingo_keep/core/utils/usecase.dart';
import 'package:lingo_keep/features/words/domain/entity/word_entity.dart';
import 'package:lingo_keep/features/words/domain/repository/words_repository.dart';
import 'package:lingo_keep/features/words/params/words_params.dart';

class SearchWordsUseCase implements UseCase<List<WordEntity>, WordsParams> {
  final IWordsRepository _repository;

  const SearchWordsUseCase(this._repository);

  @override
  Future<DataState<List<WordEntity>, MyException>> call(WordsParams params) {
    return _repository.searchWords(params: params);
  }
}
