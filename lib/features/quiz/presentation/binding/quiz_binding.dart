import 'package:lingo_keep/features/quiz/data/datasource/quiz_datasource.dart';
import 'package:lingo_keep/features/quiz/data/repository_impl/quiz_repository_impl.dart';
import 'package:lingo_keep/features/quiz/domain/repository/quiz_repository.dart';
import 'package:lingo_keep/features/quiz/domain/usecases/get_quiz_usecase.dart';
import 'package:lingo_keep/features/quiz/presentation/controller/quiz_controller.dart';
import 'package:get/get.dart';

class QuizBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<IQuizDatasource>(QuizDatasourceImpl(Get.find()));
    Get.put<IQuizRepository>(QuizRepositoryImpl(Get.find()));
    Get.put<GetQuizUseCase>(GetQuizUseCase(Get.find()));
    Get.put<QuizController>(QuizController(Get.find()));
  }

  Future<void> deleteBindings() async {
    await Future.wait([
      Get.delete<IQuizDatasource>(),
      Get.delete<IQuizRepository>(),
      Get.delete<GetQuizUseCase>(),
      Get.delete<QuizController>(),
    ]);
  }
}
