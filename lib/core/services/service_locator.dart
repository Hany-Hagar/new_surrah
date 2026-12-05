import 'package:get_it/get_it.dart';

import '../../features/settings/presentation/manager/settings_cubit.dart';

final getIt = GetIt.instance;

void setupServiceLocator() {
  // SettingsCubit
  getIt.registerLazySingleton<SettingsCubit>(() => SettingsCubit());
}
