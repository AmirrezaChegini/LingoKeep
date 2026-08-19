import 'package:equatable/equatable.dart';

class MasterEntity extends Equatable {
  final int? id;

  const MasterEntity({
    this.id,
  });

  @override
  List<Object?> get props => [
        id,
      ];
}
