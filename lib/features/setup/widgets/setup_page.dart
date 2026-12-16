import 'package:flutter/material.dart';

import '../../../const/app_design.dart';
import '../../../core/widgets/custom_text.dart';

class SetupPage extends StatelessWidget {
  final String title;
  final String description;
  final List<Widget> children;
  const SetupPage({
    super.key,
    required this.title,
    required this.description,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(AppDesign.sSetupH),
      child: Column(
        spacing: AppDesign.sSetupH,
        children: [
          _Title(title: title, description: description),
          Column(spacing: AppDesign.sGapM, children: children),
        ],
      ),
    );
  }
}

class _Title extends StatelessWidget {
  final String title;
  final String description;
  const _Title({required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;

    return Column(
      spacing: AppDesign.sGapBtn,
      children: [
        CustomText(
          title,
          size: 26,
          type: AppFont.head,
          color: s.primary,
          weight: FontWeight.w700,
          textAlign: TextAlign.center,
        ),
        CustomText(
          description,
          height: 1.5,
          size: 13.5,
          type: AppFont.body,
          color: s.onSurfaceVariant,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}