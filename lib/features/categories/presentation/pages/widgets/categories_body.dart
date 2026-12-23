import 'package:flutter/material.dart';
import '../../manager/categories_cubit.dart';
import '../../manager/categories_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/category_model.dart';
import '../../../../../core/widgets/custom_list.dart';
import '../../../../../core/widgets/custom_divider.dart';
import '../../../../../core/app_widgets/custom_item.dart';
import '../../../../../core/extensions/category_extensions.dart';

class CategoriesBody extends StatelessWidget {
  const CategoriesBody({super.key});

  @override
  Widget build(BuildContext context) {
    return _Categories();
  }
}

class _Categories extends StatelessWidget {
  const _Categories();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoriesCubit, CategoriesStates>(
      builder: (context, state) {
        final data = context.cubit.categories;
        return CustomList<CategoryModel>(
          items: data,
          separator: CustomDivider(),
          loadingItem: CategoryModel.dummy(),
          isLoading: state is CategoriesLoading,
          columnSpans: List.filled(data.length, 24),
          itemBuilder: (item) => CustomItem(
            showCard: false,
            icon: item.icon,
            iconColor: item.color(context),
            title: item.displayName(context),
            onTap: () => context.cubit.toggleDefault(item),
            selected: context.cubit.selectedDefault.contains(item),
          ),
        );
      },
    );
  }
}
