import 'package:lingo_keep/core/error_handler/my_exception.dart';
import 'package:lingo_keep/core/utils/data_state.dart';
import 'package:lingo_keep/features/words/domain/entity/word_entity.dart';
import 'package:lingo_keep/features/words/params/words_params.dart';

abstract class IWordsRepository {
  Future<DataState<List<WordEntity>, MyException>> getWords({
    required WordsParams params,
  });
  Future<DataState<List<WordEntity>, MyException>> searchWords({
    required WordsParams params,
  });
  Future<DataState<WordEntity, MyException>> addWord({
    required WordsParams params,
  });
  Future<DataState<WordEntity, MyException>> editWord({
    required WordsParams params,
  });
  Future<DataState<String, MyException>> deleteWord({
    required WordsParams params,
  });
}
