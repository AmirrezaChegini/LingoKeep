enum WordsEnums {
  wordsEnum;

  static Map<String, WordsEnums> get fromJson => {
    'wordsEnum': WordsEnums.wordsEnum,
  };

  static Map<WordsEnums, String> get toJson => {
    WordsEnums.wordsEnum: 'wordsEnum',
  };
}
