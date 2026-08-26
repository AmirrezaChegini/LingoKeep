class MyAssets {
  static const MyAssets _i = MyAssets._internal();
  const MyAssets._internal();
  factory MyAssets() => _i;

  /// ----- Images -----
  static const String empty = 'assets/images/empty.png';
  static const String emptyQuiz = 'assets/images/empty_quiz.png';

  /// ----- Svg -----
  static const String sampleSvg = 'assets/icons/sample.svg';

  /// ----- Audios -----
  static const String sampleAudio = 'assets/audios/sample.mp3';

  /// ----- Videos -----
  static const String sampleVideo = 'assets/videos/sample.mp4';


  static const List<String> images = [
    empty,
    emptyQuiz,
  ];
}
