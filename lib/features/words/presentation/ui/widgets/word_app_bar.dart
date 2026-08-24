import 'package:flutter/material.dart';
import 'package:lingo_keep/common_ui/resources/my_text_style.dart';
import 'package:lingo_keep/common_ui/theme/my_theme.dart';
import 'package:lingo_keep/core/utils/my_localization.dart';
import 'package:lingo_keep/core/widgets/text_field/search_text_field.dart';

class WordAppbar extends StatelessWidget implements PreferredSizeWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: context.primaryColor,
      centerTitle: false,
      title: Text(
        context.translate.my_words,
        style: MyTextStyle.medium.copyWith(
          color: context.searchBoxColor,
          fontSize: 32,
        ),
      ),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
      ),
      bottom: const PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: SearchTextField(),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(2 * kToolbarHeight);
}
