import 'package:flutter/material.dart';

import '../../../../../const/app_design.dart';
import '../widgets/categories_body.dart';
import '../../../../../core/app_widgets/custom_top.dart';

class CategoriesView extends StatelessWidget {
  const CategoriesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomTop('Categories', showBack: false),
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
