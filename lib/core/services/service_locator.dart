import 'drift_service.dart';
import 'package:get_it/get_it.dart';
import '../../features/layout/manager/layout_cubit.dart';
import '../../features/categories/data/repo/categories_repo.dart';
import '../../features/transactions/data/repo/transactions_repo.dart';
import '../../features/categories/data/database/categories_data.dart';
import '../../features/categories/data/repo/categories_repo_impl.dart';
import '../../features/transactions/data/database/transactions_data.dart';
import '../../features/settings/presentation/manager/settings_cubit.dart';
import '../../features/transactions/data/repo/transactions_repo_impl.dart';
import '../../features/categories/presentation/manager/categories_cubit.dart';
import '../../features/transactions/presentation/manager/transactions_cubit.dart';

final getIt = GetIt.instance;

void serviceLocator() {
  // DriftService
  getIt.registerLazySingleton<DriftService>(() => DriftService());

  // Settings
  getIt.registerLazySingleton<SettingsCubit>(() => SettingsCubit());

  // Layout
  getIt.registerLazySingleton<LayoutCubit>(() => LayoutCubit());

  // Categories
  getIt.registerLazySingleton<CategoriesData>(
    () => CategoriesData(service: getIt<DriftService>()),
  );
  getIt.registerLazySingleton<CategoriesRepo>(
    () => CategoriesRepoImpl(data: getIt<CategoriesData>()),
  );
  getIt.registerLazySingleton<CategoriesCubit>(
    () => CategoriesCubit(repo: getIt<CategoriesRepo>())..watchCategories(),
  );

  // Transactions
  getIt.registerLazySingleton<TransactionsData>(
    () => TransactionsData(service: getIt<DriftService>()),
  );
  getIt.registerLazySingleton<TransactionsRepo>(
    () => TransactionsRepoImpl(data: getIt<TransactionsData>()),
  );
  getIt.registerLazySingleton<TransactionsCubit>(
    () => TransactionsCubit(
      repo: getIt<TransactionsRepo>(),
      categoriesCubit: getIt<CategoriesCubit>(),
    )..watchTransactions(),
  );
}
