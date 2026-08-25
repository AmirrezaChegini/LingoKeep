import 'package:lingo_keep/core/routers/my_routes.dart';
import 'package:lingo_keep/core/utils/base_status.dart';
import 'package:lingo_keep/features/words/domain/entity/word_entity.dart';
import 'package:lingo_keep/features/words/domain/usecases/get_words_usecase.dart';
import 'package:get/get.dart';
import 'package:lingo_keep/features/words/params/words_params.dart';

class WordsController extends GetxController with StateMixin {
  /// ----- Constructor -----
  WordsController(this._getWordsUseCase);

  @override
  void onInit() {
    super.onInit();
    change('', status: RxStatus.success());
  }

  /// ----- UseCases -----
  final GetWordsUseCase _getWordsUseCase;

  /// ----- Variables -----
  WordEntity wordEntity = const WordEntity();

  WordsParams wordsParams = WordsParams();

  /// ------ Controllers ------

  /// ------ Statuses ------
  final Rx<BaseStatus> getWordsStatus = Rx(const BaseInit());

  /// ------ Functions ------
  void goToAddPage(){
    Get.toNamed(Routes.addPage);
  }

  /// ------ Api Calls ------
  Future<void> getWords() async {
    change('', status: RxStatus.loading());
    await _getWordsUseCase(wordsParams).then(
      (value) => value.fold(
        (data) {
          wordEntity = data;
          change('', status: RxStatus.success());
        },
        (error) {
          change('', status: RxStatus.error());
        },
      ),
    );
  }
}
