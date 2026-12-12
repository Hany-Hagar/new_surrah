import 'package:flutter/material.dart';
import '../../../const/app_design.dart';
import '../../../core/widgets/custom_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SetupPage extends StatelessWidget {
  final String title;
  final String description;
  final List<Widget> children;
  const SetupPage({
    super.key,
    required this.title,
    required this.description,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: AppDesign.sScreenH),
      child: Column(
        children: [
          SizedBox(height: 24.h),
          _Title(title: title, description: description),
          SizedBox(height: 24.h),
          Column(spacing: 12.h, children: children),
          SizedBox(height: 16.h),
        ],
      ),
    );
  }
}

class _Title extends StatelessWidget {
  final String title;
  final String description;
  const _Title({required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;

    return Column(
      spacing: 10.h,
      children: [
        CustomText(
          title,
          fontSize: 26,
          font: AppFont.head,
          color: s.primary,
          fontWeight: FontWeight.w700,
          textAlign: TextAlign.center,
        ),
        CustomText(
          description,
          height: 1.5,
          fontSize: 13.5,
          font: AppFont.body,
          color: s.onSurfaceVariant,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}