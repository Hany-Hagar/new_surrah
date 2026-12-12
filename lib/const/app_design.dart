import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

abstract class AppDesign {
  // ── Radii ──────────────────────────────────────────
  static double get rButton => 12.r;
  static double get rCard => 16.r;
  static double get rCardLg => 26.r;
  static double get rTile => 9.r;
  static double get rTab => 8.r;
  static double get rBadge => 99.r;
  static double get rBar => 4.r;
  static double get rTrack => 3.r;

  // ── Spacing ────────────────────────────────────────
  static double get sScreenH => 12.w;
  static double get sCardPad => 16.w;
  static double get sGapS => 8.h;
  static double get sGapM => 14.h;

  // ── Heights ────────────────────────────────────────
  static double get hField => 52.h;
  static double get hButton => 52.h;

  // ── Input field ────────────────────────────────────
  static double get fieldPadV => 14.h;

  // ── Chip ───────────────────────────────────────────
  static double get chipPadH => 11.w;
  static double get chipPadV => 5.h;

  // ── Borders ────────────────────────────────────────
  static const double elevation = 0;
  static const double borderWidth = 1;
  static const double dividerThickness = 1;
  static const double borderWidthFocus = 1.5;

  // ── Paddings ───────────────────────────────────────
  static EdgeInsetsDirectional barPadding(BuildContext context) =>
      EdgeInsetsDirectional.only(
        start: sScreenH,
        end: sScreenH,
        top: MediaQuery.paddingOf(context).top,
      );
}