import 'package:equatable/equatable.dart';

class ReviewEntity extends Equatable {
  final int? id;

  const ReviewEntity({
    this.id,
  });

  @override
  List<Object?> get props => [
        id,
      ];
}
