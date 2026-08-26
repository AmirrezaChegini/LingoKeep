import 'package:get/get.dart';
import 'package:lingo_keep/core/routers/my_routes.dart';
import 'package:lingo_keep/core/utils/my_localization.dart';
import 'package:lingo_keep/core/widgets/snackbar/show_snackbar.dart';
import 'package:lingo_keep/features/quiz/domain/entity/question_entity.dart';
import 'package:lingo_keep/features/quiz/domain/entity/quiz_entity.dart';
import 'package:lingo_keep/features/quiz/domain/usecases/create_quiz_usecase.dart';
import 'package:lingo_keep/features/quiz/domain/usecases/get_quizzes_usecase.dart';
import 'package:lingo_keep/features/quiz/domain/usecases/remove_quiz_usecase.dart';
import 'package:lingo_keep/features/quiz/params/quiz_params.dart';

class QuizController extends GetxController {
  /// ----- Constructor -----
  QuizController(
    this._createQuizUseCase,
    this._getQuizzesUseCase,
    this._removeQuizUseCase,
  );

  @override
  void onInit() {
    super.onInit();
    getQuizzes();
  }

  /// ----- UseCases -----
  final CreateQuizUseCase _createQuizUseCase;
  final GetQuizzesUseCase _getQuizzesUseCase;
  final RemoveQuizUseCase _removeQuizUseCase;

  /// ----- Variables -----
  final RxList<QuizEntity> quizzes = RxList.empty();
  final Rx<QuizEntity> quiz = Rx(QuizEntity());
  final RxInt questionIndex = RxInt(0);

  QuizParams quizParams = QuizParams();

  /// ------ Controllers ------

  /// ------ Statuses ------

  /// ------ Functions ------
  Future<void> chooseAnswer({required bool isCorrect}) async {
    final QuizEntity currentQuiz = quiz.value;
    final int index = questionIndex.value;
    final List<QuestionEntity> questions = currentQuiz.questions ?? [];

    if (index < questions.length) {
      final QuestionEntity question = questions[index];

      if (isCorrect) {
        currentQuiz.correctAnswers ??= [];
        if (!currentQuiz.correctAnswers!.contains(question)) {
          currentQuiz.correctAnswers!.add(question);
        }
      } else {
        currentQuiz.wrongAnswers ??= [];
        if (!currentQuiz.wrongAnswers!.contains(question)) {
          currentQuiz.wrongAnswers!.add(question);
        }
      }
      await currentQuiz.save();
    }

    await Future.delayed(const Duration(seconds: 1));
    if (questionIndex.value < (currentQuiz.questions?.length ?? 0) - 1) {
      questionIndex.value++;
    } else {
      Get.back();
      addQuizToList();
    }
  }

  void addQuizToList() {
    quizzes.add(quiz.value);
  }

  /// ------ Api Calls ------
  Future<void> createQuiz() async {
    await _createQuizUseCase(quizParams).then(
      (value) => value.fold(
        (data) {
          quiz.value = data;
          Get.toNamed(Routes.quizPage);
          questionIndex.value = 0;
        },
        (error) {
          showMySnackBar(title: Get.context!.translate.create_quiz_error);
        },
      ),
    );
  }

  Future<void> getQuizzes() async {
    await _getQuizzesUseCase(quizParams).then(
      (value) => value.fold(
        (data) {
          quizzes.value = data;
        },
        (error) {
          showMySnackBar(title: Get.context!.translate.create_quiz_error);
        },
      ),
    );
  }

  Future<void> removeQuiz({required QuizEntity chooseQuiz}) async {
    quizParams.quiz = chooseQuiz;
    await _removeQuizUseCase(quizParams).then(
      (value) => value.fold(
        (data) {
          quizzes.remove(chooseQuiz);
        },
        (error) {
          showMySnackBar(title: Get.context!.translate.create_quiz_error);
        },
      ),
    );
  }
}
