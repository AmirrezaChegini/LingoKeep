import 'package:flutter/material.dart';
import 'package:lingo_keep/common_ui/resources/my_colors.dart';
import 'package:lingo_keep/common_ui/resources/my_text_style.dart';
import 'package:lingo_keep/common_ui/theme/my_theme.dart';
import 'package:lingo_keep/core/utils/my_localization.dart';
import 'package:lingo_keep/core/utils/screen_size.dart';
import 'package:lingo_keep/core/widgets/animation/press_animation.dart';

class WordAddButton extends StatelessWidget {
  const WordAddButton({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressAnimation(
      onTap: onTap,
      child: Container(
        height: 54,
        width: context.widthScreen,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(16)),
          gradient: MyColors.buttonGradient,
        ),
        child: Text(
          context.translate.submit,
          style: MyTextStyle.semiBold.copyWith(
            fontSize: 18,
            color: context.white,
          ),
        ),
      ),
    );
  }
}
