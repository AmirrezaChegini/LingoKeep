import 'package:hive_ce/hive_ce.dart';
import 'package:lingo_keep/core/constants/my_constants.dart';
import 'package:lingo_keep/features/words/domain/entity/word_entity.dart';
import 'package:lingo_keep/features/words/params/words_params.dart';

abstract class IWordsDatasource {
  Future<List<WordEntity>> getWords({required WordsParams params});
  Future<WordEntity> addWord({required WordsParams params});
  Future<WordEntity> editWord({required WordsParams params});
  Future<String> deleteWord({required WordsParams params});
}

class WordsDatasourceLocalImpl implements IWordsDatasource {
  const WordsDatasourceLocalImpl();

  @override
  Future<List<WordEntity>> getWords({required WordsParams params}) async {
    try {
      final Box<WordEntity> wordBox = Hive.box(MyConstants.wordBox);
      final List<WordEntity> wordList = wordBox.values
          .skip((params.page ?? 0) * 50)
          .take(50)
          .toList();
      return wordList;
    } catch (_) {
      rethrow;
    }
  }

  @override
  Future<WordEntity> addWord({required WordsParams params}) async {
    try {
      final Box<WordEntity> wordBox = Hive.box(MyConstants.wordBox);
      final WordEntity newWord = WordEntity(
        word: params.word,
        meaning: params.meaning,
      );
      final int id = await wordBox.add(newWord);
      newWord.id = id;
      await newWord.save();
      return newWord;
    } catch (_) {
      rethrow;
    }
  }

  @override
  Future<String> deleteWord({required WordsParams params}) async {
    try {
      params.wordEntity?.delete();
      return '';
    } catch (_){
      rethrow;
    }
  }

  @override
  Future<WordEntity> editWord({required WordsParams params}) async {
    try {
      params.wordEntity?.word = params.word;
      params.wordEntity?.meaning = params.meaning;
      await params.wordEntity?.save();
      return params.wordEntity ?? WordEntity();
    } catch (_){
      rethrow;
    }
  }
}
