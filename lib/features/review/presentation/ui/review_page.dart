import 'package:flutter/material.dart';
import 'package:lingo_keep/common_ui/resources/my_text_style.dart';
import 'package:lingo_keep/core/widgets/animation/draggable_card.dart';
import 'package:lingo_keep/features/review/presentation/controller/review_controller.dart';
import 'package:get/get.dart';
import 'package:lingo_keep/features/words/domain/entity/word_entity.dart';
import 'package:lingo_keep/features/words/presentation/ui/widgets/word_card.dart';

class ReviewPage extends GetView<ReviewController> {
  const ReviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SizedBox.expand(
          child: Stack(
            alignment: Alignment.center,
            children: [_title(), _cards()],
          ),
        ),
      ),
    );
  }

  Widget _title() {
    return Positioned(
      top: 50,
      child: Obx(
        () => Text(
          '${controller.words.length} / ${controller.totalWords.value}',
          style: MyTextStyle.semiBold.copyWith(fontSize: 24),
        ),
      ),
    );
  }

  Widget _cards() {
    return Obx(() {
      return Stack(
        alignment: Alignment.center,
        children: List.generate(controller.words.length, (index) {
          final WordEntity word = controller.words[index];

          final GlobalKey<State<StatefulWidget>> key = controller.cardKeys
              .putIfAbsent(word.id ?? 0, () => GlobalKey());
          if (controller.words.isNotEmpty) {
            return DraggableCard(
              onDragEnd: controller.removeLastCard,
              child: WordCard(
                key: key,
                word: word.word,
                meaning: word.meaning,
                width: 330,
                height: 350,
                showShadow: index >= controller.words.length - 5,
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
