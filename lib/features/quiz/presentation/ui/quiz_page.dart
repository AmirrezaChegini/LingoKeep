import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lingo_keep/core/widgets/gap.dart';
import 'package:lingo_keep/core/widgets/progress/my_linear_progress.dart';
import 'package:lingo_keep/features/quiz/domain/entity/question_entity.dart';
import 'package:lingo_keep/features/quiz/presentation/controller/quiz_controller.dart';
import 'package:lingo_keep/features/quiz/presentation/ui/widgets/quiz_answer.dart';
import 'package:lingo_keep/features/quiz/presentation/ui/widgets/quiz_question.dart';
import 'package:lingo_keep/features/words/presentation/ui/widgets/word_add_app_bar.dart';

class QuizPage extends GetView<QuizController> {
  const QuizPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        controller.addQuizToList();
      },
      child: Scaffold(
        appBar: const WordAddAppBar(),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                20.0.gapHeight,
                _progress(),
                32.0.gapHeight,
                _question(),
                50.0.gapHeight,
                _answers(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _progress() {
    return Obx(
      () => MyLinearProgress(
        maxValue: controller.quiz.value.questions?.length,
        currentValue: controller.questionIndex.value,
      ),
    );
  }

  Widget _question() {
    return Obx(() {
      final List<QuestionEntity> questions =
          controller.quiz.value.questions ?? [];
      final int index = controller.questionIndex.value;
      return QuizQuestion(question: questions[index].title);
    });
  }

  Widget _answers() {
    return Obx(() {
      final List<QuestionEntity> questions =
          controller.quiz.value.questions ?? [];
      final int index = controller.questionIndex.value;
      final QuestionEntity question = questions[index];
      final List<String> answers = question.answers ?? [];
      return ListView.separated(
        itemCount: answers.length,
        separatorBuilder: (context, index) => 12.0.gapHeight,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) => QuizAnswer(
          key: UniqueKey(),
          onTap: controller.chooseAnswer,
          answer: answers[index],
          correctAnswer: question.correctAnswer,
        ),
      );
    });
  }
}
