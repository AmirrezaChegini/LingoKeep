import 'package:get/get.dart';
import 'package:lingo_keep/features/quiz/data/datasource/quiz_datasource.dart';
import 'package:lingo_keep/features/quiz/data/repository_impl/quiz_repository_impl.dart';
import 'package:lingo_keep/features/quiz/domain/repository/quiz_repository.dart';
import 'package:lingo_keep/features/quiz/domain/usecases/create_quiz_usecase.dart';
import 'package:lingo_keep/features/quiz/domain/usecases/get_quizzes_usecase.dart';
import 'package:lingo_keep/features/quiz/domain/usecases/remove_quiz_usecase.dart';
import 'package:lingo_keep/features/quiz/presentation/controller/quiz_controller.dart';

class QuizBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<IQuizDatasource>(const QuizDatasourceLocalImpl());
    Get.put<IQuizRepository>(QuizRepositoryImpl(Get.find()));
    Get.put<CreateQuizUseCase>(CreateQuizUseCase(Get.find()));
    Get.put<GetQuizzesUseCase>(GetQuizzesUseCase(Get.find()));
    Get.put<RemoveQuizUseCase>(RemoveQuizUseCase(Get.find()));
    Get.put<QuizController>(QuizController(Get.find(), Get.find(), Get.find()));
  }

  Future<void> deleteBindings() async {
    await Future.wait([
      Get.delete<IQuizDatasource>(),
      Get.delete<IQuizRepository>(),
      Get.delete<CreateQuizUseCase>(),
      Get.delete<GetQuizzesUseCase>(),
      Get.delete<RemoveQuizUseCase>(),
      Get.delete<QuizController>(),
    ]);
  }
}
