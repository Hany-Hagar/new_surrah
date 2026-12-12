import 'package:flutter/material.dart';
import '../../../../core/enum/category_color.dart';

class CategoryColors {
  CategoryColors._();

  // Data
  static const Map<String, CategoryColor> data = {
    'terracotta': CategoryColor('terracotta', Color(0xFFC0562F), Color(0xFFE07C4F)),
    'mustard': CategoryColor('mustard', Color(0xFFC79A2E), Color(0xFFE8BE5E)),
    'forest_green': CategoryColor('forest_green', Color(0xFF3F7F55), Color(0xFF7DBE90)),
    'teal': CategoryColor('teal', Color(0xFF2F8C8A), Color(0xFF6CC1BE)),
    'blue': CategoryColor('blue', Color(0xFF3D77B5), Color(0xFF76AEE3)),
    'mauve': CategoryColor('mauve', Color(0xFF80609F), Color(0xFFB9A0D6)),
    'dusty_rose': CategoryColor('dusty_rose', Color(0xFFB8587A), Color(0xFFE58FAF)),
    'brown': CategoryColor('brown', Color(0xFF8B5E3C), Color(0xFFBE8F6A)),
  };

  // fromKey
  static CategoryColor fromKey(String key) =>
      data[key] ?? data['terracotta']!;
}