import 'package:lingo_keep/features/review/data/datasource/review_datasource.dart';
import 'package:lingo_keep/features/review/data/repository_impl/review_repository_impl.dart';
import 'package:lingo_keep/features/review/domain/repository/review_repository.dart';
import 'package:lingo_keep/features/review/domain/usecases/get_review_usecase.dart';
import 'package:lingo_keep/features/review/presentation/controller/review_controller.dart';
import 'package:get/get.dart';

class ReviewBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<IReviewDatasource>(ReviewDatasourceImpl(Get.find()));
    Get.put<IReviewRepository>(ReviewRepositoryImpl(Get.find()));
    Get.put<GetReviewUseCase>(GetReviewUseCase(Get.find()));
    Get.put<ReviewController>(ReviewController(Get.find()));
  }

  Future<void> deleteBindings() async {
    await Future.wait([
      Get.delete<IReviewDatasource>(),
      Get.delete<IReviewRepository>(),
      Get.delete<GetReviewUseCase>(),
      Get.delete<ReviewController>(),
    ]);
  }
}
