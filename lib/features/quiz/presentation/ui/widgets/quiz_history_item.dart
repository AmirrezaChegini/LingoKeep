import 'package:flutter/material.dart';
import 'package:lingo_keep/common_ui/resources/my_colors.dart';
import 'package:lingo_keep/common_ui/resources/my_text_style.dart';
import 'package:lingo_keep/common_ui/theme/my_theme.dart';
import 'package:lingo_keep/core/utils/date_time_ext.dart';
import 'package:lingo_keep/core/utils/my_localization.dart';
import 'package:lingo_keep/core/widgets/animation/press_animation.dart';

class QuizHistoryItem extends StatelessWidget {
  const QuizHistoryItem({
    super.key,
    this.quizID,
    this.correctAnswers,
    this.wrongAnswers,
    this.dateTime,
    required this.onTap,
  });

  final int? quizID;
  final int? correctAnswers;
  final int? wrongAnswers;
  final DateTime? dateTime;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressAnimation(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: context.backgroundCard,
          boxShadow: [MyColors.softCardShadow],
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  '${context.translate.quiz} - ${quizID ?? ''}',
                  style: MyTextStyle.semiBold.copyWith(fontSize: 16),
                ),
                Text(
                  '${context.translate.correct_answers}: ${correctAnswers ?? 0}',
                  style: MyTextStyle.medium.copyWith(
                    fontSize: 10,
                    color: context.quizSuccess,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  dateTime.toFormattedString,
                  style: MyTextStyle.regular.copyWith(
                    fontSize: 10,
                    color: context.textMuted,
                  ),
                ),
                Text(
                  '${context.translate.wrong_answers}: ${wrongAnswers ?? 0}',
                  style: MyTextStyle.medium.copyWith(
                    fontSize: 10,
                    color: context.quizError,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
