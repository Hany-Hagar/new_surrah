import 'package:flutter/material.dart';
import '../../../const/app_design.dart';
import '../../../core/widgets/custom_text.dart';
import '../../../core/widgets/custom_skip.dart';
import '../../../core/widgets/custom_stepper.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../translations/generated/translations.g.dart';

class SetupHeader extends StatelessWidget {
  final int total;
  final bool showSkip;
  final VoidCallback onSkip;
  final PageController controller;
  const SetupHeader({
    super.key,
    required this.total,
    required this.onSkip,
    required this.showSkip,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 12.h,
      children: [
        Padding(
          padding: AppDesign.barPadding(context),
          child: CustomStepper(count: total, controller: controller),
        ),
        _BrandRow(showSkip: showSkip, onSkip: onSkip),
      ],
    );
  }
}

class _BrandRow extends StatelessWidget {
  final bool showSkip;
  final VoidCallback onSkip;
  const _BrandRow({required this.showSkip, required this.onSkip});

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppDesign.sScreenH),
      child: SizedBox(
        height: 24.h,
        child: Row(
          children: [
            Expanded(
              child: CustomText(
                fontSize: 11.5,
                color: s.primary,
                font: AppFont.body,
                context.t.core.brand,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (showSkip) CustomSkip(onTap: onSkip),
          ],
        ),
      ),
    );
  }
}