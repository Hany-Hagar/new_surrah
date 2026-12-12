import 'package:flutter/material.dart';

import '../services/service_locator.dart';
import '../../../core/enum/category_color.dart';
import '../../translations/generated/translations.g.dart';
import '../../features/categories/data/models/category_icon.dart';
import '../../features/categories/data/models/category_model.dart';
import '../../features/categories/data/database/categories_icons.dart';
import '../../features/categories/data/database/categories_colors.dart';
import '../../features/categories/presentation/manager/categories_cubit.dart';

extension CategoryX on String {
  CategoryIcon toIcon() => CategoriesIcons.fromKey(this);
  CategoryColor toColor() => CategoryColors.fromKey(this);
}

extension CategoryIconX on CategoryIcon {
  String get iconKey => CategoriesIcons.getKey(this);
}

extension CategoryModelX on CategoryModel {
  String displayName(BuildContext context) {
    final key = systemKey;
    if (key == null) return name ?? '';
    return context.t.categories.categories[key] ?? key;
  }
}

extension CategoriesContext on BuildContext {
  CategoriesCubit get cubit => getIt<CategoriesCubit>();
  ColorScheme get colors => Theme.of(this).colorScheme;
}
