import 'package:get/get.dart';
import 'package:lingo_keep/features/words/data/datasource/words_datasource.dart';
import 'package:lingo_keep/features/words/data/repository_impl/words_repository_impl.dart';
import 'package:lingo_keep/features/words/domain/repository/words_repository.dart';
import 'package:lingo_keep/features/words/domain/usecases/add_word_usecase.dart';
import 'package:lingo_keep/features/words/domain/usecases/delete_words_usecase.dart';
import 'package:lingo_keep/features/words/domain/usecases/edit_words_usecase.dart';
import 'package:lingo_keep/features/words/domain/usecases/get_words_usecase.dart';
import 'package:lingo_keep/features/words/domain/usecases/search_words_usecase.dart';
import 'package:lingo_keep/features/words/presentation/controller/words_controller.dart';

class WordsBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<IWordsDatasource>(const WordsDatasourceLocalImpl());
    Get.put<IWordsRepository>(WordsRepositoryImpl(Get.find()));
    Get.put<GetWordsUseCase>(GetWordsUseCase(Get.find()));
    Get.put<AddWordUseCase>(AddWordUseCase(Get.find()));
    Get.put<EditWordsUseCase>(EditWordsUseCase(Get.find()));
    Get.put<DeleteWordsUseCase>(DeleteWordsUseCase(Get.find()));
    Get.put<SearchWordsUseCase>(SearchWordsUseCase(Get.find()));
    Get.put<WordsController>(
      WordsController(
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
      ),
    );
  }

  Future<void> deleteBindings() async {
    await Future.wait([
      Get.delete<IWordsDatasource>(),
      Get.delete<IWordsRepository>(),
      Get.delete<GetWordsUseCase>(),
      Get.delete<AddWordUseCase>(),
      Get.delete<EditWordsUseCase>(),
      Get.delete<DeleteWordsUseCase>(),
      Get.delete<SearchWordsUseCase>(),
      Get.delete<WordsController>(),
    ]);
  }
}
