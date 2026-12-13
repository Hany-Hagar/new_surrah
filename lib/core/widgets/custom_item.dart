import 'custom_text.dart';
import '../../const/app_design.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomItem extends StatelessWidget {
  final String title;
  final bool expand;
  final bool? selected;
  final double spacing;
  final IconData? icon;
  final Widget? child, subtitle, trailing;
  final Color? iconColor, backgroundColor;
  final VoidCallback? onTap;

  const CustomItem({
    super.key,
    required this.title,
    this.icon,
    this.child,
    this.onTap,
    this.selected,
    this.subtitle,
    this.trailing,
    this.iconColor,
    this.backgroundColor,
    this.spacing = 0,
    this.expand = false,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final body = child;
    final sel = selected;

    return Material(
      color: backgroundColor ?? scheme.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDesign.rTile),
        side: switch (sel) {
          null => BorderSide.none,
          true => BorderSide(color: scheme.primary, width: 1.5),
          false => BorderSide(color: scheme.outlineVariant),
        },
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
          child: Column(
            spacing: spacing.h,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
            children: [
              Row(
                spacing: 12.w,
                children: [
                  if (icon != null) _Leading(icon!, iconColor),
                  Expanded(child: _Texts(title, subtitle)),
                  if (trailing != null)
                    trailing!
                  else if (sel != null)
                    _SelectionIcon(sel),
                ],
              ),
              if (body != null) expand ? Expanded(child: body) : body,
            ],
          ),
        ),
      ),
    );
  }
}

class _Leading extends StatelessWidget {
  final IconData icon;
  final Color? color;
  const _Leading(this.icon, this.color);

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: 40.r,
      height: 40.r,
      decoration: BoxDecoration(
        color: color ?? scheme.outlineVariant,
        borderRadius: BorderRadius.circular(AppDesign.rTile),
      ),
      child: Icon(icon, size: 23.sp, color: scheme.onPrimary),
    );
  }
}

class _Texts extends StatelessWidget {
  final String title;
  final Widget? subtitle;
  const _Texts(this.title, this.subtitle);

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 2.h,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          title,
          fontSize: 15,
          font: AppFont.body,
          fontWeight: FontWeight.w600,
        ),
        ?subtitle,
      ],
    );
  }
}

class _SelectionIcon extends StatelessWidget {
  final bool selected;
  const _SelectionIcon(this.selected);

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 200),
      transitionBuilder: (child, anim) =>
          ScaleTransition(scale: anim, child: child),
      child: Icon(
        selected ? Icons.check_circle_rounded : Icons.circle_outlined,
        key: ValueKey(selected),
        size: 24.sp,
        color: selected ? scheme.primary : scheme.outline,
      ),
    );
  }
}