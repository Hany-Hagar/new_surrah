import '../../const/app_design.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomStepper extends StatelessWidget {
  final int count;
  final PageController controller;
  const CustomStepper({
    super.key,
    required this.count,
    required this.controller,
  });

  double get _page {
    final ready = controller.hasClients && controller.position.haveDimensions;
    return ready ? controller.page ?? 0 : controller.initialPage.toDouble();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 24.h,
      child: ListenableBuilder(
        listenable: controller,
        builder: (_, _) => Row(
          spacing: AppDesign.sHeaderGap,
          children: List.generate(
            count,
            (i) => Expanded(
              child: _Bar(fill: (_page - i + 1).clamp(0.0, 1.0).toDouble()),
            ),
          ),
        ),
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  final double fill;
  const _Bar({required this.fill});

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;
    final radius = BorderRadius.circular(AppDesign.rTrack);

    return Container(
      height: 4.h,
      decoration: BoxDecoration(color: s.outline, borderRadius: radius),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: FractionallySizedBox(
          widthFactor: fill,
          child: DecoratedBox(
            decoration: BoxDecoration(color: s.primary, borderRadius: radius),
            child: const SizedBox.expand(),
          ),
        ),
      ),
    );
  }
}