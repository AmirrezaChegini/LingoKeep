import 'package:lingo_keep/features/master/presentation/binding/master_binding.dart';
import 'package:lingo_keep/features/master/presentation/ui/master_page.dart';
import 'package:lingo_keep/features/quiz/presentation/ui/quiz_page.dart';
import 'package:lingo_keep/features/review/presentation/binding/review_binding.dart';
import 'package:lingo_keep/features/review/presentation/ui/review_page.dart';
import 'package:lingo_keep/features/quiz/presentation/binding/quiz_binding.dart';
import 'package:lingo_keep/features/quiz/presentation/ui/history_quiz_page.dart';
import 'package:lingo_keep/features/sample/presentation/binding/sample_binding.dart';
import 'package:lingo_keep/features/sample/presentation/ui/sample_page.dart';
import 'package:lingo_keep/features/add/presentation/binding/add_binding.dart';
import 'package:lingo_keep/features/add/presentation/ui/add_page.dart';
import 'package:lingo_keep/features/words/presentation/binding/words_binding.dart';
import 'package:lingo_keep/features/words/presentation/ui/words_page.dart';
import 'package:get/get.dart';

class Routes {
  static const Routes _i = Routes._internal();
  const Routes._internal();
  factory Routes() => _i;

  static const String samplePage = '/sample_page';
  static const String addPage = '/add_page';
  static const String masterPage = '/';
  static const String wordsPage = '/words_page';
  static const String reviewPage = '/review_page';
  static const String historyQuizPage = '/history_quiz_page';
  static const String quizPage = '/quiz_page';
}

final List<GetPage> appPages = [
  GetPage(
    name: Routes.samplePage,
    page: () => const SamplePage(),
    binding: SampleBinding(),
  ),
  GetPage(
    name: Routes.addPage,
    page: () => const AddPage(),
    binding: AddBinding(),
  ),
  GetPage(
    name: Routes.quizPage,
    page: () => const QuizPage(),
    binding: QuizBinding(),
  ),
  GetPage(
    name: Routes.masterPage,
    page: () => const MasterPage(),
    binding: MasterBinding(),
    children: [
      GetPage(
        name: Routes.wordsPage,
        page: () => const WordsPage(),
        binding: WordsBinding(),
        transition: Transition.fadeIn,
      ),
      GetPage(
        name: Routes.reviewPage,
        page: () => const ReviewPage(),
        binding: ReviewBinding(),
        transition: Transition.fadeIn,
      ),
      GetPage(
        name: Routes.historyQuizPage,
        page: () => const HistoryQuizPage(),
        binding: QuizBinding(),
        transition: Transition.fadeIn,
      ),
    ],
  ),
];
