import 'package:lingo_keep/core/constants/my_api.dart';
import 'package:lingo_keep/core/network/http_request.dart';
import 'package:lingo_keep/core/utils/base_response.dart';
import 'package:lingo_keep/features/sample/data/model/sample_model.dart';
import 'package:lingo_keep/features/sample/domain/entity/sample_entity.dart';
import 'package:lingo_keep/features/sample/params/sample_params.dart';

abstract class ISampleDatasource {
  Future<SampleEntity> getData({required SampleParams params});
}

class SampleDatasourceImpl implements ISampleDatasource {
  final IHttpRequest _httpRequest;

  const SampleDatasourceImpl(this._httpRequest);

  @override
  Future<SampleEntity> getData({required SampleParams params}) async {
    final response = await _httpRequest.get(
      path: MyApi.baseUrl,
    );

    return BaseResponse.getData<SampleEntity>(
      response?['data'],
      (json) => SampleModel.fromJson(json),
    );
  }
}
