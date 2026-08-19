import 'package:lingo_keep/core/utils/base_status.dart';
import 'package:lingo_keep/features/review/domain/entity/review_entity.dart';
import 'package:lingo_keep/features/review/domain/usecases/get_review_usecase.dart';
import 'package:get/get.dart';
import 'package:lingo_keep/features/review/params/review_params.dart';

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
  ReviewEntity reviewEntity = const ReviewEntity();

  ReviewParams reviewParams = ReviewParams();

  /// ------ Controllers ------

  /// ------ Statuses ------
  final Rx<BaseStatus> getReviewStatus = Rx(const BaseInit());

  /// ------ Functions ------

  /// ------ Api Calls ------
  Future<void> getReview() async {
    change('', status: RxStatus.loading());
    await _getReviewUseCase(reviewParams).then(
      (value) => value.fold(
        (data) {
          reviewEntity = data;
          change('', status: RxStatus.success());
        },
        (error) {
          change('', status: RxStatus.error());
        },
      ),
    );
  }
}
