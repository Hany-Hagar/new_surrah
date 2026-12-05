import 'package:flutter/material.dart';

class OnboardingModel {
  final String title;
  final String? note;
  final String enDark;
  final String arDark;
  final String enLight;
  final String arLight;
  final String? subtitle;
  final String description;

  const OnboardingModel({
    this.note,
    this.subtitle,
    required this.title,
    required this.enDark,
    required this.arDark,
    required this.enLight,
    required this.arLight,
    required this.description,
  });

  String image(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    if (isArabic) return isLight ? arLight : arDark;
    return isLight ? enLight : enDark;
  }
}