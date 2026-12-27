import 'setup_page.dart';
import 'package:flutter/material.dart';
import '../../../const/app_design.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/widgets/custom_list.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/app_widgets/custom_item.dart';
import '../../../core/services/navigation_service.dart';
import '../../../core/extensions/category_extensions.dart';
import '../../../translations/generated/translations.g.dart';
import '../../categories/data/database/default_categories.dart';
import '../../categories/presentation/manager/categories_cubit.dart';
import '../../categories/presentation/manager/categories_states.dart';
import '../../categories/presentation/pages/views/manage_category_view.dart';

class SetupCategories extends StatelessWidget {
  const SetupCategories({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.t.setup.categories;
    return SetupPage(
      title: t.title,
      description: t.description,
      children: const [_Categories(), _Button()],
    );
  }
}

class _Categories extends StatelessWidget {
  const _Categories();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoriesCubit, CategoriesStates>(
      builder: (context, state) {
        final data =
            DefaultCategories.data + context.categoriesCubit.categories;
        return CustomList(
          items: data,
          gap: AppDesign.sGapS,
          columnSpans: List.filled(data.length, 12),
          itemBuilder: (item) => CustomItem(
            icon: item.icon,
            showIconCard: true,
            iconColor: item.color(context),
            title: item.displayName(context),
            onTap: () => context.categoriesCubit.toggleDefault(item),
            selected: context.categoriesCubit.selectedDefault.contains(item),
          ),
        );
      },
    );
  }
}

class _Button extends StatelessWidget {
  const _Button();

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      outlined: true,
      icon: Icons.add,
      context.t.setup.categories.add,
      onPressed: () => NavTo.push(context, const ManageCategoryView()),
    );
  }
}
