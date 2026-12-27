import 'package:flutter/material.dart';
import '../../manager/categories_cubit.dart';
import '../../manager/categories_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/category_icon.dart';
import '../../../../../core/widgets/custom_list.dart';
import '../../../data/database/categories_icons.dart';
import '../../../../../core/widgets/custom_divider.dart';
import '../../../../../core/app_widgets/custom_icon.dart';
import '../../../../../core/extensions/category_extensions.dart';

class CategoryIcons extends StatelessWidget {
  const CategoryIcons({super.key});

  @override
  Widget build(BuildContext context) {
    final data = CategoriesIcons.sections.values.toList();
    return BlocBuilder<CategoriesCubit, CategoriesStates>(
      builder: (context, state) => CustomList(
        gap: 0,
        items: data,
        separator: CustomDivider(),
        columnSpans: List.filled(data.length, 24),
        itemBuilder: (item) => _IconsRow(icons: item),
        physics: const NeverScrollableScrollPhysics(),
      ),
    );
  }
}

class _IconsRow extends StatelessWidget {
  final List<CategoryIcon> icons;
  const _IconsRow({required this.icons});

  @override
  Widget build(BuildContext context) {
    return CustomList<CategoryIcon>(
      gap: 0,
      items: icons,
      columnSpans: List.filled(icons.length, 3),
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (icon) => CustomIcon(
        icon: icon.icon,
        isSelected: context.categoriesCubit.icon == icon.key,
        color: context.categoriesCubit.color.adaptive(context),
        onTap: () => context.categoriesCubit.changeCategoryIcon(icon.key),
      ),
    );
  }
}
