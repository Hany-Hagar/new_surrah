import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

enum AppFont {
  head(ar: 'NotoNaskh', en: 'Fraunces'),
  body(ar: 'IBMPlexArabic', en: 'Inter'),
  figures(ar: 'Fraunces', en: 'Fraunces');

  const AppFont({required this.ar, required this.en});
  final String ar;
  final String en;

  String family(bool isArabic) => isArabic ? ar : en;
}

class CustomText extends StatelessWidget {
  final String text;
  final AppFont? font;
  final double? fontSize;
  final double? letterSpacing;
  final double? height;
  final FontWeight? fontWeight;
  final Color? color;
  final TextAlign? textAlign;

  const CustomText(
    this.text, {
    super.key,
    this.font,
    this.fontSize,
    this.letterSpacing,
    this.height,
    this.fontWeight,
    this.color,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Text(
      text,
      textAlign: textAlign,
      style: TextStyle(
        height: height,
        fontSize: fontSize?.sp,
        letterSpacing: letterSpacing?.sp,
        fontWeight: fontWeight,
        color: color ?? Theme.of(context).colorScheme.onSurface,
        fontFamily: font?.family(isArabic),
      ),
    );
  }
}