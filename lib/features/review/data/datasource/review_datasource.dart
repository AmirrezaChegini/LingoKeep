import 'package:hive_ce/hive_ce.dart';
import 'package:lingo_keep/core/constants/my_constants.dart';
import 'package:lingo_keep/features/review/params/review_params.dart';
import 'package:lingo_keep/features/words/domain/entity/word_entity.dart';

abstract class IReviewDatasource {
  Future<List<WordEntity>> getShuffleWords({required ReviewParams params});
}

class ReviewDatasourceLocalImpl implements IReviewDatasource {
  const ReviewDatasourceLocalImpl();

  @override
  Future<List<WordEntity>> getShuffleWords({
    required ReviewParams params,
  }) async {
    try {
      final Box<WordEntity> wordBox = Hive.box(MyConstants.wordBox);
      List<dynamic> availableKeys = wordBox.keys.toList();

      if (params.skipIds != null && params.skipIds!.isNotEmpty) {
        final skipSet = params.skipIds!.toSet();
        availableKeys = availableKeys
            .where((key) => !skipSet.contains(key))
            .toList();
      }

      availableKeys.shuffle();

      final List<WordEntity> wordList = availableKeys
          .take(5)
          .map((key) => wordBox.get(key))
          .whereType<WordEntity>()
          .toList();
      return wordList;
    } catch (_) {
      rethrow;
    }
  }
}
