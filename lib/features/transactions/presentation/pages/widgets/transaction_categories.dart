import 'package:flutter/material.dart';
import '../../../../../core/enum/type.dart';
import '../../manager/transactions_cubit.dart';
import '../../manager/transactions_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../../core/widgets/custom_list.dart';
import '../../../../../core/app_widgets/custom_card.dart';
import '../../../../../core/app_widgets/custom_icon.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../categories/data/models/category_model.dart';
import '../../../../../core/extensions/category_extensions.dart';
import '../../../../../translations/generated/translations.g.dart';
import '../../../../categories/presentation/manager/categories_cubit.dart';
import '../../../../categories/presentation/manager/categories_states.dart';

class TransactionCategories extends StatelessWidget {
  const TransactionCategories({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return CustomCard(
      radius: 24.r,
      padding: EdgeInsets.all(10.w),
      borderColor: scheme.outlineVariant,
      child: Column(
        spacing: 8.h,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            context.t.transactions.manage.category,
            size: 13,
            type: AppFont.body,
            weight: FontWeight.w600,
          ),
          SizedBox(height: 213.h, child: const _Grid()),
        ],
      ),
    );
  }
}

class _Grid extends StatelessWidget {
  const _Grid();

  @override
  Widget build(BuildContext context) {
    final cubit = TransactionsCubit.get(context);

    return BlocBuilder<CategoriesCubit, CategoriesStates>(
      bloc: cubit.categoriesCubit,
      builder: (context, state) {
        return BlocBuilder<TransactionsCubit, TransactionsStates>(
          builder: (context, _) => CustomList<CategoryModel>(
            gap: 6.h,
            useScrollbar: true,
            columnSpans: const [6],
            controller: cubit.categoriesScroll,
            loadingItem: CategoryModel.dummy(),
            isLoading: state is CategoriesLoading,
            items: cubit.type == Type.income
                ? cubit.categoriesCubit.incomeCategories
                : cubit.categoriesCubit.expenseCategories,
            itemBuilder: (category) => _Tile(
              category: category,
              onTap: () => cubit.changeCategory(category),
              isSelected: category.id == cubit.category.id,
            ),
          ),
        );
      },
    );
  }
}

class _Tile extends StatelessWidget {
  final CategoryModel category;
  final bool isSelected;
  final VoidCallback onTap;

  const _Tile({
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        spacing: 4.h,
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomIcon(
            size: 46,
            ring: true,
            iconSize: 20,
            circle: true,
            icon: category.icon,
            isSelected: isSelected,
            fillColor: scheme.surfaceContainerHighest,
          ),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: CustomText(
              category.displayName(context),
              size: 11,
              type: AppFont.body,
              weight: FontWeight.w500,
              color: isSelected ? scheme.primary : scheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
