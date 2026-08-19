import 'package:flutter/foundation.dart';
import 'package:lingo_keep/core/error_handler/my_exception.dart';
import 'package:lingo_keep/core/utils/data_state.dart';
import 'package:lingo_keep/features/quiz/data/datasource/quiz_datasource.dart';
import 'package:lingo_keep/features/quiz/domain/entity/quiz_entity.dart';
import 'package:lingo_keep/features/quiz/domain/repository/quiz_repository.dart';
import 'package:lingo_keep/features/quiz/params/quiz_params.dart';

class QuizRepositoryImpl implements IQuizRepository {
  final IQuizDatasource _datasource;

  const QuizRepositoryImpl(this._datasource);

  @override
  Future<DataState<QuizEntity, MyException>> getData({required QuizParams params}) async {
    try {
      final QuizEntity response = await _datasource.getData(params: params);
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
