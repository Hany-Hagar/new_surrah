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
  final Clip? clipBehavior;
  final Color? backgroundColor;
  final bool semanticContainer;
  final EdgeInsetsGeometry? padding;
  final ScrollController? scrollController;

  const CustomCard({
    super.key,
    this.title,
    this.value,
    this.child,
    this.radius,
    this.padding,
    this.elevation,
    this.clipBehavior,
    this.backgroundColor,
    this.semanticContainer = true,
    this.scrollController,
  });

  EdgeInsetsGeometry get _defaultPadding => EdgeInsetsDirectional.symmetric(
    vertical: AppDesign.sGapM,
    horizontal: AppDesign.sCardPad,
  ).copyWith(end: scrollController != null ? 0 : AppDesign.sCardPad);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: elevation,
      margin: EdgeInsets.zero,
      clipBehavior: clipBehavior,
      semanticContainer: semanticContainer,
      color: backgroundColor ?? Theme.of(context).colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius ?? AppDesign.rCard),
      ),
      child: Padding(
        padding: padding ?? _defaultPadding,
        child: _Body(
          title: title,
          value: value,
          scrollController: scrollController,
          child: child,
        ),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  final String? title;
  final String? value;
  final Widget? child;
  final ScrollController? scrollController;

  const _Body({this.title, this.value, this.child, this.scrollController});

  @override
  Widget build(BuildContext context) {
    Widget content = child ?? _Value(value: value ?? '');
    if (scrollController != null) {
      content = _Scroll(controller: scrollController!, child: content);
    }
    if (title == null) return content;

    return Column(
      spacing: 8.h,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Title(title!),
        if (child != null || value != null)
          if (scrollController != null) Flexible(child: content) else content,
      ],
    );
  }
}

class _Scroll extends StatelessWidget {
  final Widget child;
  final ScrollController controller;
  const _Scroll({required this.child, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      thickness: 4.w,
      thumbVisibility: true,
      controller: controller,
      radius: Radius.circular(4.r),
      child: ScrollConfiguration(
        behavior: ScrollConfiguration.of(context).copyWith(scrollbars: false),
        child: SingleChildScrollView(
          controller: controller,
          padding: EdgeInsetsDirectional.only(end: AppDesign.sCardPad),
          child: child,
        ),
      ),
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
