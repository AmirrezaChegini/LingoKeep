import 'package:lingo_keep/features/sample/presentation/binding/sample_binding.dart';
import 'package:lingo_keep/features/sample/presentation/ui/sample_page.dart';
import 'package:get/get.dart';

class Routes {
  static const Routes _i = Routes._internal();
  const Routes._internal();
  factory Routes() => _i;

  static const String samplePage = '/sample_page';
}

final List<GetPage> appPages = [
  GetPage(
    name: Routes.samplePage,
    page: () => const SamplePage(),
    binding: SampleBinding(),
  ),
];
