import 'custom_text.dart';

import 'package:flutter/material.dart';

import '../../translations/generated/translations.g.dart';

class CustomSkip extends StatelessWidget {
  final VoidCallback onTap;
  const CustomSkip({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: CustomText(
        size: 12,
        type: AppFont.body,
        context.t.core.skip,
        weight: FontWeight.w500,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
    );
  }
}
