import '../../const/app_design.dart';
import '../widgets/custom_text.dart';
import 'package:flutter/material.dart';

class CustomTop extends StatelessWidget {
  final String title;
  final bool showBack;
  final String? subtitle;
  final MainAxisAlignment alignment;
  const CustomTop(
    this.title, {
    super.key,
    this.subtitle,
    this.showBack = true,
    this.alignment = MainAxisAlignment.center,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppDesign.barPadding(context),
      child: Row(
        children: [
          if (showBack) const _Arrow(),
          Expanded(
            child: Row(
              mainAxisAlignment: alignment,
              children: [_Body(title: title, subtitle: subtitle)],
            ),
          ),
        ],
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

class _Body extends StatelessWidget {
  final String title;
  final String? subtitle;
  const new({required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Title(title: title),
        if (subtitle != null) _Subtitle(subtitle: subtitle!),
      ],
    );
  }
}

class _Title extends StatelessWidget {
  final String title;
  const _Title({required this.title});

  @override
  Widget build(BuildContext context) {
    return CustomText(
      title,
      size: 20,
      type: AppFont.head,
      weight: FontWeight.w700,
    );
  }
}

class _Subtitle extends StatelessWidget {
  final String subtitle;
  const _Subtitle({required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return CustomText(
      subtitle,
      size: 11,
      type: AppFont.body,
      weight: FontWeight.w400,
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    );
  }
}
