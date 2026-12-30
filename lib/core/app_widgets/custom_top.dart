import '../../const/app_design.dart';
import '../widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TopAction {
  final IconData icon;
  final VoidCallback onTap;
  const TopAction({required this.icon, required this.onTap});
}

class CustomTop extends StatelessWidget {
  final String? title;
  final Widget? top;
  final String? subtitle;
  final Widget? bottom;
  final CrossAxisAlignment align;
  final bool showBack;
  final List<TopAction> actions;

  const CustomTop({
    super.key,
    this.title,
    this.top,
    this.subtitle,
    this.bottom,
    this.align = CrossAxisAlignment.center,
    this.showBack = false,
    this.actions = const [],
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppDesign.barPadding(context),
      child: Row(
        children: [
          if (showBack) const _Arrow(),
          Expanded(
            child: Column(
              crossAxisAlignment: align,
              mainAxisSize: MainAxisSize.min,
              children: [
                _Top(title: title, child: top),
                _Bottom(subtitle: subtitle, child: bottom),
              ],
            ),
          ),
          for (final action in actions)
            Padding(
              padding: EdgeInsetsDirectional.only(start: 8.w),
              child: _ActionButton(action),
            ),
        ],
      ),
    );
  }
}

class _Top extends StatelessWidget {
  final String? title;
  final Widget? child;
  const _Top({this.title, this.child});

  @override
  Widget build(BuildContext context) {
    if (child != null) return child!;
    if (title == null) return const SizedBox.shrink();

    return CustomText(
      title!,
      size: 20,
      type: AppFont.head,
      weight: FontWeight.w700,
    );
  }
}

class _Bottom extends StatelessWidget {
  final String? subtitle;
  final Widget? child;
  const _Bottom({this.subtitle, this.child});

  @override
  Widget build(BuildContext context) {
    if (child != null) return child!;
    if (subtitle == null) return const SizedBox.shrink();

    return CustomText(
      subtitle!,
      size: 10.5,
      type: AppFont.body,
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    );
  }
}

class _ActionButton extends StatelessWidget {
  final TopAction action;
  const _ActionButton(this.action);

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.surface,
      clipBehavior: Clip.antiAlias,
      shape: CircleBorder(side: BorderSide(color: scheme.outline)),
      child: InkWell(
        onTap: action.onTap,
        child: SizedBox.square(
          dimension: 38.r,
          child: Icon(action.icon, size: 16.r, color: scheme.onSurface),
        ),
      ),
    );
  }
}

class _Arrow extends StatelessWidget {
  const _Arrow();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.maybePop(context),
      child: Padding(
        padding: EdgeInsetsDirectional.only(end: AppDesign.sScreenH),
        child: const Icon(Icons.arrow_back_ios_new, size: 20),
      ),
    );
  }
}
