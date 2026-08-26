import 'package:lingo_keep/core/error_handler/my_exception.dart';
import 'package:lingo_keep/core/utils/data_state.dart';
import 'package:lingo_keep/features/review/params/review_params.dart';
import 'package:lingo_keep/features/words/domain/entity/word_entity.dart';

abstract class IReviewRepository {
  Future<DataState<List<WordEntity>, MyException>> getShuffleWords({
    required ReviewParams params,
  });
}
