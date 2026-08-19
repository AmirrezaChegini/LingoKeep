import 'package:lingo_keep/core/error_handler/my_exception.dart';
import 'package:lingo_keep/core/utils/data_state.dart';
import 'package:lingo_keep/features/master/domain/entity/master_entity.dart';
import 'package:lingo_keep/features/master/params/master_params.dart';

abstract class IMasterRepository {
  Future<DataState<MasterEntity, MyException>> getData({required MasterParams params});
}
