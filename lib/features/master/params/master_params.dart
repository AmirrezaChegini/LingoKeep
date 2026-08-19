class MasterParams {
  int? id;

  MasterParams();

  Map<String, dynamic> get toJson => {
    if (id != null) 'id': id,
  };
}
