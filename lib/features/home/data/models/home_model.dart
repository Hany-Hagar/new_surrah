import '../../../../core/services/service_locator.dart';
import '../../../settings/presentation/manager/settings_cubit.dart';

class HomeModel {
  final double net;
  final double income;
  final double expense;
  final double? lastMonthNet;

  const HomeModel({
    this.net = 0,
    this.income = 0,
    this.expense = 0,
    this.lastMonthNet,
  });

  double get balance => getIt<SettingsCubit>().state.openingBalance + net;

  double get monthNet => income - expense;

  double? get monthDiff =>
      lastMonthNet == null ? null : monthNet - lastMonthNet!;
}
