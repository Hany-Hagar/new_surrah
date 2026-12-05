import 'package:flutter/material.dart';
import '../../../../core/utils/theme.dart';
import '../../../../core/widgets/custom_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../translations/generated/translations.g.dart';

class OnBoardingHeader extends StatelessWidget {
  final int count;
  final bool showSkip;
  final VoidCallback onSkip;
  final PageController controller;
  const OnBoardingHeader({
    super.key,
    required this.count,
    required this.onSkip,
    required this.showSkip,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: 12.h,
        left: AppDimens.sScreenH,
        right: AppDimens.sScreenH,
      ),
      child: SizedBox(
        height: 24.h,
        child: Row(
          spacing: 16.w,
          children: [
            Expanded(child: _Indicator(controller: controller, count: count)),
            if (showSkip) _SkipButton(onTap: onSkip),
          ],
        ),
      ),
    );
  }
}

class _Indicator extends StatelessWidget {
  final int count;
  final PageController controller;
  const _Indicator({required this.controller, required this.count});

  double get _page {
    final ready = controller.hasClients && controller.position.haveDimensions;
    return ready ? controller.page ?? 0 : controller.initialPage.toDouble();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (_, _) => Row(
        spacing: 8.w,
        children: List.generate(
          count,
          (i) => Expanded(
            child: _Bar(progress: (_page - i + 1).clamp(0.0, 1.0).toDouble()),
          ),
        ),
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  final double progress;
  const _Bar({required this.progress});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final radius = BorderRadius.circular(AppDimens.rTrack);

    return Container(
      height: 3.h,
      decoration: BoxDecoration(color: colors.outline, borderRadius: radius),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: FractionallySizedBox(
          widthFactor: progress,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: colors.primary,
              borderRadius: radius,
            ),
            child: SizedBox(height: 3.h),
          ),
        ),
      ),
    );
  }
}

class _SkipButton extends StatelessWidget {
  final VoidCallback onTap;
  const _SkipButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: CustomText(
        fontSize: 12,
        font: AppFont.body,
        context.t.on_boarding.skip,
        fontWeight: FontWeight.w500,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
    );
  }
}