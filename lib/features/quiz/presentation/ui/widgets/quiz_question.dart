import 'package:flutter/material.dart';
import 'package:lingo_keep/common_ui/resources/my_text_style.dart';
import 'package:lingo_keep/common_ui/theme/my_theme.dart';
import 'package:lingo_keep/core/utils/screen_size.dart';
import 'package:lingo_keep/core/utils/string_ext.dart';

class QuizQuestion extends StatelessWidget {
  const QuizQuestion({super.key, this.question});

  final String? question;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      width: context.widthScreen,
      alignment: Alignment.center,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: context.backgroundCard,
        border: Border.all(width: 1, color: context.white),
      ),
      child: Text(
        question.toPersianDigit,
        maxLines: 5,
        textAlign: TextAlign.center,
        style: MyTextStyle.semiBold.copyWith(fontSize: 24),
      ),
    );
  }
}
