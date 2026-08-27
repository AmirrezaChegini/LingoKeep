import 'package:flutter/material.dart';
import 'package:lingo_keep/common_ui/resources/my_colors.dart';
import 'package:lingo_keep/common_ui/resources/my_text_style.dart';
import 'package:lingo_keep/common_ui/theme/my_theme.dart';
import 'package:lingo_keep/core/utils/date_time_ext.dart';
import 'package:lingo_keep/core/utils/my_localization.dart';
import 'package:lingo_keep/core/utils/string_ext.dart';
import 'package:lingo_keep/features/quiz/domain/entity/quiz_entity.dart';

class QuizHistoryItem extends StatelessWidget {
  const QuizHistoryItem({
    super.key,
    required this.quiz,
    required this.onDismissed,
  });

  final QuizEntity quiz;
  final void Function(DismissDirection dismissDirection)? onDismissed;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: UniqueKey(),
      onDismissed: onDismissed,
      direction: DismissDirection.horizontal,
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
                  '${context.translate.quiz} - ${quiz.id ?? ''}'.toPersianDigit,
                  style: MyTextStyle.semiBold.copyWith(fontSize: 16),
                ),
                Text(
                  '${context.translate.correct_answers}: ${quiz.correctAnswers?.length ?? 0}'.toPersianDigit,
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
                  quiz.createdAt.toFormattedString.toPersianDigit,
                  style: MyTextStyle.regular.copyWith(
                    fontSize: 10,
                    color: context.textMuted,
                  ),
                ),
                Text(
                  '${context.translate.wrong_answers}: ${quiz.wrongAnswers?.length ?? 0}'.toPersianDigit,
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
