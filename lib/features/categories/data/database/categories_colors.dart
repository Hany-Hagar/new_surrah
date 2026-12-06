import 'package:flutter/material.dart';
import '../../../../core/enum/category_color.dart';

class CategoryColors {
  CategoryColors._();

  // Data
  static const Map<String, CategoryColor> data = {
    'wine': CategoryColor(Color(0xFF8E2F3B), Color(0xFFD0707E)),
    'blue': CategoryColor(Color(0xFF3D77B5), Color(0xFF76AEE3)),
    'teal': CategoryColor(Color(0xFF2F8C8A), Color(0xFF6CC1BE)),
    'olive': CategoryColor(Color(0xFF7D8A3A), Color(0xFFAFBD6A)),
    'stone': CategoryColor(Color(0xFF7C7468), Color(0xFFA8A094)),
    'brown': CategoryColor(Color(0xFF8B5E3C), Color(0xFFBE8F6A)),
    'mauve': CategoryColor(Color(0xFF80609F), Color(0xFFB9A0D6)),
    'mustard': CategoryColor(Color(0xFFC79A2E), Color(0xFFE8BE5E)),
    'dusty_rose': CategoryColor(Color(0xFFB8587A), Color(0xFFE58FAF)),
    'terracotta': CategoryColor(Color(0xFFC0562F), Color(0xFFE07C4F)),
    'burnt_orange': CategoryColor(Color(0xFFD17A22), Color(0xFFEDA25A)),
    'forest_green': CategoryColor(Color(0xFF3F7F55), Color(0xFF7DBE90)),
  };

  // fromKey
  static CategoryColor fromKey(String key) =>
      data[key] ?? data['blue']!; 
}
