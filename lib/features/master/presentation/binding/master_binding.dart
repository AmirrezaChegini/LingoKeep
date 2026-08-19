import 'package:lingo_keep/features/master/data/datasource/master_datasource.dart';
import 'package:lingo_keep/features/master/data/repository_impl/master_repository_impl.dart';
import 'package:lingo_keep/features/master/domain/repository/master_repository.dart';
import 'package:lingo_keep/features/master/domain/usecases/get_master_usecase.dart';
import 'package:lingo_keep/features/master/presentation/controller/master_controller.dart';
import 'package:get/get.dart';

class MasterBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<IMasterDatasource>(MasterDatasourceImpl(Get.find()));
    Get.put<IMasterRepository>(MasterRepositoryImpl(Get.find()));
    Get.put<GetMasterUseCase>(GetMasterUseCase(Get.find()));
    Get.put<MasterController>(MasterController(Get.find()));
  }

  Future<void> deleteBindings() async {
    await Future.wait([
      Get.delete<IMasterDatasource>(),
      Get.delete<IMasterRepository>(),
      Get.delete<GetMasterUseCase>(),
      Get.delete<MasterController>(),
    ]);
  }
}
