import 'custom_text.dart';
import '../../const/app_design.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomItem extends StatelessWidget {
  final String title;
  final Widget? child;
  final IconData? icon;
  final bool expand;
  final double spacing;
  final Color? iconColor;
  final Widget? subtitle;
  final Widget? trailing;
  final Color? backgroundColor;
  const CustomItem({
    super.key,
    this.icon,
    this.child,
    this.trailing,
    this.subtitle,
    this.iconColor,
    this.expand = false,
    this.spacing = 0,
    required this.title,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor ?? theme.surface,
        borderRadius: BorderRadius.circular(AppDesign.rCard),
      ),
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      child: Column(
        spacing: spacing.h,
        mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            spacing: 12.w,
            children: [
              if (icon != null) _Leading(icon: icon, color: iconColor),
              Expanded(
                child: _Texts(title: title, subtitle: subtitle),
              ),
              ?trailing,
            ],
          ),
          if (child != null) expand ? Expanded(child: child!) : child!,
        ],
      ),
    );
  }
}

class _Leading extends StatelessWidget {
  final Color? color;
  final IconData? icon;
  const _Leading({required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: 40.r,
      height: 40.r,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color ?? scheme.outlineVariant,
      ),
      child: Icon(icon, size: 23.sp, color: scheme.onPrimary),
    );
  }
}

class _Texts extends StatelessWidget {
  final String title;
  final Widget? subtitle;
  const _Texts({required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 2.h,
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
