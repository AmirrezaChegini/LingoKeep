import 'package:hive_ce/hive_ce.dart';
import 'package:lingo_keep/core/constants/my_constants.dart';
import 'package:lingo_keep/core/error_handler/my_exception.dart';
import 'package:lingo_keep/features/quiz/domain/entity/question_entity.dart';
import 'package:lingo_keep/features/quiz/domain/entity/quiz_entity.dart';
import 'package:lingo_keep/features/quiz/params/quiz_params.dart';
import 'package:lingo_keep/features/words/domain/entity/word_entity.dart';

abstract class IQuizDatasource {
  Future<QuizEntity> createQuiz({required QuizParams params});
  Future<String> removeQuiz({required QuizParams params});
  Future<List<QuizEntity>> getQuizzes({required QuizParams params});
}

class QuizDatasourceLocalImpl implements IQuizDatasource {
  const QuizDatasourceLocalImpl();

  @override
  Future<QuizEntity> createQuiz({required QuizParams params}) async {
    try {
      final Box<WordEntity> wordBox = Hive.box(MyConstants.wordBox);
      final Box<QuizEntity> quizBox = Hive.box(MyConstants.quizBox);
      final List<WordEntity> allWords = wordBox.values.toList();
      allWords.shuffle();

      if (allWords.length < 20) {
        throw const MyException();
      }

      final List<WordEntity> quizWords = allWords.take(20).toList();

      int questionId = 1;
      final List<QuestionEntity> questions = quizWords.map((targetWord) {
        final List<String> otherMeanings = allWords
            .where((w) => w.id != targetWord.id)
            .map((w) => w.meaning ?? '')
            .where((m) => m.isNotEmpty)
            .toList();
        otherMeanings.shuffle();

        final List<String> answers = [
          targetWord.meaning ?? '',
          ...otherMeanings.take(3),
        ];
        answers.shuffle();

        return QuestionEntity(
          id: questionId++,
          title: targetWord.word,
          correctAnswer: targetWord.meaning,
          answers: answers,
        );
      }).toList();

      final QuizEntity quiz = QuizEntity(
        questions: questions,
        createdAt: DateTime.now(),
      );

      final int id = await quizBox.add(quiz);
      quiz.id = id;
      await quiz.save();

      return quiz;
    } catch (_) {
      rethrow;
    }
  }

  @override
  Future<List<QuizEntity>> getQuizzes({required QuizParams params}) async {
    try {
      final Box<QuizEntity> quizBox = Hive.box(MyConstants.quizBox);
      return quizBox.values.toList();
    } catch (_) {
      rethrow;
    }
  }

  @override
  Future<String> removeQuiz({required QuizParams params}) async {
    try {
      params.quiz?.delete();
      return 'Success';
    } catch (_) {
      rethrow;
    }
  }
}
