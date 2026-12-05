import 'dart:math' as math;

import '../../../const/assets.dart';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/widgets/custom_text.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../translations/generated/translations.g.dart';

double _seg(double t, double from, double to, [Curve curve = Curves.easeOut]) =>
    curve.transform(((t - from) / (to - from)).clamp(0.0, 1.0));

bool _isLight(BuildContext context) =>
    Theme.of(context).brightness == Brightness.light;

class SplashBody extends StatelessWidget {
  final VoidCallback onFinished;
  const SplashBody({super.key, required this.onFinished});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 2000),
        onEnd: onFinished,
        builder: (context, t, _) {
          final reveal = _seg(t, 0.25, 0.70, Curves.easeInOutCubic);
          return Row(
            textDirection: TextDirection.ltr,
            mainAxisSize: MainAxisSize.min,
            children: [
              Transform.scale(
                scale:
                    1 +
                    0.08 * math.sin(_seg(t, 0, 0.2, Curves.linear) * math.pi),
                child: const _Avatar(),
              ),
              SizedBox(width: 17.w * reveal),
              ClipRect(
                child: Align(
                  alignment: Alignment.centerLeft,
                  widthFactor: reveal,
                  child: _TextBlock(t: t),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _TextBlock extends StatelessWidget {
  final double t;
  const _TextBlock({required this.t});

  @override
  Widget build(BuildContext context) {
    final tagline = _seg(t, 0.60, 0.95);
    return Column(
      spacing: 5.h,
      mainAxisSize: MainAxisSize.min,
      children: [
        Opacity(opacity: _seg(t, 0.40, 0.75), child: const _Surrah()),
        Opacity(
          opacity: tagline,
          child: Transform.translate(
            offset: Offset(0, 14.h * (1 - tagline)),
            child: const _Title(),
          ),
        ),
      ],
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar();

  @override
  Widget build(BuildContext context) {
    final asset = _isLight(context) ? Assets.splashLogo : Assets.splashLogoDark;
    return Transform.translate(
      offset: Offset(0, -3.5.h),
      child: Image.asset(asset, width: 58.w, height: 68.h),
    );
  }
}

class _Surrah extends StatelessWidget {
  const _Surrah();

  @override
  Widget build(BuildContext context) {
    final asset = _isLight(context) ? Assets.surrah : Assets.surrahDark;
    return SvgPicture.asset(asset, width: 183.w, height: 24.h);
  }
}

class _Title extends StatelessWidget {
  const _Title();

  @override
  Widget build(BuildContext context) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    return CustomText(
      font: AppFont.body,
      context.t.splash.tagline,
      fontSize: isArabic ? 27 : 14,
      fontWeight: FontWeight.w600,
    );
  }
}