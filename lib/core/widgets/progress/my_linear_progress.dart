import 'package:flutter/material.dart';
import 'package:lingo_keep/common_ui/resources/my_colors.dart';
import 'package:lingo_keep/common_ui/resources/my_text_style.dart';
import 'package:lingo_keep/common_ui/theme/my_theme.dart';
import 'package:lingo_keep/core/utils/screen_size.dart';
import 'package:lingo_keep/core/utils/string_ext.dart';

class MyLinearProgress extends StatelessWidget {
  const MyLinearProgress({super.key, this.maxValue, this.currentValue});

  final int? maxValue;
  final int? currentValue;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 8,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          '${(currentValue ?? -1) + 1}/${maxValue ?? 0}'.toPersianDigit,
          style: MyTextStyle.medium.copyWith(fontSize: 14),
        ),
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
                tween: Tween<double>(
                  begin: 0,
                  end: (((currentValue ?? -1) + 1) / (maxValue ?? 1)),
                ),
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
