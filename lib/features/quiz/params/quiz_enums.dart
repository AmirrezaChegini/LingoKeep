enum QuizEnums {
  quizEnum;

  static Map<String, QuizEnums> get fromJson => {
    'quizEnum': QuizEnums.quizEnum,
  };

  static Map<QuizEnums, String> get toJson => {
    QuizEnums.quizEnum: 'quizEnum',
  };
}
