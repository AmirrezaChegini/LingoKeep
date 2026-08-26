class MyConstants {
  static const MyConstants _i = MyConstants._internal();
  const MyConstants._internal();
  factory MyConstants() => _i;

  /// Shared Preferences Keys
  static const String token = 'TOKEN';
  static const String theme = 'THEME';

  /// Other key
  static const String wordBox = 'WORD_BOX';
}
