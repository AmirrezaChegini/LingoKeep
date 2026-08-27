import 'package:get/get.dart';

extension StringExt on String? {
  String get toPersianDigit {
    if (this == null) {
      return '';
    }
    if (Get.locale?.languageCode != 'fa') {
      return this!;
    }
    const Map<String, String> map = {
      '0': '۰',
      '1': '۱',
      '2': '۲',
      '3': '۳',
      '4': '۴',
      '5': '۵',
      '6': '۶',
      '7': '۷',
      '8': '۸',
      '9': '۹',
    };
    return this!.replaceAllMapped(
      RegExp('[0-9]'),
      (match) => map[match.group(0)]!,
    );
  }
}
