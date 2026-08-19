import 'package:lingo_keep/core/constants/my_api.dart';
import 'package:lingo_keep/core/network/http_request.dart';
import 'package:lingo_keep/core/utils/base_response.dart';
import 'package:lingo_keep/features/words/data/model/word_model.dart';
import 'package:lingo_keep/features/words/domain/entity/word_entity.dart';
import 'package:lingo_keep/features/words/params/words_params.dart';

abstract class IWordsDatasource {
  Future<WordEntity> getData({required WordsParams params});
}

class WordsDatasourceImpl implements IWordsDatasource {
  final IHttpRequest _httpRequest;

  const WordsDatasourceImpl(this._httpRequest);

  @override
  Future<WordEntity> getData({required WordsParams params}) async {
    final response = await _httpRequest.get(
      path: MyApi.baseUrl,
    );

    return BaseResponse.getData<WordEntity>(
      response?['data'],
      (json) => WordModel.fromJson(json),
    );
  }
}
