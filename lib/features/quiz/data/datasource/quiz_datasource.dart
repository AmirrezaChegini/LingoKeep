import 'package:lingo_keep/core/constants/my_api.dart';
import 'package:lingo_keep/core/network/http_request.dart';
import 'package:lingo_keep/core/utils/base_response.dart';
import 'package:lingo_keep/features/quiz/data/model/quiz_model.dart';
import 'package:lingo_keep/features/quiz/domain/entity/quiz_entity.dart';
import 'package:lingo_keep/features/quiz/params/quiz_params.dart';

abstract class IQuizDatasource {
  Future<QuizEntity> getData({required QuizParams params});
}

class QuizDatasourceImpl implements IQuizDatasource {
  final IHttpRequest _httpRequest;

  const QuizDatasourceImpl(this._httpRequest);

  @override
  Future<QuizEntity> getData({required QuizParams params}) async {
    final response = await _httpRequest.get(
      path: MyApi.baseUrl,
    );

    return BaseResponse.getData<QuizEntity>(
      response?['data'],
      (json) => QuizModel.fromJson(json),
    );
  }
}
