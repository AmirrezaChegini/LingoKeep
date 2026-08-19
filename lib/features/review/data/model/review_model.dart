import 'package:lingo_keep/features/review/domain/entity/review_entity.dart';

class ReviewModel extends ReviewEntity {
  const ReviewModel({
    super.id,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      id: json['id'],
    );
  }
}
