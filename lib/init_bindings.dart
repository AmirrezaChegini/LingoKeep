import 'package:get/get.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:lingo_keep/core/constants/my_constants.dart';
import 'package:lingo_keep/core/network/http_request.dart';
import 'package:lingo_keep/core/network/http_request_impl.dart';
import 'package:lingo_keep/features/quiz/domain/entity/question_entity.dart';
import 'package:lingo_keep/features/quiz/domain/entity/quiz_entity.dart';
import 'package:lingo_keep/features/words/domain/entity/word_entity.dart';
import 'package:lingo_keep/hive_registrar.g.dart';

void initBindings() {
  /// ----- Classes -----
  Get.put<IHttpRequest>(HttpRequestImpl());
}

Future<void> initHive() async {
  await Hive.initFlutter();
  Hive.registerAdapters();
  await Future.wait([
    Hive.openBox<WordEntity>(MyConstants.wordBox),
    Hive.openBox<QuestionEntity>(MyConstants.questionBox),
    Hive.openBox<QuizEntity>(MyConstants.quizBox),
  ]);
}
