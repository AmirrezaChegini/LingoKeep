import 'package:lingo_keep/core/error_handler/my_exception.dart';
import 'package:lingo_keep/core/utils/data_state.dart';
import 'package:lingo_keep/core/utils/usecase.dart';
import 'package:lingo_keep/features/review/domain/repository/review_repository.dart';
import 'package:lingo_keep/features/review/params/review_params.dart';
import 'package:lingo_keep/features/words/domain/entity/word_entity.dart';

class GetShuffleWordsUseCase
    implements UseCase<List<WordEntity>, ReviewParams> {
  final IReviewRepository _repository;

  const GetShuffleWordsUseCase(this._repository);

  @override
  Future<DataState<List<WordEntity>, MyException>> call(ReviewParams params) {
    return _repository.getShuffleWords(params: params);
  }
}
