import 'package:drift/drift.dart';
import '../../../../core/enum/category_type.dart';

class Categories extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().nullable()();
  TextColumn get iconKey => text()();
  TextColumn get colorKey => text()();
  TextColumn get systemKey => text().nullable()();
  IntColumn get type => intEnum<CategoryType>()();
}
