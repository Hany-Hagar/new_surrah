import 'core/utils/theme.dart';
import 'package:flutter/material.dart';
import 'features/splash/views/splash_view.dart';
import 'translations/generated/translations.g.dart';
import 'package:native_theme_mode/native_theme_mode.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  LocaleSettings.useDeviceLocale();
  await NativeThemeMode.instance.ensureInitialized();
  runApp(TranslationProvider(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      minTextAdapt: true,
      splitScreenMode: true,
      designSize: const Size(360, 800),
      builder: (context, child) {
        final locale = TranslationProvider.of(context).flutterLocale;
        return MaterialApp(
          locale: locale,
          title: 'Surrah App',
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          supportedLocales: AppLocaleUtils.supportedLocales,
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          home: const SplashView(),
        );
      },
    );
  }
}