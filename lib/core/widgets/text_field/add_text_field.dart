import 'package:flutter/material.dart';
import 'package:lingo_keep/common_ui/resources/my_text_style.dart';
import 'package:lingo_keep/common_ui/theme/my_theme.dart';
import 'package:lingo_keep/core/widgets/shadows/inner_shadow.dart';

class AddTextField extends StatelessWidget {
  const AddTextField({
    super.key,
    this.controller,
    this.title,
    this.icon,
    this.hintText,
    this.inputType,
    this.inputAction,
    this.maxLines,
    this.minLines,
  });

  final TextEditingController? controller;
  final String? title;
  final IconData? icon;
  final String? hintText;
  final TextInputType? inputType;
  final TextInputAction? inputAction;
  final int? maxLines;
  final int? minLines;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 8,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title ?? '',
              style: MyTextStyle.semiBold.copyWith(fontSize: 16),
            ),
            Icon(icon, color: context.searchBoxBG),
          ],
        ),
        InnerShadow(
          borderRadius: const BorderRadius.all(Radius.circular(12)),
          shadows: [
            BoxShadow(
              color: context.white,
              offset: const Offset(-1, -2),
              blurRadius: 2,
            ),
            BoxShadow(
              color: context.black.withValues(alpha: 0.25),
              offset: const Offset(1, 2),
              blurRadius: 2,
            ),
          ],
          child: TextField(
            controller: controller,
            keyboardType: inputType,
            textInputAction: inputAction,
            minLines: minLines,
            maxLines: maxLines,
            style: MyTextStyle.semiBold.copyWith(fontSize: 16),
            cursorColor: context.searchBoxBG,
            cursorHeight: 20,
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: MyTextStyle.semiBold.copyWith(
                fontSize: 16,
                color: context.textMuted,
              ),
              hintFadeDuration: const Duration(milliseconds: 300),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
