import 'package:lingo_keep/core/error_handler/my_exception.dart';
import 'package:lingo_keep/core/utils/usecase.dart';
import 'package:lingo_keep/core/utils/data_state.dart';
import 'package:lingo_keep/features/master/domain/entity/master_entity.dart';
import 'package:lingo_keep/features/master/domain/repository/master_repository.dart';
import 'package:lingo_keep/features/master/params/master_params.dart';

class GetMasterUseCase implements UseCase<MasterEntity, MasterParams> {
  final IMasterRepository _repository;

  const GetMasterUseCase(this._repository);

  @override
  Future<DataState<MasterEntity, MyException>> call(MasterParams params) {
    return _repository.getData(params: params);
  }
}
