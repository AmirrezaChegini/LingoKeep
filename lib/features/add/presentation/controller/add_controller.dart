import 'package:lingo_keep/core/utils/base_status.dart';
import 'package:lingo_keep/features/add/domain/entity/add_entity.dart';
import 'package:lingo_keep/features/add/domain/usecases/get_add_usecase.dart';
import 'package:get/get.dart';
import 'package:lingo_keep/features/add/params/add_params.dart';

class AddController extends GetxController with StateMixin {
  /// ----- Constructor -----
  AddController(this._getAddUseCase);

  @override
  void onInit() {
    super.onInit();
    change('', status: RxStatus.success());
  }

  /// ----- UseCases -----
  final GetAddUseCase _getAddUseCase;

  /// ----- Variables -----
  final Rx<AddEntity> addEntity = Rx(const AddEntity());
  AddParams addParams = AddParams();

  /// ------ Controllers ------

  /// ------ Statuses ------
  final Rx<BaseStatus> getAddStatus = Rx(const BaseInit());

  /// ------ Functions ------

  /// ------ Api Calls ------
  Future<void> getAdd() async {
    change('', status: RxStatus.loading());
    await _getAddUseCase(addParams).then(
      (value) => value.fold(
        (data) {
          addEntity.value = data;
          change('', status: RxStatus.success());
        },
        (error) {
          change('', status: RxStatus.error());
        },
      ),
    );
  }
}
