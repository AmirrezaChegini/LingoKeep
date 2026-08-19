import 'package:flutter/material.dart';
import 'package:lingo_keep/features/quiz/presentation/controller/quiz_controller.dart';
import 'package:get/get.dart';

class QuizPage extends GetView<QuizController> {
  const QuizPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Quiz Page'),),
    );
  }
}
