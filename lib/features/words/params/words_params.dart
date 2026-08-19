class WordsParams {
  int? id;

  WordsParams();

  Map<String, dynamic> get toJson => {
    if (id != null) 'id': id,
  };
}
