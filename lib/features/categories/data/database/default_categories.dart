import '../models/category_model.dart';
import '../../../../core/enum/type.dart';

class DefaultCategories {
  const DefaultCategories._();

  static const List<CategoryModel> data = [
    // Expenses
    CategoryModel(
      name: null,
      systemKey: 'food',
      iconKey: 'fork_knife',
      colorKey: 'terracotta',
      type: Type.expense,
    ),
    CategoryModel(
      name: null,
      systemKey: 'transport',
      iconKey: 'car',
      colorKey: 'blue',
      type: Type.expense,
    ),
    CategoryModel(
      name: null,
      systemKey: 'bills',
      iconKey: 'receipt',
      colorKey: 'mauve',
      type: Type.expense,
    ),
    CategoryModel(
      name: null,
      systemKey: 'home',
      iconKey: 'house',
      colorKey: 'brown',
      type: Type.expense,
    ),
    CategoryModel(
      name: null,
      systemKey: 'health',
      iconKey: 'heart',
      colorKey: 'forest_green',
      type: Type.expense,
    ),
    CategoryModel(
      name: null,
      systemKey: 'shopping',
      iconKey: 'shopping_cart',
      colorKey: 'mustard',
      type: Type.expense,
    ),
    CategoryModel(
      name: null,
      systemKey: 'entertainment',
      iconKey: 'game_controller',
      colorKey: 'dusty_rose',
      type: Type.expense,
    ),
    // Income
    CategoryModel(
      name: null,
      systemKey: 'salary',
      iconKey: 'money',
      colorKey: 'forest_green',
      type: Type.income,
    ),
    CategoryModel(
      name: null,
      systemKey: 'business',
      iconKey: 'storefront',
      colorKey: 'mustard',
      type: Type.income,
    ),
    CategoryModel(
      name: null,
      systemKey: 'gift',
      iconKey: 'gift',
      colorKey: 'dusty_rose',
      type: Type.income,
    ),
  ];
}
