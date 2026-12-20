import '../models/category_model.dart';
import '../../../../core/enum/type.dart';

class DefaultCategories {
  const DefaultCategories._();

  static const List<CategoryModel> data = [
    CategoryModel(
      name: null,
      systemKey: 'food',
      iconKey: 'fork_knife',
      colorKey: 'terracotta',
      type: Type.expense,
    ),
    CategoryModel(
      name: null,
      iconKey: 'car',
      colorKey: 'blue',
      systemKey: 'transport',
      type: Type.expense,
    ),
    CategoryModel(
      name: null,
      colorKey: 'mustard',
      systemKey: 'shopping',
      iconKey: 'shopping_cart',
      type: Type.expense,
    ),
    CategoryModel(
      name: null,
      colorKey: 'dusty_rose',
      systemKey: 'entertainment',
      iconKey: 'game_controller',
      type: Type.expense,
    ),
    CategoryModel(
      name: null,
      iconKey: 'house',
      systemKey: 'home',
      colorKey: 'brown',
      type: Type.expense,
    ),
    CategoryModel(
      name: null,
      iconKey: 'heart',
      systemKey: 'health',
      colorKey: 'forest_green',
      type: Type.expense,
    ),
    CategoryModel(
      name: null,
      colorKey: 'mauve',
      systemKey: 'bills',
      iconKey: 'receipt',
      type: Type.expense,
    ),
    CategoryModel(
      name: null,
      colorKey: 'teal',
      systemKey: 'education',
      iconKey: 'graduation_cap',
      type: Type.expense,
    ),
  ];
}
