import 'package:equatable/equatable.dart';

class QuizEntity extends Equatable {
  final int? id;

  const QuizEntity({
    this.id,
  });

  @override
  List<Object?> get props => [
        id,
      ];
}
