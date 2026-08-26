import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lingo_keep/core/utils/base_status.dart';
import 'package:lingo_keep/features/review/domain/usecases/get_shuffle_words_usecase.dart';
import 'package:lingo_keep/features/review/params/review_params.dart';
import 'package:lingo_keep/features/words/domain/entity/word_entity.dart';

class ReviewController extends GetxController {
  /// ----- Constructor -----
  ReviewController(this._getShuffleWordsUseCase);

  @override
  void onInit() {
    super.onInit();
    getWords();
  }

  /// ----- UseCases -----
  final GetShuffleWordsUseCase _getShuffleWordsUseCase;

  /// ----- Variables -----
  final RxList<WordEntity> words = RxList.empty();
  ReviewParams reviewParams = ReviewParams();
  final Map<int, GlobalKey> cardKeys = {};
  final List<int> _allFetchedIds = [];

  /// ------ Controllers ------

  /// ------ Statuses ------
  final Rx<BaseStatus> getWordsStatus = Rx(const BaseInit());

  /// ------ Functions ------
  void removeLastCard() {
    if (words.isNotEmpty) {
      words.removeLast();
      if (words.length == 1) {
        getWords();
      }
    }
  }

  /// ------ Api Calls ------
  Future<void> getWords() async {
    if (words.isEmpty) {
      getWordsStatus.value = const BaseLoading();
    }
    reviewParams.skipIds = _allFetchedIds;
    await _getShuffleWordsUseCase(reviewParams).then(
      (value) => value.fold(
        (data) {
          _allFetchedIds.addAll(
            data.map((e) => e.id).whereType<int>(),
          );
          words.insertAll(0, data);
          getWordsStatus.value = const BaseComplete('');
        },
        (error) {
          getWordsStatus.value = BaseError(error.errorMessage);
        },
      ),
    );
  }
}
