import 'package:flutter/material.dart';

import '../../../../core/utils/theme.dart';

import 'package:flutter_svg/flutter_svg.dart';

import '../../data/models/on_boarding_model.dart';
import '../../../../core/widgets/custom_text.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnBoardingCard extends StatelessWidget {
  final OnboardingModel model;
  const OnBoardingCard({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppDimens.sScreenH),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _Illustration(model: model),
          SizedBox(height: 32.h),
          _Title(model.title),
          if (model.subtitle != null) ...[
            SizedBox(height: 10.h),
            _Subtitle(model.subtitle!),
          ],
          SizedBox(height: 10.h),
          _Description(model.description),
        ],
      ),
    );
  }
}

class _Illustration extends StatelessWidget {
  final OnboardingModel model;
  const _Illustration({required this.model});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300.h,
      child: Center(
        child: Transform.scale(
          scale: ScreenUtil().scaleWidth,
          child: SvgPicture.asset(model.image(context)),
        ),
      ),
    );
  }
}

class _Title extends StatelessWidget {
  final String text;
  const _Title(this.text);

  @override
  Widget build(BuildContext context) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    return CustomText(
      text,
      fontSize: 28,
      height: 1.25,
      font: AppFont.head,
      textAlign: TextAlign.center,
      fontWeight: isArabic ? FontWeight.w700 : FontWeight.w600,
    );
  }
}

class _Subtitle extends StatelessWidget {
  final String text;
  const _Subtitle(this.text);

  @override
  Widget build(BuildContext context) {
    return CustomText(
      text,
      fontSize: 15,
      font: AppFont.body,
      fontWeight: FontWeight.w600,
      textAlign: TextAlign.center,
      color: Theme.of(context).colorScheme.primary,
    );
  }
}

class _Description extends StatelessWidget {
  final String text;
  const _Description(this.text);

  @override
  Widget build(BuildContext context) {
    return CustomText(
      text,
      fontSize: 13,
      height: 1.6,
      font: AppFont.body,
      fontWeight: FontWeight.w400,
      textAlign: TextAlign.center,
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    );
  }
}
