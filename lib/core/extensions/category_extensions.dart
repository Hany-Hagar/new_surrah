import '../../../core/enum/category_color.dart';
import '../../features/categories/data/models/category_icon.dart';
import '../../features/categories/data/database/categories_icons.dart';
import '../../features/categories/data/database/categories_colors.dart';

extension CategoryX on String {
  CategoryIcon toIcon() => CategoriesIcons.fromKey(this);
  CategoryColor toColor() => CategoryColors.fromKey(this);
}

extension CategoryColorX on CategoryColor {
  String get colorKey =>
      CategoryColors.getKey(this) ?? CategoryColors.fallbackKey;
}

extension CategoryIconX on CategoryIcon {
  String get iconKey => CategoriesIcons.getKey(this);
}
