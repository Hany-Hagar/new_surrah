import 'package:flutter/material.dart';

enum CategoryColor {
  terracotta(light: Color(0xFFC0562F), dark: Color(0xFFE07C4F)),
  wine(light: Color(0xFF8E2F3B), dark: Color(0xFFD0707E)),
  burntOrange(light: Color(0xFFD17A22), dark: Color(0xFFEDA25A)),
  mustard(light: Color(0xFFC79A2E), dark: Color(0xFFE8BE5E)),
  olive(light: Color(0xFF7D8A3A), dark: Color(0xFFAFBD6A)),
  forestGreen(light: Color(0xFF3F7F55), dark: Color(0xFF7DBE90)),
  teal(light: Color(0xFF2F8C8A), dark: Color(0xFF6CC1BE)),
  blue(light: Color(0xFF3D77B5), dark: Color(0xFF76AEE3)),
  mauve(light: Color(0xFF80609F), dark: Color(0xFFB9A0D6)),
  dustyRose(light: Color(0xFFB8587A), dark: Color(0xFFE58FAF)),
  brown(light: Color(0xFF8B5E3C), dark: Color(0xFFBE8F6A)),
  stone(light: Color(0xFF7C7468), dark: Color(0xFFA8A094));

  const CategoryColor({required this.light, required this.dark});

  final Color light;
  final Color dark;

  Color adaptive(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? dark : light;
}
