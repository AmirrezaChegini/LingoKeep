import 'package:flutter/material.dart';

class MyTextStyle {
  static const MyTextStyle _i = MyTextStyle._internal();
  const MyTextStyle._internal();
  factory MyTextStyle() => _i;

  static const String fontFamily = '';

  static const TextStyle lightXS = TextStyle(
    fontFamily: fontFamily,
    fontSize: 10,
    fontWeight: FontWeight.w400,
  );
}
