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
        Placeholder(), // 1) تخصيص
        Placeholder(), // 2) الفئات
        Placeholder(), // 3) التنبيه
        Placeholder(), // 4) الرصيد الحالي
      ],
    );
  }
}