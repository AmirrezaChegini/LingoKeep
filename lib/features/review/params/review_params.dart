class ReviewParams {
  int? id;
  List<int>? skipIds;

  ReviewParams({this.id, this.skipIds});

  Map<String, dynamic> get toJson => {
    if (id != null) 'id': id,
    if (skipIds != null) 'skipIds': skipIds,
  };
}
