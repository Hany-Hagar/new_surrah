import '../../const/app_design.dart';
import '../widgets/custom_text.dart';
import 'package:flutter/material.dart';

class CustomTop extends StatelessWidget {
  final String title;
  final bool showBack;

  const CustomTop(this.title, {super.key, this.showBack = true});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppDesign.barPadding(context),
      child: Row(
        children: [
          if (showBack)
            GestureDetector(
              onTap: () => Navigator.maybePop(context),
              child: const Icon(Icons.arrow_back, size: 20),
            ),

          Expanded(child: _Row(title: title)),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final String title;
  const _Row({required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CustomText(
          title,
          size: 20,
          type: AppFont.head,
          weight: FontWeight.w700,
        ),
      ],
    );
  }
}
