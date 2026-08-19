import 'package:lingo_keep/core/constants/my_api.dart';
import 'package:lingo_keep/core/network/http_request.dart';
import 'package:lingo_keep/core/utils/base_response.dart';
import 'package:lingo_keep/features/master/data/model/master_model.dart';
import 'package:lingo_keep/features/master/domain/entity/master_entity.dart';
import 'package:lingo_keep/features/master/params/master_params.dart';

abstract class IMasterDatasource {
  Future<MasterEntity> getData({required MasterParams params});
}

class MasterDatasourceImpl implements IMasterDatasource {
  final IHttpRequest _httpRequest;

  const MasterDatasourceImpl(this._httpRequest);

  @override
  Future<MasterEntity> getData({required MasterParams params}) async {
    final response = await _httpRequest.get(
      path: MyApi.baseUrl,
    );

    return BaseResponse.getData<MasterEntity>(
      response?['data'],
      (json) => MasterModel.fromJson(json),
    );
  }
}
