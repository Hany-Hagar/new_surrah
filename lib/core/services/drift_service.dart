import 'package:drift/drift.dart';
import 'package:new_surrah/core/enum/type.dart';
import 'package:drift_flutter/drift_flutter.dart';
import '../../features/categories/data/database/categories_table.dart';
import '../../features/transactions/data/database/transactions_table.dart';

part 'drift_service.g.dart';

@DriftDatabase(tables: [Categories, Transactions])
class DriftService extends _$DriftService {
  DriftService() : super(driftDatabase(name: 'app_db'));

  @override
  int get schemaVersion => 1;

  Future<int> add<T extends Table, D>(
    TableInfo<T, D> table,
    Insertable<D> data,
  ) => into(table).insert(data);

  Future<bool> edit<T extends Table, D>(
    TableInfo<T, D> table,
    Insertable<D> data,
  ) => update(table).replace(data);

  Future<int> remove<T extends Table, D>(TableInfo<T, D> table, int id) =>
      (delete(table)..where((t) => (t as dynamic).id.equals(id))).go();

  Future<List<D>> getAll<T extends Table, D>(TableInfo<T, D> table) =>
      select(table).get();

  Stream<List<D>> watchAll<T extends Table, D>(TableInfo<T, D> table) =>
      select(table).watch();
}
