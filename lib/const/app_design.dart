import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

abstract class AppDesign {
  // ── Input field ────────────────────────────────────
  static double get fieldPadV => 14.h;

  // ── Chip ───────────────────────────────────────────
  static double get chipPadV => 5.h;
  static double get chipPadH => 11.w;

  // ── Borders ────────────────────────────────────────
  static const double elevation = 0;
  static const double borderWidth = 1;
  static const double dividerThickness = 1;
  static const double borderWidthFocus = 1.5;

  // ── Switch / Toggle ────────────────────────────────
  static double get sSetupH => 24.w;
  static double get hSwitch => 26.h;
  static double get hToggle => 30.h;
  static double get wSwitch => 44.w;
  static double get rToggle => rBadge;
  static double get toggleInset => 2.r;
  static const double switchOutline = 0;
  static double get wToggleSegment => 50.w;
  static double get toggleSegmentPadH => 6.w;
  static double get rToggleThumb => rBadge;

  // ── Heights ────────────────────────────────────────
  static double get hItem => 50.h;
  static double get hField => 52.h;
  static double get hBanner => 41.h;
  static double get hButton => 52.h;
  static double get hNavBar => 66.h;
  static double get hButtonLg => 56.h;

  // ── Radii ──────────────────────────────────────────
  static double get rBar => 4.r;
  static double get rTab => 8.r;
  static double get rTrack => 3.r;
  static double get rTile => 12.r;
  static double get rCard => 16.r;
  static double get rBadge => 99.r;
  static double get rButton => 16.r;
  static double get rCardMd => 20.r;
  static double get rCardLg => 22.r;

  // ── Spacing ────────────────────────────────────────
  static double get sGapS => 8.h;
  static double get sGapM => 14.h;
  static double get sGapBtn => 10.h;
  static double get sTitleGap => 4.h;
  static double get sCardPad => 16.w;
  static double get sScreenH => 20.w;
  static double get sHeaderGap => 6.h;
  static double get sSectionTop => 18.h;

  // ── Paddings ───────────────────────────────────────
  static EdgeInsets get screenPadding =>
      EdgeInsets.symmetric(horizontal: sScreenH);

  static EdgeInsetsDirectional barPadding(BuildContext context) =>
      EdgeInsetsDirectional.only(
        end: sScreenH,
        bottom: sGapS,
        start: sScreenH,
        top: MediaQuery.paddingOf(context).top - 5.h,
      );
}
