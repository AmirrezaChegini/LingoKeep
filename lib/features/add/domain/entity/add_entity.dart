import 'package:equatable/equatable.dart';

class AddEntity extends Equatable {
  final int? id;

  const AddEntity({
    this.id,
  });

  @override
  List<Object?> get props => [
        id,
      ];
}
