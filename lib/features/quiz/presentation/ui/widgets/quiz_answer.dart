import 'package:flutter/material.dart';
import 'package:lingo_keep/common_ui/resources/my_text_style.dart';
import 'package:lingo_keep/common_ui/theme/my_theme.dart';
import 'package:lingo_keep/core/widgets/animation/press_animation.dart';
import 'package:lingo_keep/core/widgets/shadows/inner_shadow.dart';

class QuizAnswer extends StatelessWidget {
  const QuizAnswer({
    super.key,
    this.answer,
    this.selected = false,
    this.correct,
    required this.onTap,
  });

  final String? answer;
  final bool selected;
  final bool? correct;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressAnimation(
      onTap: onTap,
      child: InnerShadow(
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        shadows: [
          BoxShadow(
            color: context.black.withValues(alpha: 0.25),
            offset: Offset.zero,
            blurRadius: 4,
          ),
        ],
        child: Material(
          type: MaterialType.transparency,
          child: ListTile(
            minTileHeight: 0,
            minVerticalPadding: 0,
            title: Text(answer ?? ''),
            tileColor: context.answerColor,
            selected: selected,
            selectedTileColor: correct ?? false
                ? context.quizSuccess
                : context.quizErrorBG,
            selectedColor: correct ?? false
                ? context.textMain
                : context.quizError,
            titleTextStyle: MyTextStyle.medium.copyWith(fontSize: 16),
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.all(Radius.circular(12)),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 16,
            ),
          ),
        ),
      ),
    );
  }
}
