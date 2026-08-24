import 'package:lingo_keep/core/error_handler/my_exception.dart';
import 'package:lingo_keep/core/utils/data_state.dart';
import 'package:lingo_keep/features/add/domain/entity/add_entity.dart';
import 'package:lingo_keep/features/add/params/add_params.dart';

abstract class IAddRepository {
  Future<DataState<AddEntity, MyException>> getData({required AddParams params});
}
