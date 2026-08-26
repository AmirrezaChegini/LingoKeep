import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:lingo_keep/common_ui/resources/my_colors.dart';

enum ColorsName {
  white,
  black,
  transparent,
  primaryColor,
  primarySecondary,
  searchBoxBG,
  searchBoxColor,
  backgroundApp,
  backgroundCard,
  textMain,
  textMuted,
  quizSuccess,
  quizError,
  quizErrorBG,
  progressBG,
  answerColor,
}

class MyTheme {
  static const MyTheme _i = MyTheme._internal();
  const MyTheme._internal();
  factory MyTheme() => _i;

  static final ThemeData light = ThemeData(
    brightness: Brightness.light,
    appBarTheme: const AppBarTheme(
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarBrightness: Brightness.light
      ),
    ),
    scaffoldBackgroundColor: MyColors.backgroundApp,
  );

  static final ThemeData dark = ThemeData(
    brightness: Brightness.dark,
    appBarTheme: const AppBarTheme(
      systemOverlayStyle: SystemUiOverlayStyle(
          statusBarBrightness: Brightness.dark
      ),
    ),
    scaffoldBackgroundColor: MyColors.backgroundApp,
  );

  static Map<ColorsName, Color> get lightColors => {
    .white: MyColors.white,
    .black: MyColors.black,
    .transparent: MyColors.transparent,
    .primaryColor: MyColors.primaryColor,
    .primarySecondary: MyColors.primarySecondary,
    .searchBoxBG: MyColors.searchBoxBG,
    .searchBoxColor: MyColors.searchBoxColor,
    .backgroundApp: MyColors.backgroundApp,
    .backgroundCard: MyColors.backgroundCard,
    .textMain: MyColors.textMain,
    .textMuted: MyColors.textMuted,
    .quizSuccess: MyColors.quizSuccess,
    .quizError: MyColors.quizError,
    .quizErrorBG: MyColors.quizErrorBG,
    .progressBG: MyColors.progressBG,
    .answerColor: MyColors.answerColor,
  };

  static Map<ColorsName, Color> get darkColors => {
    .white: MyColors.white,
    .black: MyColors.black,
    .transparent: MyColors.transparent,
    .primaryColor: MyColors.white,
    .primarySecondary: MyColors.primarySecondary,
    .searchBoxBG: MyColors.searchBoxBG,
    .searchBoxColor: MyColors.searchBoxColor,
    .backgroundApp: MyColors.backgroundApp,
    .backgroundCard: MyColors.backgroundCard,
    .textMain: MyColors.textMain,
    .textMuted: MyColors.textMuted,
    .quizSuccess: MyColors.quizSuccess,
    .quizError: MyColors.quizError,
    .quizErrorBG: MyColors.quizErrorBG,
    .progressBG: MyColors.progressBG,
    .answerColor: MyColors.answerColor,
  };
}

extension ThemeExtension on BuildContext {
  Map<ColorsName, Color> get customColors =>
      Get.isDarkMode ? MyTheme.darkColors : MyTheme.lightColors;

  Color get white => customColors[ColorsName.white]!;
  Color get black => customColors[ColorsName.black]!;
  Color get transparent => customColors[ColorsName.transparent]!;
  Color get primaryColor => customColors[ColorsName.primaryColor]!;
  Color get primarySecondary => customColors[ColorsName.primarySecondary]!;
  Color get searchBoxBG => customColors[ColorsName.searchBoxBG]!;
  Color get searchBoxColor => customColors[ColorsName.searchBoxColor]!;
  Color get backgroundApp => customColors[ColorsName.backgroundApp]!;
  Color get backgroundCard => customColors[ColorsName.backgroundCard]!;
  Color get textMain => customColors[ColorsName.textMain]!;
  Color get textMuted => customColors[ColorsName.textMuted]!;
  Color get quizSuccess => customColors[ColorsName.quizSuccess]!;
  Color get quizError => customColors[ColorsName.quizError]!;
  Color get quizErrorBG => customColors[ColorsName.quizErrorBG]!;
  Color get progressBG => customColors[ColorsName.progressBG]!;
  Color get answerColor => customColors[ColorsName.answerColor]!;
}
