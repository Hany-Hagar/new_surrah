import 'core/utils/theme.dart';
import 'package:flutter/material.dart';
import 'core/utils/my_bloc_observer.dart';
import 'features/splash/views/splash_view.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';
import 'translations/generated/translations.g.dart';
import 'package:native_theme_mode/native_theme_mode.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = MyBlocObserver();
  LocaleSettings.useDeviceLocale();
  await NativeThemeMode.instance.ensureInitialized();
  final dir = await getApplicationDocumentsDirectory();
  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: HydratedStorageDirectory(dir.path),
  );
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
