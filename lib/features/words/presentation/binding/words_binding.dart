import 'package:lingo_keep/features/words/data/datasource/words_datasource.dart';
import 'package:lingo_keep/features/words/data/repository_impl/words_repository_impl.dart';
import 'package:lingo_keep/features/words/domain/repository/words_repository.dart';
import 'package:lingo_keep/features/words/domain/usecases/get_words_usecase.dart';
import 'package:lingo_keep/features/words/presentation/controller/words_controller.dart';
import 'package:get/get.dart';

class WordsBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<IWordsDatasource>(WordsDatasourceImpl(Get.find()));
    Get.put<IWordsRepository>(WordsRepositoryImpl(Get.find()));
    Get.put<GetWordsUseCase>(GetWordsUseCase(Get.find()));
    Get.put<WordsController>(WordsController(Get.find()));
  }

  Future<void> deleteBindings() async {
    await Future.wait([
      Get.delete<IWordsDatasource>(),
      Get.delete<IWordsRepository>(),
      Get.delete<GetWordsUseCase>(),
      Get.delete<WordsController>(),
    ]);
  }
}
