import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lingo_keep/common_ui/resources/my_colors.dart';
import 'package:lingo_keep/common_ui/resources/my_text_style.dart';
import 'package:lingo_keep/common_ui/theme/my_theme.dart';

void showMySnackBar({String? title, bool error = true}) {
  Get.closeCurrentSnackbar();
  Get.rawSnackbar(
    messageText: Text(
      title ?? '',
      style: MyTextStyle.semiBold.copyWith(
        fontSize: 14,
        color: Get.context!.textMain,
      ),
    ),
    snackPosition: SnackPosition.TOP,
    backgroundColor: error
        ? Get.context!.quizErrorBG
        : Get.context!.quizSuccess,
    margin: const EdgeInsets.all(16),
    borderRadius: 12,
    dismissDirection: DismissDirection.horizontal,
    forwardAnimationCurve: Curves.easeInOut,
    reverseAnimationCurve: Curves.easeInOut,
    animationDuration: const Duration(milliseconds: 500),
    snackStyle: SnackStyle.FLOATING,
    boxShadows: [MyColors.floatingCardShadow],
  );
}
