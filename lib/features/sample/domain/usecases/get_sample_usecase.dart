import 'package:lingo_keep/core/error_handler/my_exception.dart';
import 'package:lingo_keep/core/utils/usecase.dart';
import 'package:lingo_keep/core/utils/data_state.dart';
import 'package:lingo_keep/features/sample/domain/entity/sample_entity.dart';
import 'package:lingo_keep/features/sample/domain/repository/sample_repository.dart';
import 'package:lingo_keep/features/sample/params/sample_params.dart';

class GetSampleUseCase implements UseCase<SampleEntity, SampleParams> {
  final ISampleRepository _repository;

  const GetSampleUseCase(this._repository);

  @override
  Future<DataState<SampleEntity, MyException>> call(SampleParams params) {
    return _repository.getData(params: params);
  }
}


