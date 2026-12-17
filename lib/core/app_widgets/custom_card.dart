import '../utils/theme.dart';
import '../widgets/custom_text.dart';
import '../../const/app_design.dart';
import 'package:flutter/material.dart';

class CustomCard extends StatelessWidget {
  final Widget? child;
  final String? value;
  final double? radius;
  final Color? backgroundColor;
  final EdgeInsetsGeometry? padding; 
  const CustomCard({
    super.key,
    this.value,
    this.child,
    this.radius,
    this.padding,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius ?? AppDesign.rCard),
      ),
      color: backgroundColor ?? AppColors.accentSoft(context),
      child: Padding(
        padding:
            padding ??
            EdgeInsetsDirectional.symmetric(
              vertical: AppDesign.sGapM,
              horizontal: AppDesign.sCardPad,
            ),
        child: child ?? _Value(value: value ?? ''),
      ),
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