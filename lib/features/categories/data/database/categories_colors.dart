import 'package:flutter/material.dart';
import '../../../../core/enum/category_color.dart';

class CategoryColors {
  const CategoryColors._();

  static const String fallbackKey = 'stone';

  static const CategoryColor fallback = CategoryColor(
    Color(0xFF7C7468),
    Color(0xFFA8A094),
  );

  static const Map<String, CategoryColor> all = {
    'wine': CategoryColor(Color(0xFF8E2F3B), Color(0xFFD0707E)),
    'blue': CategoryColor(Color(0xFF3D77B5), Color(0xFF76AEE3)),
    'teal': CategoryColor(Color(0xFF2F8C8A), Color(0xFF6CC1BE)),
    'olive': CategoryColor(Color(0xFF7D8A3A), Color(0xFFAFBD6A)),
    'stone': fallback,
    'brown': CategoryColor(Color(0xFF8B5E3C), Color(0xFFBE8F6A)),
    'mauve': CategoryColor(Color(0xFF80609F), Color(0xFFB9A0D6)),
    'mustard': CategoryColor(Color(0xFFC79A2E), Color(0xFFE8BE5E)),
    'dusty_rose': CategoryColor(Color(0xFFB8587A), Color(0xFFE58FAF)),
    'terracotta': CategoryColor(Color(0xFFC0562F), Color(0xFFE07C4F)),
    'burnt_orange': CategoryColor(Color(0xFFD17A22), Color(0xFFEDA25A)),
    'forest_green': CategoryColor(Color(0xFF3F7F55), Color(0xFF7DBE90)),
  };

  static final Map<CategoryColor, String> _byColor = {
    for (final e in all.entries) e.value: e.key,
  };

  static List<String> get keys => all.keys.toList();

  static String? getKey(CategoryColor color) => _byColor[color];

  static CategoryColor fromKey(String key) => all[key] ?? fallback;
}

