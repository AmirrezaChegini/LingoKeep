import 'package:lingo_keep/core/error_handler/my_exception.dart';
import 'package:lingo_keep/core/utils/usecase.dart';
import 'package:lingo_keep/core/utils/data_state.dart';
import 'package:lingo_keep/features/add/domain/entity/add_entity.dart';
import 'package:lingo_keep/features/add/domain/repository/add_repository.dart';
import 'package:lingo_keep/features/add/params/add_params.dart';

class GetAddUseCase implements UseCase<AddEntity, AddParams> {
  final IAddRepository _repository;

  const GetAddUseCase(this._repository);

  @override
  Future<DataState<AddEntity, MyException>> call(AddParams params) {
    return _repository.getData(params: params);
  }
}
