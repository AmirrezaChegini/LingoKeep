import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lingo_keep/core/widgets/states/empty_state.dart';
import 'package:lingo_keep/features/words/domain/entity/word_entity.dart';
import 'package:lingo_keep/features/words/presentation/controller/words_controller.dart';
import 'package:lingo_keep/features/words/presentation/ui/widgets/word_app_bar.dart';
import 'package:lingo_keep/features/words/presentation/ui/widgets/word_card.dart';
import 'package:lingo_keep/features/words/presentation/ui/widgets/word_fab.dart';

class WordsPage extends GetView<WordsController> {
  const WordsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: WordAppbar(controller: controller.searchController),
      floatingActionButton: WordFab(onTap: controller.goToAddPage),
      body: Obx(() {
        if (controller.words.isEmpty) {
          return const EmptyState();
        } else {
          return _list();
        }
      }),
    );
  }

  Widget _list() {
    final List<WordEntity> words = controller.showSearchList.value
        ? controller.searchWordList
        : controller.words;
    return GridView.builder(
      itemCount: words.length,
      padding: const EdgeInsets.all(16),
      controller: controller.scrollController,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.875,
      ),
      itemBuilder: (context, index) => WordCard(
        word: words[index],
        onEdit: controller.goToAddPage,
        onDelete: controller.deleteWord,
      ),
    );
  }
}
