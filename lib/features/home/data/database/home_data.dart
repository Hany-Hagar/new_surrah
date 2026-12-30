import '../models/home_model.dart';
import '../../../../core/services/drift_service.dart';

class HomeData {
  final DriftService service;
  HomeData({required this.service});

  Stream<HomeModel> watch(DateTime now) {
    return service
        .watchHomeSummary(now)
        .map(
          (row) => HomeModel(
            net: row.read<double>('net'),
            income: row.read<double>('income'),
            expense: row.read<double>('expense'),
            lastMonthNet: row.readNullable<double>('last_month_net'),
          ),
        );
  }
}
