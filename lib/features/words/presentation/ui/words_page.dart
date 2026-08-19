import 'package:flutter/material.dart';
import 'package:lingo_keep/features/words/presentation/controller/words_controller.dart';
import 'package:get/get.dart';

class WordsPage extends GetView<WordsController> {
  const WordsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Words Page')),
    );
  }
}
