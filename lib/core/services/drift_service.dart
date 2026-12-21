import '../enum/type.dart';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../../features/categories/data/database/categories_table.dart';
import '../../features/transactions/data/database/transactions_table.dart';

part 'drift_service.g.dart';

@DriftDatabase(tables: [Categories, Transactions])
class DriftService extends _$DriftService {
  DriftService() : super(driftDatabase(name: 'app_db'));

  @override
  int get schemaVersion => 1;

  Map<TableInfo, List<TableInfo>> get dependents => {
    categories: [transactions],
  };

  void _notifyDependents(TableInfo table) {
    final related = dependents[table];
    if (related == null || related.isEmpty) return;
    notifyUpdates({
      for (final r in related) TableUpdate.onTable(r, kind: UpdateKind.update),
    });
  }

  Future<int> add<T extends Table, D>(
    TableInfo<T, D> table,
    Insertable<D> data,
  ) async {
    final id = await into(table).insert(data);
    _notifyDependents(table);
    return id;
  }

  Future<bool> edit<T extends Table, D>(
    TableInfo<T, D> table,
    Insertable<D> data,
  ) async {
    final ok = await update(table).replace(data);
    if (ok) _notifyDependents(table);
    return ok;
  }

  Future<int> remove<T extends Table, D>(TableInfo<T, D> table, int id) async {
    final rows = await (delete(
      table,
    )..where((t) => (t as dynamic).id.equals(id))).go();
    if (rows > 0) _notifyDependents(table);
    return rows;
  }

  Future<List<D>> getAll<T extends Table, D>(TableInfo<T, D> table) =>
      select(table).get();

  Stream<List<D>> watchAll<T extends Table, D>(TableInfo<T, D> table) =>
      select(table).watch();
}
