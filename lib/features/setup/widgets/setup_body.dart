import 'setup_customize.dart';
import 'setup_categories.dart';
import 'package:flutter/material.dart';


class SetupBody extends StatelessWidget {
  final PageController controller;
  final ValueChanged<int> onChanged;
  const SetupBody({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return PageView(
      controller: controller,
      onPageChanged: onChanged,
      children: const [
        SetupCustomize(),
        SetupCategories(),
        Placeholder(), // 3) التنبيه
        Placeholder(), // 4) الرصيد الحالي
      ],
    );
  }
}