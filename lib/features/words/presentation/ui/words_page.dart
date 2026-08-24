import 'package:flutter/material.dart';
import 'package:lingo_keep/features/words/presentation/controller/words_controller.dart';
import 'package:get/get.dart';
import 'package:lingo_keep/features/words/presentation/ui/widgets/word_fab.dart';
import 'package:lingo_keep/features/words/presentation/ui/widgets/word_app_bar.dart';
import 'package:lingo_keep/features/words/presentation/ui/widgets/word_card.dart';

class WordsPage extends GetView<WordsController> {
  const WordsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const WordAppbar(),
      floatingActionButton: WordFab(
        onTap: () {},
      ),
      body: GridView.builder(
        itemCount: 20,
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.875,
        ),
        itemBuilder: (context, index) =>
            const WordCard(word: 'Example', meaning: 'مثال'),
      ),
    );
  }
}
