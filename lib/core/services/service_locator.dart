import 'drift_service.dart';

import 'package:get_it/get_it.dart';

import '../../features/categories/database/categories_data.dart';
import '../../features/settings/presentation/manager/settings_cubit.dart';

final getIt = GetIt.instance;

void setupServiceLocator() {
  
  // DriftService
  getIt.registerLazySingleton<DriftService>(() => DriftService());

  // Settings
  getIt.registerLazySingleton<SettingsCubit>(() => SettingsCubit());

  // Categories
  getIt.registerLazySingleton<CategoriesData>(
    () => CategoriesData(service: getIt<DriftService>()),
  );


}
