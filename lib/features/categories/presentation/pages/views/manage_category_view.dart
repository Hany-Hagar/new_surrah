import 'package:flutter/material.dart';

import '../../manager/categories_cubit.dart';
import '../../../../../const/app_design.dart';
import '../../manager/categories_states.dart';
import '../widgets/manage_category_body.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/category_model.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/services/service_locator.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/services/snack_bar_service.dart';
import '../../../../../core/extensions/category_extensions.dart';

class ManageCategoryView extends StatelessWidget {
  final CategoryModel? category;
  const ManageCategoryView({super.key, this.category});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<CategoriesCubit>()..initData(category: category),
      child: BlocListener<CategoriesCubit, CategoriesStates>(
        listener: (context, state) {
          if (state is ManageCategorySuccess) {
            SnackBarService.success(
              context: context,
              message: "تم حفظ الفئة بنجاح",
            );
            Navigator.pop(context);
          } else if (state is ManageCategoryFailure) {
            SnackBarService.failure(context: context, message: state.message);
          }
        },
        child: Scaffold(
          appBar: AppBar(),
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: AppDesign.sScreenH),
              child: Column(
                spacing: AppDesign.sGapS,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Title(),
                  Expanded(child: ManageCategoryBody()),
                  _Button(isLoading: false),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Title extends StatelessWidget {
  const _Title();

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 4.h,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          "فئة جديدة",
          height: 1,
          size: 30,
          type: AppFont.body,
          weight: FontWeight.w700,
        ),
        CustomText(
          "سمّها واختار شكلها ولونها",
          size: 13.5,
          type: AppFont.body,
          weight: FontWeight.w400,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ],
    );
  }
}

class _Button extends StatelessWidget {
  final bool isLoading;
  const _Button({required this.isLoading});

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      "حفظ",
      isLoading: isLoading,
      onPressed: context.cubit.addCategory,
    );
  }
}
