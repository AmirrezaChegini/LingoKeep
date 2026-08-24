class AddParams {
  int? id;

  AddParams();

  Map<String, dynamic> get toJson => {
    if (id != null) 'id': id,
  };
}
