import 'package:flutter/material.dart';
import 'package:lingo_keep/common_ui/resources/my_colors.dart';
import 'package:lingo_keep/common_ui/theme/my_theme.dart';
import 'package:lingo_keep/core/widgets/animation/press_animation.dart';

class WordFab extends StatelessWidget {
  const WordFab({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressAnimation(
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(16)),
          color: context.primaryColor,
          boxShadow: [MyColors.buttonGlowShadow],
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(12)),
            gradient: MyColors.buttonGradient,
            boxShadow: [
              BoxShadow(
                color: context.black.withValues(alpha: 0.5),
                offset: Offset.zero,
                blurRadius: 6,
              ),
            ],
          ),
          child: Icon(Icons.add, color: context.white),
        ),
      ),
    );
  }
}
