import 'custom_text.dart';

import 'package:flutter/material.dart';

class CustomChip extends StatelessWidget {
  final String label;
  final bool selected;
  final Color? color;
  final Widget? leading;
  final VoidCallback? onTap;

  const CustomChip(
    this.label, {
    super.key,
    this.color,
    this.onTap,
    this.leading,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final primary = color ?? scheme.primary;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Chip(
        avatar: leading,
        side: BorderSide.none,
        shape: const StadiumBorder(),
        visualDensity: VisualDensity.compact,
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        backgroundColor: selected ? primary : scheme.outlineVariant,
        label: CustomText(
          label,
          height: 2,
          fontSize: 12.5,
          font: AppFont.body,
          fontWeight: FontWeight.w600,
          color: selected ? scheme.onPrimary : scheme.onSurface,
        ),
      ),
    );
  }
}
