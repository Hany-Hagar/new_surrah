import 'core/utils/theme.dart';
import 'package:flutter/material.dart';
import 'core/utils/my_bloc_observer.dart';
import 'core/services/version_service.dart';
import 'core/services/service_locator.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/splash/views/splash_view.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';
import 'features/layout/manager/layout_cubit.dart';
import 'translations/generated/translations.g.dart';
import 'features/settings/models/app_user_pref.dart';
import 'package:world_countries/world_countries.dart';
import 'package:native_theme_mode/native_theme_mode.dart';
import 'features/home/presentation/manager/home_cubit.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'features/settings/presentation/manager/settings_cubit.dart';
import 'features/categories/presentation/manager/categories_cubit.dart';
import 'features/transactions/presentation/manager/transactions_cubit.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = MyBlocObserver();
  LocaleSettings.useDeviceLocale();
  await NativeThemeMode.instance.ensureInitialized();
  final dir = await getApplicationDocumentsDirectory();
  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: HydratedStorageDirectory(dir.path),
  );
  serviceLocator();
  await VersionService.init();
  runApp(TranslationProvider(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => getIt<SettingsCubit>()),
        BlocProvider(create: (context) => getIt<LayoutCubit>()),
        BlocProvider(create: (context) => getIt<HomeCubit>()),
        BlocProvider(
          lazy: false,
          create: (context) => getIt<CategoriesCubit>(),
        ),
        BlocProvider(create: (context) => getIt<TransactionsCubit>()),
      ],
      child: BlocBuilder<SettingsCubit, AppUserPref>(
        builder: (context, state) => ScreenUtilInit(
          minTextAdapt: true,
          splitScreenMode: true,
          designSize: const Size(360, 800),
          builder: (context, child) {
            LocaleSettings.setLocaleRaw(state.lang);
            return MaterialApp(
              title: 'Surrah App',
              themeMode: state.theme,
              theme: AppTheme.light(),
              home: const SplashView(),
              darkTheme: AppTheme.dark(),
              locale: Locale(state.lang),
              supportedLocales: AppLocaleUtils.supportedLocales,
              localizationsDelegates: [
                GlobalWidgetsLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
                const TypedLocaleDelegate(),
              ],
            );
          },
        ),
      ),
    );
  }
}
