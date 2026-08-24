import 'package:flutter/foundation.dart';
import 'package:lingo_keep/core/error_handler/my_exception.dart';
import 'package:lingo_keep/core/utils/data_state.dart';
import 'package:lingo_keep/features/add/data/datasource/add_datasource.dart';
import 'package:lingo_keep/features/add/domain/entity/add_entity.dart';
import 'package:lingo_keep/features/add/domain/repository/add_repository.dart';
import 'package:lingo_keep/features/add/params/add_params.dart';

class AddRepositoryImpl implements IAddRepository {
  final IAddDatasource _datasource;

  const AddRepositoryImpl(this._datasource);

  @override
  Future<DataState<AddEntity, MyException>> getData({required AddParams params}) async {
    try {
      final AddEntity response = await _datasource.getData(params: params);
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
