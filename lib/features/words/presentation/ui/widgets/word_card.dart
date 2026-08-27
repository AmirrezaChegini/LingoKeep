import 'package:flutter/material.dart';
import 'package:lingo_keep/common_ui/resources/my_text_style.dart';
import 'package:lingo_keep/core/utils/string_ext.dart';
import 'package:lingo_keep/core/widgets/animation/flip_animation.dart';
import 'package:lingo_keep/core/widgets/pop_up_menu/enums/pop_up_enum.dart';
import 'package:lingo_keep/core/widgets/pop_up_menu/my_pop_up_menu.dart';
import 'package:lingo_keep/features/words/domain/entity/word_entity.dart';
import 'package:lingo_keep/features/words/params/words_enums.dart';

class WordCard extends StatelessWidget {
  const WordCard({
    super.key,
    this.word,
    this.width,
    this.height,
    this.showShadow = true,
    this.showMoreIcon = true,
    this.onEdit,
    this.onDelete,
  });

  final WordEntity? word;
  final double? width;
  final double? height;
  final bool showShadow;
  final bool showMoreIcon;
  final void Function({WordEntity? word})? onEdit;
  final void Function({WordEntity? word})? onDelete;

  @override
  Widget build(BuildContext context) {
    return FlipAnimation(
      frontChild: _card(title: word?.word ?? '', cardEnum: .front),
      backChild: _card(title: word?.meaning ?? '', cardEnum: .back),
    );
  }

  Container _card({required String title, required CardEnum cardEnum}) {
    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.only(bottom: 12),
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
          if (cardEnum == CardEnum.front && showMoreIcon)
            PositionedDirectional(
              top: 0,
              end: 0,
              child: MyPopUpMenu(
                backgroundColor: CardEnum.backgroundColor[cardEnum],
                iconColor: CardEnum.textColor[cardEnum],
                onSelected: (popupEnum) {
                  if (popupEnum == PopUpEnum.edit) {
                    onEdit?.call(word: word);
                  } else {
                    onDelete?.call(word: word);
                  }
                },
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              title.toPersianDigit,
              maxLines: 5,
              style: MyTextStyle.semiBold.copyWith(
                fontSize: 18,
                color: CardEnum.textColor[cardEnum],
              ),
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
