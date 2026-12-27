import 'category_icons.dart';
import 'package:flutter/material.dart';
import '../../../../../core/enum/type.dart';
import '../../manager/categories_cubit.dart';
import '../../manager/categories_states.dart';
import '../../../../../const/app_design.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/widgets/custom_list.dart';
import '../../../../../core/enum/category_color.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../data/database/categories_colors.dart';
import '../../../../../core/widgets/custom_toggle.dart';
import '../../../../../core/app_widgets/custom_item.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:new_surrah/core/app_widgets/custom_card.dart';
import '../../../../../core/extensions/category_extensions.dart';
import '../../../../../core/widgets/custom_text_form_field.dart';
import '../../../../../translations/generated/translations.g.dart';

class ManageCategoryBody extends StatelessWidget {
  const ManageCategoryBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoriesCubit, CategoriesStates>(
      builder: (context, state) => Form(
        key: context.categoriesCubit.formKey,
        child: Column(
          spacing: AppDesign.sGapS,
          children: [
            _Preview(),
            _Name(),
            _Type(),
            Expanded(child: _Icons()),
            _Colors(),
          ],
        ),
      ),
    );
  }
}

class _Preview extends StatelessWidget {
  const _Preview();

  @override
  Widget build(BuildContext context) {
    final cubit = context.categoriesCubit;
    return CustomItem(
      showIconCard: true,
      title: cubit.name.text,
      icon: cubit.icon.toIcon().icon,
      iconColor: cubit.color.adaptive(context),
      subtitle: CustomText(
        context.t.categories.manageCategory.previewHint,
        size: 11,
        type: AppFont.body,
        weight: FontWeight.w500,
        color: context.colors.onSurfaceVariant,
      ),
    );
  }
}

class _Name extends StatelessWidget {
  const _Name();

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      title: context.t.categories.manageCategory.name,
      child: MTextFormField(
        controller: context.categoriesCubit.name,
        onChanged: context.categoriesCubit.changeCategoryName,
        hintText: context.t.categories.manageCategory.nameHint,
      ),
    );
  }
}

class _Type extends StatelessWidget {
  const _Type();

  @override
  Widget build(BuildContext context) {
    final cubit = context.categoriesCubit;
    final strings = context.t.categories.manageCategory;
    return CustomItem(
      title: strings.type,
      backgroundColor: context.colors.surface,
      trailing: CustomToggle<Type>(
        selected: cubit.type,
        onChanged: cubit.changeCategoryType,
        items: {Type.income: strings.income, Type.expense: strings.expense},
      ),
    );
  }
}

class _Icons extends StatelessWidget {
  const _Icons();

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      title: context.t.categories.manageCategory.icon,
      scrollController: PrimaryScrollController.of(context),
      child: const PrimaryScrollController.none(child: CategoryIcons()),
    );
  }
}

class _Colors extends StatelessWidget {
  const _Colors();

  static final _colors = CategoryColors.data.values.toList();

  @override
  Widget build(BuildContext context) {
    final cubit = context.categoriesCubit;

    return CustomCard(
      title: context.t.categories.manageCategory.color,
      child: CustomList<CategoryColor>(
        gap: 0,
        items: _colors,
        padding: EdgeInsets.zero,
        columnSpans: List.filled(_colors.length, 3),
        itemBuilder: (color) => _ColorDot(
          color: color.adaptive(context),
          isSelected: cubit.color == color,
          onTap: () => cubit.changeCategoryColor(color),
        ),
      ),
    );
  }
}

class _ColorDot extends StatelessWidget {
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  const _ColorDot({
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          width: 36.r,
          height: 36.r,
          padding: EdgeInsets.all(4.r),
          duration: const Duration(milliseconds: 250),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              width: 2,
              color: color.withValues(alpha: isSelected ? 1 : 0),
            ),
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
        ),
      ),
    );
  }
}
