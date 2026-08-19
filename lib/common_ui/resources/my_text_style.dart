import 'package:flutter/material.dart';
import 'package:lingo_keep/common_ui/resources/my_colors.dart';

class MyTextStyle {
  static const MyTextStyle _i = MyTextStyle._internal();
  const MyTextStyle._internal();
  factory MyTextStyle() => _i;

  static const String fontFamily = 'Inter';
  static const Color textColor = MyColors.textMain;

  static const TextStyle thin = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w100,
    color: textColor,
  );

  static const TextStyle extraLight = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w200,
    color: textColor,
  );

  static const TextStyle light = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w300,
    color: textColor,
  );

  static const TextStyle regular = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w400,
    color: textColor,
  );

  static const TextStyle medium = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w500,
    color: textColor,
  );

  static const TextStyle semiBold = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w600,
    color: textColor,
  );

  static const TextStyle bold = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w700,
    color: textColor,
  );

  static const TextStyle extraBold = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w800,
    color: textColor,
  );

  static const TextStyle black = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w900,
    color: textColor,
  );
}
