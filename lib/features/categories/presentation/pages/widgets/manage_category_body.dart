import 'custom_selectable.dart';

import 'package:flutter/material.dart';

import '../../manager/categories_cubit.dart';
import '../../manager/categories_states.dart';
import '../../../../../const/app_design.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/category_icon.dart';
import '../../../../../core/enum/category_type.dart';
import '../../../../../core/app_widgets/custom_item.dart';
import '../../../../../core/widgets/custom_list.dart';
import '../../../../../core/enum/category_color.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../data/database/categories_icons.dart';
import '../../../data/database/categories_colors.dart';
import '../../../../../core/widgets/custom_toggle.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/extensions/category_extensions.dart';
import '../../../../../core/widgets/custom_text_form_field.dart';

class ManageCategoryBody extends StatelessWidget {
  const ManageCategoryBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoriesCubit, CategoriesStates>(
      builder: (context, state) => Form(
        key: context.cubit.formKey,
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
    final cubit = context.cubit;
    return CustomItem(
      title: cubit.name.text,
      icon: cubit.icon.toIcon().icon,
      iconColor: cubit.color.adaptive(context),
      subtitle: CustomText(
        "هكذا هتظهر في الفئات",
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
    final cubit = context.cubit;
    return CustomItem(
      spacing: 8,
      title: "الاسم",
      child: MTextFormField(
        controller: cubit.name,
        hintText: "أدخل اسم الفئة",
        onChanged: cubit.changeCategoryName,
      ),
    );
  }
}

class _Type extends StatelessWidget {
  const _Type();

  @override
  Widget build(BuildContext context) {
    final cubit = context.cubit;
    return CustomItem(
      title: "النوع",
      backgroundColor: context.colors.surface,
      trailing: CustomToggle<CategoryType>(
        onChanged: cubit.changeCategoryType,
        selected: cubit.type,
        items: const {
          CategoryType.income: "دخل",
          CategoryType.expense: "مصروف",
        },
      ),
    );
  }
}

class _Icons extends StatelessWidget {
  const _Icons();

  static final _sections = CategoriesIcons.sections.values.toList();

  @override
  Widget build(BuildContext context) {
    final cubit = context.cubit;
    final color = cubit.color.adaptive(context);

    return CustomItem(
      title: "الأيقونة",
      expand: true,
      child: Scrollbar(
        controller: cubit.iconsController,
        thumbVisibility: true,
        radius: Radius.circular(8.r),
        child: ListView.separated(
          controller: cubit.iconsController,
          separatorBuilder: (_, _) => const Divider(),
          itemCount: _sections.length,
          itemBuilder: (context, index) {
            final icons = _sections[index];
            return CustomList<CategoryIcon>(
              gap: 0,
              items: icons,
              columnSpans: List.filled(icons.length, 3),
              itemBuilder: (icon) => CustomSelectable(
                color: color,
                icon: icon.icon,
                isSelected: cubit.icon == icon.key,
                onTap: () => cubit.changeCategoryIcon(icon.key),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _Colors extends StatelessWidget {
  const _Colors();

  static final _colors = CategoryColors.data.values.toList();

  @override
  Widget build(BuildContext context) {
    final cubit = context.cubit;

    return CustomItem(
      title: "اللون",
      child: CustomList<CategoryColor>(
        gap: 0,
        padding: EdgeInsets.zero,
        items: _colors,
        columnSpans: List.filled(_colors.length, 3),
        itemBuilder: (color) => CustomSelectable(
          color: color.adaptive(context),
          isSelected: cubit.color == color,
          onTap: () => cubit.changeCategoryColor(color),
        ),
      ),
    );
  }
}
