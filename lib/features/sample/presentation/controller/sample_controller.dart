import 'package:lingo_keep/core/utils/base_status.dart';
import 'package:lingo_keep/features/sample/domain/entity/sample_entity.dart';
import 'package:lingo_keep/features/sample/domain/usecases/get_sample_usecase.dart';
import 'package:get/get.dart';
import 'package:lingo_keep/features/sample/params/sample_params.dart';

class SampleController extends GetxController with StateMixin {
  /// ----- Constructor -----
  SampleController(this._getSampleUseCase);

  @override
  void onInit() {
    super.onInit();
    change('', status: RxStatus.success());
  }

  /// ----- UseCases -----
  final GetSampleUseCase _getSampleUseCase;

  /// ----- Variables -----
  final Rx<SampleEntity> sampleEntity = Rx(const SampleEntity());
  SampleParams sampleParams = SampleParams();

  /// ------ Controllers ------

  /// ------ Statuses ------
  final Rx<BaseStatus> getSampleStatus = Rx(const BaseInit());

  /// ------ Functions ------

  /// ------ Api Calls ------
  Future<void> getSample() async {
    change('', status: RxStatus.loading());
    await _getSampleUseCase(sampleParams).then(
      (value) => value.fold(
        (data) {
          sampleEntity.value = data;
          change('', status: RxStatus.success());
        },
        (error) {
          change('', status: RxStatus.error());
        },
      ),
    );
  }
}
