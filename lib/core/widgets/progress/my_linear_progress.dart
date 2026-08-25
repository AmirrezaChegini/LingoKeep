import 'package:flutter/material.dart';
import 'package:lingo_keep/common_ui/resources/my_colors.dart';
import 'package:lingo_keep/common_ui/resources/my_text_style.dart';
import 'package:lingo_keep/common_ui/theme/my_theme.dart';
import 'package:lingo_keep/core/utils/screen_size.dart';

class MyLinearProgress extends StatelessWidget {
  final double progress;

  const MyLinearProgress({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 8,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text('3/20', style: MyTextStyle.medium.copyWith(fontSize: 14)),
        Container(
          height: 8,
          width: context.widthScreen,
          decoration: ShapeDecoration(
            color: context.progressBG,
            shape: const StadiumBorder(),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: 0, end: progress),
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeInOut,
                builder: (context, value, child) {
                  return Stack(
                    children: [
                      Container(
                        width: constraints.maxWidth * value,
                        decoration: const ShapeDecoration(
                          gradient: MyColors.headerGradient,
                          shape: StadiumBorder(),
                        ),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
