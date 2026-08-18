class SampleParams {
  int? id;

  SampleParams();

  Map<String, dynamic> get toJson => {
    if (id != null) 'id': id,
  };
}
