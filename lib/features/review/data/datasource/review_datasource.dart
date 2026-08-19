import 'package:lingo_keep/core/constants/my_api.dart';
import 'package:lingo_keep/core/network/http_request.dart';
import 'package:lingo_keep/core/utils/base_response.dart';
import 'package:lingo_keep/features/review/data/model/review_model.dart';
import 'package:lingo_keep/features/review/domain/entity/review_entity.dart';
import 'package:lingo_keep/features/review/params/review_params.dart';

abstract class IReviewDatasource {
  Future<ReviewEntity> getData({required ReviewParams params});
}

class ReviewDatasourceImpl implements IReviewDatasource {
  final IHttpRequest _httpRequest;

  const ReviewDatasourceImpl(this._httpRequest);

  @override
  Future<ReviewEntity> getData({required ReviewParams params}) async {
    final response = await _httpRequest.get(
      path: MyApi.baseUrl,
    );

    return BaseResponse.getData<ReviewEntity>(
      response?['data'],
      (json) => ReviewModel.fromJson(json),
    );
  }
}
