import 'package:get/get.dart';
import 'package:lingo_keep/features/review/data/datasource/review_datasource.dart';
import 'package:lingo_keep/features/review/data/repository_impl/review_repository_impl.dart';
import 'package:lingo_keep/features/review/domain/repository/review_repository.dart';
import 'package:lingo_keep/features/review/domain/usecases/get_shuffle_words_usecase.dart';
import 'package:lingo_keep/features/review/presentation/controller/review_controller.dart';

class ReviewBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<IReviewDatasource>(const ReviewDatasourceLocalImpl());
    Get.put<IReviewRepository>(ReviewRepositoryImpl(Get.find()));
    Get.put<GetShuffleWordsUseCase>(GetShuffleWordsUseCase(Get.find()));
    Get.put<ReviewController>(ReviewController(Get.find()));
  }

  Future<void> deleteBindings() async {
    await Future.wait([
      Get.delete<IReviewDatasource>(),
      Get.delete<IReviewRepository>(),
      Get.delete<GetShuffleWordsUseCase>(),
      Get.delete<ReviewController>(),
    ]);
  }
}
