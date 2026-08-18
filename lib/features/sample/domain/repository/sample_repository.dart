import 'package:lingo_keep/core/error_handler/my_exception.dart';
import 'package:lingo_keep/core/utils/data_state.dart';
import 'package:lingo_keep/features/sample/domain/entity/sample_entity.dart';
import 'package:lingo_keep/features/sample/params/sample_params.dart';

abstract class ISampleRepository {
  Future<DataState<SampleEntity, MyException>> getData({required SampleParams params});
}
