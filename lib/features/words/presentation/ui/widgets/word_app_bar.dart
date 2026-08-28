import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lingo_keep/common_ui/resources/my_text_style.dart';
import 'package:lingo_keep/common_ui/theme/my_theme.dart';
import 'package:lingo_keep/core/utils/my_localization.dart';
import 'package:lingo_keep/core/utils/locale_controller.dart';
import 'package:lingo_keep/core/widgets/text_field/search_text_field.dart';

class WordAppbar extends StatelessWidget implements PreferredSizeWidget {
  const WordAppbar({super.key, this.controller});

  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: context.primaryColor,
      centerTitle: false,
      title: Padding(
        padding: const EdgeInsets.only(top: 16),
        child: Text(
          context.translate.my_words,
          style: MyTextStyle.medium.copyWith(
            color: context.searchBoxColor,
            fontSize: 32,
          ),
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(top: 16),
          child: IconButton(
            onPressed: () {
              if (Get.locale == const Locale('en', 'US')) {
                LocaleController.updateLocale(const Locale('fa', 'IR'));
              } else {
                LocaleController.updateLocale(const Locale('en', 'US'));
              }
            },
            color: context.searchBoxColor,
            icon: Text(
              Get.locale == const Locale('en', 'US')
                  ? context.translate.fa
                  : context.translate.en,
              style: MyTextStyle.bold.copyWith(color: context.searchBoxColor),
            ),
          ),
        ),
      ],
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: SearchTextField(controller: controller),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(2.5 * kToolbarHeight);
}
