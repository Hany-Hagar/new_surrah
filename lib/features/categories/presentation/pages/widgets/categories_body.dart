import 'package:flutter/material.dart';
import '../views/manage_category_view.dart';
import '../../manager/categories_cubit.dart';
import '../../manager/categories_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/category_model.dart';
import '../../../../../core/widgets/custom_list.dart';
import '../../../../../core/widgets/custom_divider.dart';
import '../../../../../core/app_widgets/custom_item.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/services/navigation_service.dart';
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
        final data = context.categoriesCubit.categories;
        return CustomList<CategoryModel>(
          items: data,
          separator: CustomDivider(),
          loadingItem: CategoryModel.dummy(),
          isLoading: state is CategoriesLoading,
          padding: EdgeInsets.only(bottom: 10.h),
          itemBuilder: (item) => CustomItem(
            showCard: false,
            icon: item.icon,
            showIconCard: true,
            iconColor: item.color(context),
            title: item.displayName(context),
            selected: context.categoriesCubit.selectedDefault.contains(item),
            onTap: () =>
                NavTo.push(context, ManageCategoryView(category: item)),
          ),
        );
      },
    );
  }
}
