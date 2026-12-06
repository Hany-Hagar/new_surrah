import 'package:flutter/material.dart';

class CategoryColor {
  final Color light;
  final Color dark;

  const CategoryColor(this.light, this.dark);

  Color adaptive(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? dark : light;
}
