import 'package:drift/drift.dart';

import '../../../../core/enum/type.dart';
import '../../../../core/services/drift_service.dart';

class CategoryModel {
  final int id;
  final String? name;
  final String iconKey;
  final String colorKey;
  final String? systemKey;
  final Type type;

  const CategoryModel({
    this.id = 0,
    this.systemKey,
    required this.type,
    required this.name,
    required this.iconKey,
    required this.colorKey,
  });

  factory CategoryModel.dummy() => const CategoryModel(
    id: 0,
    type: Type.expense,
    name: 'Loading...',
    iconKey: 'loading',
    colorKey: 'loading',
  );

  factory CategoryModel.fromRow(Category row) => CategoryModel(
    id: row.id,
    type: row.type,
    name: row.name,
    colorKey: row.colorKey,
    iconKey: row.iconKey,
    systemKey: row.systemKey,
  );

  CategoriesCompanion toInsert() => CategoriesCompanion.insert(
    type: type,
    iconKey: iconKey,
    name: Value(name),
    colorKey: colorKey,
    systemKey: Value(systemKey),
  );

    CategoriesCompanion toUpdate() => CategoriesCompanion(
    id: Value(id),
    type: Value(type),
    iconKey: Value(iconKey),
    name: Value(name),
    colorKey: Value(colorKey),
    systemKey: Value(systemKey),
  );
}
