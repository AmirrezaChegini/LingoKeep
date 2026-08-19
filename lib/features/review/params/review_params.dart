class ReviewParams {
  int? id;

  ReviewParams();

  Map<String, dynamic> get toJson => {
    if (id != null) 'id': id,
  };
}
