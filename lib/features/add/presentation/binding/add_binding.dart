import 'package:lingo_keep/features/add/data/datasource/add_datasource.dart';
import 'package:lingo_keep/features/add/data/repository_impl/add_repository_impl.dart';
import 'package:lingo_keep/features/add/domain/repository/add_repository.dart';
import 'package:lingo_keep/features/add/domain/usecases/get_add_usecase.dart';
import 'package:lingo_keep/features/add/presentation/controller/add_controller.dart';
import 'package:get/get.dart';

class AddBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<IAddDatasource>(AddDatasourceImpl(Get.find()));
    Get.put<IAddRepository>(AddRepositoryImpl(Get.find()));
    Get.put<GetAddUseCase>(GetAddUseCase(Get.find()));
    Get.put<AddController>(AddController(Get.find()));
  }

  Future<void> deleteBindings() async {
    await Future.wait([
      Get.delete<IAddDatasource>(),
      Get.delete<IAddRepository>(),
      Get.delete<GetAddUseCase>(),
      Get.delete<AddController>(),
    ]);
  }
}
