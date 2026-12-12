import '../models/category_model.dart';
import '../../../../core/enum/category_type.dart';

class DefaultCategories {
  const DefaultCategories._();

  static const List<CategoryModel> data = [
    CategoryModel(
      name: null,
      systemKey: 'food',
      iconKey: 'fork_knife',
      colorKey: 'terracotta',
      type: CategoryType.expense,
    ),
    CategoryModel(
      name: null,
      iconKey: 'car',
      colorKey: 'blue',
      systemKey: 'transport',
      type: CategoryType.expense,
    ),
    CategoryModel(
      name: null,
      colorKey: 'mustard',
      systemKey: 'shopping',
      iconKey: 'shopping_cart',
      type: CategoryType.expense,
    ),
    CategoryModel(
      name: null,
      colorKey: 'dusty_rose',
      systemKey: 'entertainment',
      iconKey: 'game_controller',
      type: CategoryType.expense,
    ),
    CategoryModel(
      name: null,
      iconKey: 'house',
      systemKey: 'home',
      colorKey: 'brown',
      type: CategoryType.expense,
    ),
    CategoryModel(
      name: null,
      iconKey: 'heart',
      systemKey: 'health',
      colorKey: 'forest_green',
      type: CategoryType.expense,
    ),
    CategoryModel(
      name: null,
      colorKey: 'mauve',
      systemKey: 'bills',
      iconKey: 'receipt',
      type: CategoryType.expense,
    ),
    CategoryModel(
      name: null,
      colorKey: 'teal',
      systemKey: 'education',
      iconKey: 'graduation_cap',
      type: CategoryType.expense,
    ),
  ];
}