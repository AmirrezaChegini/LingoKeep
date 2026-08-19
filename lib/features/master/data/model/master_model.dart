import 'package:lingo_keep/features/master/domain/entity/master_entity.dart';

class MasterModel extends MasterEntity {
  const MasterModel({
    super.id,
  });

  factory MasterModel.fromJson(Map<String, dynamic> json) {
    return MasterModel(
      id: json['id'],
    );
  }
}
