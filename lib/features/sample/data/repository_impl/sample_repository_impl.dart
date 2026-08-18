import 'package:flutter/foundation.dart';
import 'package:lingo_keep/core/error_handler/my_exception.dart';
import 'package:lingo_keep/core/utils/data_state.dart';
import 'package:lingo_keep/features/sample/data/datasource/sample_datasource.dart';
import 'package:lingo_keep/features/sample/domain/entity/sample_entity.dart';
import 'package:lingo_keep/features/sample/domain/repository/sample_repository.dart';
import 'package:lingo_keep/features/sample/params/sample_params.dart';

class SampleRepositoryImpl implements ISampleRepository {
  final ISampleDatasource _datasource;

  const SampleRepositoryImpl(this._datasource);

  @override
  Future<DataState<SampleEntity, MyException>> getData({required SampleParams params}) async {
    try {
      final SampleEntity response = await _datasource.getData(params: params);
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
