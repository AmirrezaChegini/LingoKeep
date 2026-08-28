class MyConstants {
  static const MyConstants _i = MyConstants._internal();
  const MyConstants._internal();
  factory MyConstants() => _i;

  /// Shared Preferences Keys
  static const String token = 'TOKEN';
  static const String theme = 'THEME';
  static const String locale = 'LOCALE';

  /// Other key
  static const String wordBox = 'WORD_BOX';
  static const String questionBox = 'QUESTION_BOX';
  static const String quizBox = 'QUIZ_BOX';
}
