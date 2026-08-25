import 'package:intl/intl.dart';

extension DateTimeExt on DateTime? {
  String get toFormattedString {
    if (this == null) {
      return '';
    }
    return DateFormat('yyyy/MM/dd - HH:mm').format(this!);
  }
}
