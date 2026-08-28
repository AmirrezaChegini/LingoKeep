import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:lingo_keep/common_ui/theme/my_theme.dart';
import 'package:lingo_keep/common_ui/theme/theme_service.dart';
import 'package:lingo_keep/core/routers/my_routes.dart';
import 'package:lingo_keep/core/utils/auth_storage.dart';
import 'package:lingo_keep/core/utils/local_storage.dart';
import 'package:lingo_keep/core/utils/locale_controller.dart';
import 'package:lingo_keep/core/utils/my_device.dart';
import 'package:lingo_keep/init_bindings.dart';
import 'package:lingo_keep/l10n/app_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Future.wait([
    LocalStorage.init(),
    initHive(),
    MyDevice.setPortrait()
  ]);
  AuthStorage.loadData();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      theme: MyTheme.light,
      darkTheme: MyTheme.dark,
      themeMode: ThemeService.getTheme(),
      locale: LocaleController.getLocale(),
      fallbackLocale: const Locale('en', 'US'),
      supportedLocales: const [
        Locale('en', 'US'),
        Locale('fa', 'IR'),
      ],
      getPages: appPages,
      initialRoute: Routes.masterPage,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      initialBinding: BindingsBuilder(initBindings),
    );
  }
}
