import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lingo_keep/core/widgets/gap.dart';
import 'package:lingo_keep/core/widgets/states/empty_quiz_state.dart';
import 'package:lingo_keep/features/quiz/presentation/controller/quiz_controller.dart';
import 'package:lingo_keep/features/quiz/presentation/ui/widgets/quiz_history_item.dart';
import 'package:lingo_keep/features/words/presentation/ui/widgets/word_fab.dart';

class HistoryQuizPage extends GetView<QuizController> {
  const HistoryQuizPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: WordFab(onTap: controller.createQuiz),
      body: SafeArea(
        child: Obx(() {
          if (controller.quizzes.isEmpty) {
            return const EmptyQuizState();
          } else {
            return _list();
          }
        }),
      ),
    );
  }

  ListView _list() {
    return ListView.separated(
      itemCount: controller.quizzes.length,
      padding: const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 80),
      separatorBuilder: (context, index) => 12.0.gapHeight,
      itemBuilder: (context, index) => QuizHistoryItem(
        quiz: controller.quizzes[index],
        onDismissed: (dismissDirection) {
          controller.removeQuiz(chooseQuiz: controller.quizzes[index]);
        },
      ),
    );
  }
}
