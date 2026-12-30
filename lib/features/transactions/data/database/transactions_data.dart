import 'package:drift/drift.dart';
import '../models/trnsactions_model.dart';
import '../../../../core/services/drift_service.dart';

class TransactionsData {
  final DriftService service;
  TransactionsData({required this.service});

  Stream<List<TransactionModel>> watch({int? limit}) {
    final query = service.select(service.transactions).join([
      innerJoin(
        service.categories,
        service.categories.id.equalsExp(service.transactions.categoryId),
      ),
    ])..orderBy([OrderingTerm.desc(service.transactions.date)]);
    if (limit != null) query.limit(limit);
    return query.watch().map(
      (rows) => rows
          .map(
            (r) => TransactionModel.fromRow(
              r.readTable(service.transactions),
              r.readTable(service.categories),
            ),
          )
          .toList(),
    );
  }

  Future<void> add(TransactionModel transaction) async {
    await service.add(service.transactions, transaction.toInsert());
  }

  Future<void> edit(TransactionModel transaction) async {
    await service.edit(service.transactions, transaction.toUpdate());
  }

  Future<void> remove(int id) async {
    await service.remove(service.transactions, id);
  }
}
