import 'package:flutter/material.dart';
import 'package:lingo_keep/common_ui/resources/my_colors.dart';
import 'package:lingo_keep/common_ui/resources/my_text_style.dart';
import 'package:lingo_keep/common_ui/theme/my_theme.dart';
import 'package:lingo_keep/core/utils/my_localization.dart';

class SearchTextField extends StatelessWidget {
  const new({super.key, this.controller});

  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 42,
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(boxShadow: [MyColors.softCardShadow]),
      child: TextField(
        controller: controller,
        onTapOutside: (event) => primaryFocus?.unfocus(),
        style: MyTextStyle.medium.copyWith(
          color: context.searchBoxColor,
          fontSize: 16,
        ),
        cursorColor: context.searchBoxColor,
        cursorHeight: 16,
        keyboardType: TextInputType.text,
        maxLines: 1,
        textInputAction: TextInputAction.search,
        textAlignVertical: TextAlignVertical.center,
        decoration: InputDecoration(
          filled: true,
          fillColor: context.searchBoxBG,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16),
          prefixIcon: const Icon(Icons.search),
          prefixIconColor: context.searchBoxColor,
          hintStyle: MyTextStyle.medium.copyWith(
            color: context.searchBoxColor,
            fontSize: 16,
          ),
          hintFadeDuration: const Duration(milliseconds: 300),
          hintText: context.translate.search,
          border: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(24)),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
