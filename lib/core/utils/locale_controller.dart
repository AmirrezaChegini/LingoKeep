import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lingo_keep/core/constants/my_constants.dart';
import 'package:lingo_keep/core/utils/local_storage.dart';

class LocaleController {
  static const LocaleController _i = LocaleController._internal();
  const LocaleController._internal();
  factory LocaleController() => _i;

  static Locale getLocale() {
    final String? readLocale = LocalStorage.readData(key: MyConstants.locale);
    if (readLocale == null || readLocale.isEmpty) {
      return const Locale('en', 'US');
    }

    final List<String> parts = readLocale.split('_');
    return Locale(parts[0], parts.length > 1 ? parts[1] : null);
  }

  static Future<void> updateLocale(Locale locale) async {
    final String localeString = locale.countryCode != null
        ? '${locale.languageCode}_${locale.countryCode}'
        : locale.languageCode;
    await LocalStorage.saveData(key: MyConstants.locale, value: localeString);
    Get.updateLocale(locale);
  }
}
