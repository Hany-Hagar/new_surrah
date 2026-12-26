import '../utils/theme.dart';
import '../../const/app_design.dart';
import '../widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomCard extends StatelessWidget {
  final String? title;
  final Widget? child;
  final String? value;
  final double? radius;
  final double? elevation;
  final Color? borderColor;
  final Color? backgroundColor;
  final Clip? clipBehavior;
  final bool semanticContainer;
  final EdgeInsetsGeometry? padding;

  const CustomCard({
    super.key,
    this.title,
    this.value,
    this.child,
    this.radius,
    this.padding,
    this.elevation,
    this.borderColor,
    this.clipBehavior,
    this.backgroundColor,
    this.semanticContainer = true,
  });

  EdgeInsetsGeometry get _defaultPadding => EdgeInsetsDirectional.symmetric(
    vertical: AppDesign.sGapM,
    horizontal: AppDesign.sCardPad,
  );

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: elevation,
      margin: EdgeInsets.zero,
      clipBehavior: clipBehavior,
      semanticContainer: semanticContainer,
      color: backgroundColor ?? AppColors.accentSoft(context),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius ?? AppDesign.rCard),
        side: borderColor == null
            ? BorderSide.none
            : BorderSide(width: 1.5, color: borderColor!),
      ),
      child: Padding(
        padding: padding ?? _defaultPadding,
        child: _Body(title: title, value: value, child: child),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  final String? title;
  final String? value;
  final Widget? child;
  const _Body({this.title, this.value, this.child});

  @override
  Widget build(BuildContext context) {
    final content = child ?? _Value(value: value ?? '');

    if (title == null) return content;

    return Column(
      spacing: 8.h,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [_Title(title!), if (child != null || value != null) content],
    );
  }
}

class _Title extends StatelessWidget {
  final String title;
  const _Title(this.title);

  @override
  Widget build(BuildContext context) {
    return CustomText(
      title,
      size: 12,
      type: AppFont.body,
      weight: FontWeight.w500,
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    );
  }
}

class _Value extends StatelessWidget {
  final String value;
  const _Value({required this.value});

  @override
  Widget build(BuildContext context) {
    return CustomText(
      value,
      size: 12,
      type: AppFont.body,
      weight: FontWeight.w500,
      color: Theme.of(context).colorScheme.onSurface,
    );
  }
}
