import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lingo_keep/common_ui/resources/my_colors.dart';
import 'package:lingo_keep/common_ui/theme/my_theme.dart';
import 'package:lingo_keep/core/utils/my_localization.dart';
import 'package:lingo_keep/core/widgets/animation/press_animation.dart';
import 'package:lingo_keep/core/widgets/gap.dart';

class WordAddAppBar extends StatelessWidget implements PreferredSizeWidget {
  const WordAddAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: context.transparent,
      elevation: 0,
      flexibleSpace: Container(
        decoration: const BoxDecoration(gradient: MyColors.headerGradient),
      ),
      leadingWidth: 100,
      leading: PressAnimation(
        onTap: () => Get.back(),
        child: Row(
          children: [
            16.0.gapWidth,
            const Icon(
              Icons.arrow_back_ios,
              color: MyColors.white,
              size: 20,
            ),
            Text(
              context.translate.back,
              style: const TextStyle(
                fontSize: 16,
                color: MyColors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
