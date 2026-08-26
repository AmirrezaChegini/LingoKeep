import 'package:flutter/material.dart';
import 'package:lingo_keep/common_ui/resources/my_assets.dart';
import 'package:lingo_keep/common_ui/resources/my_text_style.dart';
import 'package:lingo_keep/core/utils/my_localization.dart';

class EmptyQuizState extends StatelessWidget {
  const EmptyQuizState({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 16,
        children: [
           const Image(
            image: AssetImage(MyAssets.emptyQuiz),
            height: 250,
            width: 250,
            fit: BoxFit.contain,
          ),
          Text(
            context.translate.empty_quiz_title,
            textAlign: TextAlign.center,
            style: MyTextStyle.bold.copyWith(fontSize: 26),
          ),
          Text(
            context.translate.empty_quiz_desc,
            textAlign: TextAlign.center,
            style: MyTextStyle.regular.copyWith(fontSize: 17),
          ),
        ],
      ),
    );
  }
}
