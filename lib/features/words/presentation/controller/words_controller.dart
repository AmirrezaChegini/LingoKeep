import 'package:flutter/material.dart';
import 'package:lingo_keep/core/routers/my_routes.dart';
import 'package:lingo_keep/core/utils/my_localization.dart';
import 'package:lingo_keep/core/widgets/snackbar/show_snackbar.dart';
import 'package:lingo_keep/features/words/domain/entity/word_entity.dart';
import 'package:lingo_keep/features/words/domain/usecases/add_word_usecase.dart';
import 'package:lingo_keep/features/words/domain/usecases/delete_words_usecase.dart';
import 'package:lingo_keep/features/words/domain/usecases/edit_words_usecase.dart';
import 'package:lingo_keep/features/words/domain/usecases/get_words_usecase.dart';
import 'package:get/get.dart';
import 'package:lingo_keep/features/words/params/words_params.dart';

class WordsController extends GetxController {
  /// ----- Constructor -----
  WordsController(
    this._getWordsUseCase,
    this._addWordUseCase,
    this._editWordsUseCase,
    this._deleteWordsUseCase,
  );

  @override
  void onInit() {
    super.onInit();
    getWords();
    scrollController.addListener(scrollListener);
  }

  @override
  void dispose() {
    super.dispose();
    wordController.dispose();
    meaningController.dispose();
    scrollController
      ..removeListener(scrollListener)
      ..dispose();
  }

  /// ----- UseCases -----
  final GetWordsUseCase _getWordsUseCase;
  final AddWordUseCase _addWordUseCase;
  final EditWordsUseCase _editWordsUseCase;
  final DeleteWordsUseCase _deleteWordsUseCase;

  /// ----- Variables -----
  final RxList<WordEntity> words = RxList.empty();
  WordsParams wordsParams = WordsParams();
  int page = 0;
  bool stopLoad = false;
  WordEntity? chooseWord;

  /// ------ Controllers ------
  final TextEditingController wordController = TextEditingController();
  final TextEditingController meaningController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  /// ------ Statuses ------

  /// ------ Functions ------
  void goToAddPage({WordEntity? word}) {
    chooseWord = word;
    wordController.text = chooseWord?.word ?? '';
    meaningController.text = chooseWord?.meaning ?? '';
    Get.toNamed(Routes.wordAddPage);
  }

  void submitButton() {
    if (wordController.text.isEmpty || meaningController.text.isEmpty) {
      showMySnackBar(title: Get.context!.translate.please_fill_all_fields);
    } else {
      wordsParams.word = wordController.text;
      wordsParams.meaning = meaningController.text;
      if (chooseWord == null) {
        addWord();
      } else {
        wordsParams.wordEntity = chooseWord;
        editWord();
      }
    }
  }

  void scrollListener() {
    if (stopLoad) {
      return;
    }
    if (scrollController.position.pixels >
        (scrollController.position.maxScrollExtent * 0.8)) {
      page = page + 1;
      wordsParams.page = page;
      getWords();
    }
  }

  /// ------ Api Calls ------
  Future<void> getWords() async {
    await _getWordsUseCase(wordsParams).then(
      (value) => value.fold(
        (data) {
          words.addAll(data);
          if (data.length < 50) {
            stopLoad = true;
          }
        },
        (error) {
          showMySnackBar(title: error.errorMessage);
          stopLoad = true;
        },
      ),
    );
  }

  Future<void> addWord() async {
    await _addWordUseCase(wordsParams).then(
      (value) => value.fold(
        (data) {
          words.add(data);
          wordController.clear();
          meaningController.clear();
          showMySnackBar(
            title: '${data.word} ${Get.context!.translate.added_successfully}',
            error: false,
          );
        },
        (error) {
          showMySnackBar(title: error.errorMessage);
        },
      ),
    );
  }

  Future<void> deleteWord({WordEntity? word}) async {
    wordsParams.wordEntity = word;
    await _deleteWordsUseCase(wordsParams).then(
      (value) => value.fold(
        (data) {
          words.remove(word);
          showMySnackBar(
            title: '${word?.word ?? ''} Deleted Successfully',
            error: false,
          );
        },
        (error) {
          showMySnackBar(title: error.errorMessage);
        },
      ),
    );
  }

  Future<void> editWord() async {
    await _editWordsUseCase(wordsParams).then(
      (value) => value.fold(
        (data) {
          final int index = words.indexWhere(
            (element) => element.id == chooseWord?.id,
          );
          if (index != -1) {
            words[index] = data;
          }
          wordController.clear();
          meaningController.clear();
          Get.back();
          showMySnackBar(
            title: '${data.word} Edited Successfully',
            error: false,
          );
        },
        (error) {
          showMySnackBar(title: error.errorMessage);
        },
      ),
    );
  }
}
