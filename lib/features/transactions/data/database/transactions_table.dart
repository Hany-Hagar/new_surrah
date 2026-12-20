// ignore_for_file: recursive_getters
import 'package:drift/drift.dart';
import '../../../../core/enum/type.dart';
import '../../../categories/data/database/categories_table.dart';

class Transactions extends Table {
  IntColumn get id => integer().autoIncrement()();
  RealColumn get amount => real().check(amount.isBiggerThanValue(0))();
  IntColumn get type => intEnum<Type>()();
  IntColumn get categoryId =>
      integer().references(Categories, #id, onDelete: KeyAction.restrict)();
  DateTimeColumn get date => dateTime().clientDefault(() => DateTime.now())();
  TextColumn get note => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
