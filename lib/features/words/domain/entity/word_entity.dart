import 'package:equatable/equatable.dart';

class WordEntity extends Equatable {
  final int? id;
  final String? word;
  final String? meaning;

  const WordEntity({
    this.id,
    this.word,
    this.meaning,
  });

  @override
  List<Object?> get props => [
        id,
        word,
        meaning,
      ];
}
