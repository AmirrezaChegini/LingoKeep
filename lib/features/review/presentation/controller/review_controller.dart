import 'package:flutter/material.dart';
import 'package:lingo_keep/core/utils/base_status.dart';
import 'package:lingo_keep/features/review/domain/entity/review_entity.dart';
import 'package:lingo_keep/features/review/domain/usecases/get_review_usecase.dart';
import 'package:get/get.dart';
import 'package:lingo_keep/features/review/params/review_params.dart';
import 'package:lingo_keep/features/words/domain/entity/word_entity.dart';

class ReviewController extends GetxController with StateMixin {
  /// ----- Constructor -----
  ReviewController(this._getReviewUseCase);

  @override
  void onInit() {
    super.onInit();
    change('', status: RxStatus.success());
  }

  /// ----- UseCases -----
  final GetReviewUseCase _getReviewUseCase;

  /// ----- Variables -----
  final ReviewEntity reviewEntity = const ReviewEntity();
  final ReviewParams reviewParams = ReviewParams();
  final RxList<WordEntity> words = RxList.generate(20, (index) => WordEntity(
    id: index
  ),);
  final RxInt totalWords = RxInt(4);
  final Map<int, GlobalKey> cardKeys = {};

  /// ------ Controllers ------

  /// ------ Statuses ------
  final Rx<BaseStatus> getReviewStatus = Rx(const BaseInit());

  /// ------ Functions ------
  void removeLastCard() {
    if (words.isNotEmpty) {
      words.removeLast();
    }
  }

  /// ------ Api Calls ------
  Future<void> getReview() async {
    change('', status: RxStatus.loading());
    await _getReviewUseCase(reviewParams).then(
      (value) => value.fold(
        (data) {
          change('', status: RxStatus.success());
        },
        (error) {
          change('', status: RxStatus.error());
        },
      ),
    );
  }
}
