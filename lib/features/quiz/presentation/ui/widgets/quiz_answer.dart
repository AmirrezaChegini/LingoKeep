import 'package:flutter/material.dart';
import 'package:lingo_keep/common_ui/resources/my_text_style.dart';
import 'package:lingo_keep/common_ui/theme/my_theme.dart';
import 'package:lingo_keep/core/utils/string_ext.dart';
import 'package:lingo_keep/core/widgets/animation/press_animation.dart';
import 'package:lingo_keep/core/widgets/shadows/inner_shadow.dart';

class QuizAnswer extends StatefulWidget {
  const QuizAnswer({
    super.key,
    this.answer,
    this.correctAnswer,
    required this.onTap,
  });

  final String? answer;
  final String? correctAnswer;
  final void Function({required bool isCorrect}) onTap;

  @override
  State<QuizAnswer> createState() => _QuizAnswerState();
}

class _QuizAnswerState extends State<QuizAnswer> {
  bool selected = false;

  @override
  Widget build(BuildContext context) {
    return PressAnimation(
      onTap: () {
        setState(() {
          selected = true;
        });
        widget.onTap.call(isCorrect: widget.answer == widget.correctAnswer);
      },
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
            title: Text(widget.answer.toPersianDigit),
            tileColor: context.answerColor,
            selected: selected,
            selectedTileColor: widget.answer == widget.correctAnswer
                ? context.quizSuccess
                : context.quizErrorBG,
            selectedColor: widget.answer == widget.correctAnswer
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
