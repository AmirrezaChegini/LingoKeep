import 'package:flutter/foundation.dart';
import 'package:lingo_keep/core/error_handler/my_exception.dart';
import 'package:lingo_keep/core/utils/data_state.dart';
import 'package:lingo_keep/features/master/data/datasource/master_datasource.dart';
import 'package:lingo_keep/features/master/domain/entity/master_entity.dart';
import 'package:lingo_keep/features/master/domain/repository/master_repository.dart';
import 'package:lingo_keep/features/master/params/master_params.dart';

class MasterRepositoryImpl implements IMasterRepository {
  final IMasterDatasource _datasource;

  const MasterRepositoryImpl(this._datasource);

  @override
  Future<DataState<MasterEntity, MyException>> getData({required MasterParams params}) async {
    try {
      final MasterEntity response = await _datasource.getData(params: params);
      return DataState.success(response);
    } on MyException catch (e) {
      return DataState.error(e);
    } catch (e) {
      if (kDebugMode) {
        rethrow;
      } else {
        return DataState.error(MyException(errorMessage: '$e'));
      }
    }
  }
}
