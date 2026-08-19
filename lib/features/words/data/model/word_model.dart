import 'package:lingo_keep/features/words/domain/entity/word_entity.dart';

class WordModel extends WordEntity {
  const WordModel({
    super.id,
  });

  factory WordModel.fromJson(Map<String, dynamic> json) {
    return WordModel(
      id: json['id'],
    );
  }
}
