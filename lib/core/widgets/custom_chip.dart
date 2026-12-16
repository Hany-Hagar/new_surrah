import 'package:flutter/material.dart';

import 'custom_text.dart';

class CustomChip extends StatelessWidget {
  final String label;
  final Color? color;
  final bool selected;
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
    final foreground = selected ? primary : scheme.onSurfaceVariant;
    final background = selected
        ? primary.withValues(alpha: 0.15)
        : Colors.transparent;
    final border = selected
        ? primary.withValues(alpha: 0.75)
        : scheme.outlineVariant;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(30),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeInOut,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: border, width: selected ? 1.5 : 1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (leading != null) ...[leading!, const SizedBox(width: 5)],
              CustomText(
                label,
                height: 1.2,
                size: 12.5,
                type: AppFont.body,
                weight: FontWeight.w600,
                color: foreground,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
