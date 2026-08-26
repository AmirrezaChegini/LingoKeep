import 'package:hive_ce/hive_ce.dart';

part 'word_entity.g.dart';

@HiveType(typeId: 0)
class WordEntity extends HiveObject {
  @HiveField(0)
  int? id;
  @HiveField(1)
  String? word;
  @HiveField(2)
  String? meaning;

  WordEntity({this.id, this.word, this.meaning});
}
