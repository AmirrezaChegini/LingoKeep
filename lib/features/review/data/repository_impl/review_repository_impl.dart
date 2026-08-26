import 'package:flutter/foundation.dart';
import 'package:lingo_keep/core/error_handler/my_exception.dart';
import 'package:lingo_keep/core/utils/data_state.dart';
import 'package:lingo_keep/features/review/data/datasource/review_datasource.dart';
import 'package:lingo_keep/features/review/domain/repository/review_repository.dart';
import 'package:lingo_keep/features/review/params/review_params.dart';
import 'package:lingo_keep/features/words/domain/entity/word_entity.dart';

class ReviewRepositoryImpl implements IReviewRepository {
  final IReviewDatasource _datasource;

  const ReviewRepositoryImpl(this._datasource);

  @override
  Future<DataState<List<WordEntity>, MyException>> getShuffleWords({
    required ReviewParams params,
  }) async {
    try {
      final List<WordEntity> response = await _datasource.getShuffleWords(
        params: params,
      );
      return DataState.success(response);
    } on MyException catch (e) {
      return DataState.error(e);
    } catch (e) {
      if (kDebugMode) {
        rethrow;
      } else {
        return DataState.error(MyException(errorMessage: '$e'));
      }
    }
  }
}
