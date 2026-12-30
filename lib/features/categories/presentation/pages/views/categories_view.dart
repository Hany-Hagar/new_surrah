import 'manage_category_view.dart';
import 'package:flutter/material.dart';
import '../widgets/categories_body.dart';
import '../../../../../const/app_design.dart';
import '../../../../../core/app_widgets/custom_top.dart';
import '../../../../../core/widgets/custom_add_button.dart';
import '../../../../../core/services/navigation_service.dart';
import '../../../../../translations/generated/translations.g.dart';

class CategoriesView extends StatelessWidget {
  const CategoriesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: _Floating(),
      body: Column(
        children: [
          CustomTop(showBack: false, title: context.t.categories.title),
          Expanded(
            child: Padding(
              padding: AppDesign.screenPadding,
              child: CategoriesBody(),
            ),
          ),
        ],
      ),
    );
  }
}

class _Floating extends StatelessWidget {
  const _Floating();

  @override
  Widget build(BuildContext context) {
    return CustomAddButton(
      onPressed: () => NavTo.push(context, ManageCategoryView()),
    );
  }
}
