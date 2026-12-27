import '../enum/type.dart';
import '../enum/category_color.dart';
import 'package:flutter/material.dart';
import '../services/service_locator.dart';
import '../../translations/generated/translations.g.dart';
import '../../features/categories/data/models/category_icon.dart';
import '../../features/categories/data/models/category_model.dart';
import '../../features/categories/data/database/categories_icons.dart';
import '../../features/categories/data/database/categories_colors.dart';
import '../../features/categories/presentation/manager/categories_cubit.dart';

extension CategoryModelX on CategoryModel {
  // icon
  IconData get icon => CategoriesIcons.fromKey(iconKey).icon;
  // color
  Color color(BuildContext context) =>
      CategoryColors.fromKey(colorKey).adaptive(context);
  // display name
  String displayName(BuildContext context) {
    final key = systemKey;
    if (key == null) return name ?? '';
    return context.t.categories.categories[key] ?? key;
  }
}

extension CategoryIconX on CategoryIcon {
  String get iconKey => CategoriesIcons.getKey(this);
}

extension CategoriesContext on BuildContext {
  CategoriesCubit get categoriesCubit => getIt<CategoriesCubit>();
  ColorScheme get colors => Theme.of(this).colorScheme;
}

extension CategoryX on String {
  CategoryIcon toIcon() => CategoriesIcons.fromKey(this);
  CategoryColor toColor() => CategoryColors.fromKey(this);
}

extension CategoryListX on List<CategoryModel> {
  List<CategoryModel> ofType(Type type) =>
      where((c) => c.type == type).toList();
}
