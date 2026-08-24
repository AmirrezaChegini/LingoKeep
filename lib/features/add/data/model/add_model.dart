import 'package:lingo_keep/features/add/domain/entity/add_entity.dart';

class AddModel extends AddEntity {
  const AddModel({
    super.id,
  });

  factory AddModel.fromJson(Map<String, dynamic> json) {
    return AddModel(
      id: json['id'],
    );
  }
}
