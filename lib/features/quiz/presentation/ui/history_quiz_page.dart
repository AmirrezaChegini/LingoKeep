import 'package:flutter/material.dart';
import 'package:lingo_keep/core/widgets/gap.dart';
import 'package:lingo_keep/features/quiz/presentation/controller/quiz_controller.dart';
import 'package:get/get.dart';
import 'package:lingo_keep/features/quiz/presentation/ui/widgets/quiz_history_item.dart';
import 'package:lingo_keep/features/words/presentation/ui/widgets/word_fab.dart';

class HistoryQuizPage extends GetView<QuizController> {
  const HistoryQuizPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: WordFab(onTap: controller.goToQuizPage),
      body: SafeArea(
        child: ListView.separated(
          itemCount: 3,
          padding: const EdgeInsets.all(16),
          separatorBuilder: (context, index) => 12.0.gapHeight,
          itemBuilder: (context, index) => QuizHistoryItem(onTap: () {}),
        ),
      ),
    );
  }
}
