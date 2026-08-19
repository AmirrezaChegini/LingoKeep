import 'package:equatable/equatable.dart';

class WordEntity extends Equatable {
  final int? id;

  const WordEntity({
    this.id,
  });

  @override
  List<Object?> get props => [
        id,
      ];
}
