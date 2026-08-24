import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:lingo_keep/common_ui/resources/my_colors.dart';
import 'package:lingo_keep/common_ui/theme/my_theme.dart';
import 'package:lingo_keep/core/utils/my_localization.dart';

enum CardEnum {
  front,
  back;

  static Map<CardEnum, String> get tr => {
    CardEnum.front: Get.context!.translate.front,
    CardEnum.back: Get.context!.translate.back,
  };

  static Map<CardEnum, Color> get backgroundColor => {
    CardEnum.front: Get.context!.backgroundCard,
    CardEnum.back: Get.context!.primaryColor,
  };

  static Map<CardEnum, Color> get textColor => {
    CardEnum.front: Get.context!.textMain,
    CardEnum.back: Get.context!.primarySecondary,
  };

  static Map<CardEnum, Color> get subTextColor => {
    CardEnum.front: Get.context!.textMuted,
    CardEnum.back: Get.context!.primarySecondary,
  };

  static Map<CardEnum, BoxShadow> get shadow => {
    CardEnum.front: MyColors.softCardShadow,
    CardEnum.back: MyColors.buttonGlowShadow,
  };
}
