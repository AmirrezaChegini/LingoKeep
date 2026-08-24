import 'package:lingo_keep/core/constants/my_api.dart';
import 'package:lingo_keep/core/network/http_request.dart';
import 'package:lingo_keep/core/utils/base_response.dart';
import 'package:lingo_keep/features/add/data/model/add_model.dart';
import 'package:lingo_keep/features/add/domain/entity/add_entity.dart';
import 'package:lingo_keep/features/add/params/add_params.dart';

abstract class IAddDatasource {
  Future<AddEntity> getData({required AddParams params});
}

class AddDatasourceImpl implements IAddDatasource {
  final IHttpRequest _httpRequest;

  const AddDatasourceImpl(this._httpRequest);

  @override
  Future<AddEntity> getData({required AddParams params}) async {
    final response = await _httpRequest.get(
      path: MyApi.baseUrl,
    );

    return BaseResponse.getData<AddEntity>(
      response?['data'],
      (json) => AddModel.fromJson(json),
    );
  }
}
