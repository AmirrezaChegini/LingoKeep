class QuizParams {
  int? id;

  QuizParams();

  Map<String, dynamic> get toJson => {
    if (id != null) 'id': id,
  };
}
