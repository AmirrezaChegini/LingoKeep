import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lingo_keep/core/widgets/gap.dart';
import 'package:lingo_keep/core/widgets/progress/my_linear_progress.dart';
import 'package:lingo_keep/features/quiz/presentation/controller/quiz_controller.dart';
import 'package:lingo_keep/features/quiz/presentation/ui/widgets/quiz_answer.dart';
import 'package:lingo_keep/features/quiz/presentation/ui/widgets/quiz_question.dart';
import 'package:lingo_keep/features/words/presentation/ui/widgets/word_add_app_bar.dart';

class QuizPage extends GetView<QuizController> {
  const QuizPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const WordAddAppBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              20.0.gapHeight,
              const MyLinearProgress(progress: 20 / 20),
              32.0.gapHeight,
              const QuizQuestion(),
              50.0.gapHeight,
              _answers(),
            ],
          ),
        ),
      ),
    );
  }

  ListView _answers() {
    return ListView.separated(
      itemCount: 4,
      separatorBuilder: (context, index) => 12.0.gapHeight,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) => QuizAnswer(
        onTap: () {},
        answer: 'asdasd',
        selected: false,
        correct: true,
      ),
    );
  }
}
