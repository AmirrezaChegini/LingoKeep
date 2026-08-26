import 'package:lingo_keep/features/words/domain/entity/word_entity.dart';

class WordsParams {
  String? word;
  String? meaning;
  WordEntity? wordEntity;
  int? page;
  String? search;

  WordsParams();
}
