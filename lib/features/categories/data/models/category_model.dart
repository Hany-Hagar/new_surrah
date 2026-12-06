import 'category_icon.dart';
import 'package:drift/drift.dart';
import '../../../../core/enum/category_type.dart';
import '../../../../core/enum/category_color.dart';
import '../../../../core/services/drift_service.dart';
import '../../../../core/extensions/category_extensions.dart';

class CategoryModel {
  final int id;
  final String? name;
  final String? systemKey;
  final CategoryType type;
  final CategoryIcon icon;
  final CategoryColor color;

  const CategoryModel({
    required this.id,
    required this.type,
    required this.name,
    required this.icon,
    required this.systemKey,
    required this.color,
  });

  factory CategoryModel.fromRow(Category row) => CategoryModel(
    id: row.id,
    type: row.type,
    name: row.name,
    systemKey: row.systemKey,
    icon: row.iconKey.toIcon(),
    color: row.colorKey.toColor(),
  );

  CategoriesCompanion toInsert() => CategoriesCompanion.insert(
    type: type,
    name: Value(name),
    iconKey: icon.iconKey,
    colorKey: color.colorKey,
    systemKey: Value(systemKey),
  );
}
