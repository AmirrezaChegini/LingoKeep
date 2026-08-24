import 'package:flutter/material.dart';
import 'package:lingo_keep/common_ui/resources/my_text_style.dart';
import 'package:lingo_keep/core/widgets/animation/flip_animation.dart';
import 'package:lingo_keep/features/words/params/words_enums.dart';

class WordCard extends StatelessWidget {
  const WordCard({
    super.key,
    this.word,
    this.meaning,
    this.width,
    this.height,
    this.showShadow = true,
  });

  final String? word;
  final String? meaning;
  final double? width;
  final double? height;
  final bool showShadow;

  @override
  Widget build(BuildContext context) {
    return FlipAnimation(
      frontChild: _card(title: word ?? '', cardEnum: .front),
      backChild: _card(title: meaning ?? '', cardEnum: .back),
    );
  }

  Container _card({required String title, required CardEnum cardEnum}) {
    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(16)),
        color: CardEnum.backgroundColor[cardEnum],
        boxShadow: !showShadow
            ? null
            : [CardEnum.shadow[cardEnum] ?? const BoxShadow()],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Text(
            title,
            maxLines: 5,
            style: MyTextStyle.semiBold.copyWith(
              fontSize: 18,
              color: CardEnum.textColor[cardEnum],
            ),
          ),
          Positioned(
            bottom: 0,
            child: Text(
              CardEnum.tr[cardEnum] ?? '',
              style: MyTextStyle.medium.copyWith(
                fontSize: 12,
                color: CardEnum.subTextColor[cardEnum],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
