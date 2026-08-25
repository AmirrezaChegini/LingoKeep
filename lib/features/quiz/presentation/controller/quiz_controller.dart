import 'package:lingo_keep/core/routers/my_routes.dart';
import 'package:lingo_keep/core/utils/base_status.dart';
import 'package:lingo_keep/features/quiz/domain/entity/quiz_entity.dart';
import 'package:lingo_keep/features/quiz/domain/usecases/get_quiz_usecase.dart';
import 'package:get/get.dart';
import 'package:lingo_keep/features/quiz/params/quiz_params.dart';

class QuizController extends GetxController with StateMixin {
  /// ----- Constructor -----
  QuizController(this._getQuizUseCase);

  @override
  void onInit() {
    super.onInit();
    change('', status: RxStatus.success());
  }

  /// ----- UseCases -----
  final GetQuizUseCase _getQuizUseCase;

  /// ----- Variables -----
  QuizEntity quizEntity = const QuizEntity();

  QuizParams quizParams = QuizParams();

  /// ------ Controllers ------

  /// ------ Statuses ------
  final Rx<BaseStatus> getQuizStatus = Rx(const BaseInit());

  /// ------ Functions ------
  void goToQuizPage() {
    Get.toNamed(Routes.quizPage);
  }

  /// ------ Api Calls ------
  Future<void> getQuiz() async {
    change('', status: RxStatus.loading());
    await _getQuizUseCase(quizParams).then(
      (value) => value.fold(
        (data) {
          quizEntity = data;
          change('', status: RxStatus.success());
        },
        (error) {
          change('', status: RxStatus.error());
        },
      ),
    );
  }
}
