import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lingo_keep/common_ui/theme/my_theme.dart';
import 'package:lingo_keep/core/utils/my_localization.dart';

enum PopUpEnum {
  edit,
  delete;

  static Map<PopUpEnum, String> get tr => {
    PopUpEnum.edit: Get.context!.translate.edit,
    PopUpEnum.delete: Get.context!.translate.delete,
  };

  static Map<PopUpEnum, IconData> get icon => {
    PopUpEnum.edit: Icons.edit_rounded,
    PopUpEnum.delete: Icons.delete_rounded,
  };

  static Map<PopUpEnum, Color> get color => {
    PopUpEnum.edit: Get.context!.textMain,
    PopUpEnum.delete: Get.context!.quizError,
  };
}
