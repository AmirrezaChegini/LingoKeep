import 'package:flutter/foundation.dart';
import 'package:lingo_keep/core/error_handler/my_exception.dart';
import 'package:lingo_keep/core/utils/data_state.dart';
import 'package:lingo_keep/features/words/data/datasource/words_datasource.dart';
import 'package:lingo_keep/features/words/domain/entity/word_entity.dart';
import 'package:lingo_keep/features/words/domain/repository/words_repository.dart';
import 'package:lingo_keep/features/words/params/words_params.dart';

class WordsRepositoryImpl implements IWordsRepository {
  final IWordsDatasource _datasource;

  const WordsRepositoryImpl(this._datasource);

  @override
  Future<DataState<List<WordEntity>, MyException>> getWords({
    required WordsParams params,
  }) async {
    try {
      final List<WordEntity> response = await _datasource.getWords(
        params: params,
      );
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

  @override
  Future<DataState<WordEntity, MyException>> addWord({
    required WordsParams params,
  }) async {
    try {
      final WordEntity response = await _datasource.addWord(params: params);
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

  @override
  Future<DataState<String, MyException>> deleteWord({
    required WordsParams params,
  }) async {
    try {
      final String response = await _datasource.deleteWord(params: params);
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

  @override
  Future<DataState<WordEntity, MyException>> editWord({
    required WordsParams params,
  }) async {
    try {
      final WordEntity response = await _datasource.editWord(params: params);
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

  @override
  Future<DataState<List<WordEntity>, MyException>> searchWords({
    required WordsParams params,
  }) async {
    try {
      final List<WordEntity> response = await _datasource.searchWords(
        params: params,
      );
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
