import 'package:flutter/material.dart';

import '../services/service_locator.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../features/settings/presentation/manager/settings_cubit.dart';

enum AppFont {
  head(ar: 'NotoNaskh', en: 'Fraunces'),
  body(ar: 'IBMPlexArabic', en: 'Inter'),
  figures(ar: 'Fraunces', en: 'Fraunces');

  const AppFont({required this.ar, required this.en});
  final String ar;
  final String en;
  String family() => getIt<SettingsCubit>().state.lang == 'ar' ? ar : en;
}

class CustomText extends StatelessWidget {
  final String text;
  final double? size;
  final Color? color;
  final AppFont? type;
  final double? height;
  final FontWeight? weight;
  final TextAlign? textAlign;
  final double? letterSpacing;

  const CustomText(
    this.text, {
    super.key,
    this.size,
    this.type,
    this.color,
    this.weight,
    this.height,
    this.textAlign,
    this.letterSpacing,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: TextStyle(
        height: height,
        fontWeight: weight,
        fontSize: size?.sp,
        fontFamily: type?.family(),
        letterSpacing: letterSpacing?.sp,
        color: color ?? Theme.of(context).colorScheme.onSurface,
      ),
    );
  }
}
