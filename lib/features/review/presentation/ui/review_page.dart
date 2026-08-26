import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lingo_keep/core/widgets/animation/draggable_card.dart';
import 'package:lingo_keep/core/widgets/states/empty_state.dart';
import 'package:lingo_keep/features/review/presentation/controller/review_controller.dart';
import 'package:lingo_keep/features/words/domain/entity/word_entity.dart';
import 'package:lingo_keep/features/words/presentation/ui/widgets/word_card.dart';

class ReviewPage extends GetView<ReviewController> {
  const ReviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Obx(() {
          if (controller.words.isEmpty) {
            return const EmptyState();
          } else {
            return _cards();
          }
        }),
      ),
    );
  }

  Widget _cards() {
    return Obx(() {
      final List<WordEntity> words = controller.words;
      return Stack(
        alignment: Alignment.center,
        children: List.generate(words.length, (index) {
          final WordEntity word = words[index];
          final GlobalKey<State<StatefulWidget>> key = controller.cardKeys
              .putIfAbsent(word.id ?? 0, () => GlobalKey());
          if (words.isNotEmpty) {
            return DraggableCard(
              onDragEnd: controller.removeLastCard,
              child: WordCard(
                key: key,
                word: word,
                width: 330,
                height: 350,
                showShadow: index >= words.length - 5,
                showMoreIcon: false,
              ),
            );
          } else {
            return const SizedBox.shrink();
          }
        }),
      );
    });
  }
}
