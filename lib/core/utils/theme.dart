import '../widgets/custom_text.dart';
import '../../const/app_design.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppColors {
  AppColors._();

  // ── Light ──
  static const bgL = Color(0xFFFBF6EE);
  static const inkL = Color(0xFF191410);
  static const keyL = Color(0xFFF3EADE);
  static const cardL = Color(0xFFFFFFFF);
  static const lineL = Color(0xFFE7DCCC);
  static const sandL = Color(0xFFEFE3D2);
  static const mutedL = Color(0xFF7A6E62);
  static const trackL = Color(0xFFEFE4D5);
  static const accentL = Color(0xFFC0562F);
  static const keyLineL = Color(0xFFEADFCE);
  static const onAccentL = Color(0xFFFFF6EF);
  static const accentSoftL = Color(0xFFF6E3D9);

  // ── Dark ──
  static const bgD = Color(0xFF17120E);
  static const inkD = Color(0xFFF6EEE4);
  static const keyD = Color(0xFF241C16);
  static const cardD = Color(0xFF221B15);
  static const lineD = Color(0xFF352A21);
  static const sandD = Color(0x21EFE3D2);
  static const mutedD = Color(0xFFA3948A);
  static const trackD = Color(0x1FF6EEE4);
  static const accentD = Color(0xFFE07C4F);
  static const keyLineD = Color(0xFF332820);
  static const onAccentD = Color(0xFF20130C);
  static const accentSoftD = Color(0x29E07C4F);

  // ── States ──
  static const up = Color(0xFF6FC79B);
  static const down = Color(0xFFE87A63);
  static const amberL = Color(0xFFD4962F);
  static const amberD = Color(0xFFDFA850);
  static const upL = Color(0xFF2E7B58);
  static const downL = Color(0xFFB24231);

  static Color upOf(BuildContext context) =>
      Theme.of(context).brightness == Brightness.light ? upL : up;

  static Color downOf(BuildContext context) =>
      Theme.of(context).brightness == Brightness.light ? downL : down;

  static Color amber(BuildContext context) =>
      Theme.of(context).brightness == Brightness.light ? amberL : amberD;

  static Color accentSoft(BuildContext context) =>
      Theme.of(context).brightness == Brightness.light
      ? accentSoftL
      : accentSoftD;
}

class AppTheme {
  AppTheme._();

  // ── Helpers ──
  static double get scrollGap => 6.w;
  static double get scrollWidth => 5.w;

  static OutlineInputBorder _fieldBorder(
    Color color, [
    double width = AppDesign.borderWidth,
  ]) => OutlineInputBorder(
    borderSide: BorderSide(color: color, width: width),
    borderRadius: BorderRadius.circular(AppDesign.rButton),
  );

  // ── Themes ──
  static ThemeData light() => _build(
    ink: AppColors.inkL,
    key: AppColors.keyL,
    card: AppColors.cardL,
    line: AppColors.lineL,
    scaffold: AppColors.bgL,
    muted: AppColors.mutedL,
    accent: AppColors.accentL,
    keyLine: AppColors.keyLineL,
    brightness: Brightness.light,
    onAccent: AppColors.onAccentL,
    statusBarIcons: Brightness.dark,
  );

  static ThemeData dark() => _build(
    ink: AppColors.inkD,
    key: AppColors.keyD,
    card: AppColors.cardD,
    line: AppColors.lineD,
    scaffold: AppColors.bgD,
    muted: AppColors.mutedD,
    accent: AppColors.accentD,
    brightness: Brightness.dark,
    keyLine: AppColors.keyLineD,
    onAccent: AppColors.onAccentD,
    statusBarIcons: Brightness.light,
  );

  // ── Build ──
  static ThemeData _build({
    required Color ink,
    required Color key,
    required Color card,
    required Color line,
    required Color muted,
    required Color accent,
    required Color keyLine,
    required Color scaffold,
    required Color onAccent,
    required Brightness brightness,
    required Brightness statusBarIcons,
  }) {
    final scheme = ColorScheme(
      surface: card,
      outline: line,
      onSurface: ink,
      primary: accent,
      secondary: accent,
      onError: onAccent,
      onPrimary: onAccent,
      onTertiary: onAccent,
      onSecondary: onAccent,
      error: AppColors.down,
      brightness: brightness,
      tertiary: AppColors.up,
      onSurfaceVariant: muted,
      outlineVariant: keyLine,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      brightness: brightness,
      scaffoldBackgroundColor: scaffold,
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: muted,
          textStyle: TextStyle(fontFamily: AppFont.body.family()),
        ),
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: accent,
        selectionHandleColor: accent,
      ),
      dividerTheme: DividerThemeData(
        color: line,
        thickness: AppDesign.dividerThickness,
      ),
      cardTheme: CardThemeData(
        color: card,
        elevation: AppDesign.elevation,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: line),
          borderRadius: BorderRadius.circular(AppDesign.rCard),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: card,
        elevation: AppDesign.elevation,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: line),
          borderRadius: BorderRadius.circular(AppDesign.rCard),
        ),
      ),
      timePickerTheme: TimePickerThemeData(
        dialTextColor: ink,
        dayPeriodColor: key,
        hourMinuteColor: key,
        backgroundColor: card,
        dialHandColor: accent,
        dayPeriodTextColor: ink,
        dialBackgroundColor: key,
        hourMinuteTextColor: ink,
        entryModeIconColor: muted,
        helpTextStyle: TextStyle(fontFamily: AppFont.body.family()),
        dayPeriodTextStyle: TextStyle(
          fontSize: 14.sp,
          fontFamily: AppFont.body.family(),
        ),
        dialTextStyle: TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.w500,
          fontFamily: AppFont.figures.family(),
        ),
        hourMinuteTextStyle: TextStyle(
          fontSize: 42.sp,
          fontWeight: FontWeight.w600,
          fontFamily: AppFont.figures.family(),
        ),
        shape: RoundedRectangleBorder(
          side: BorderSide(color: line),
          borderRadius: BorderRadius.circular(AppDesign.rCard),
        ),
      ),
      appBarTheme: AppBarTheme(
        foregroundColor: ink,
        backgroundColor: scaffold,
        elevation: AppDesign.elevation,
        scrolledUnderElevation: AppDesign.elevation,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarBrightness: brightness,
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: statusBarIcons,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accent,
          foregroundColor: onAccent,
          elevation: AppDesign.elevation,
          minimumSize: Size.fromHeight(AppDesign.hButton),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDesign.rButton),
          ),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        iconSize: 26.r,
        backgroundColor: accent,
        foregroundColor: onAccent,
        elevation: AppDesign.elevation,
        focusElevation: AppDesign.elevation,
        hoverElevation: AppDesign.elevation,
        highlightElevation: AppDesign.elevation,
        sizeConstraints: BoxConstraints.tightFor(width: 56.r, height: 56.r),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDesign.rButton),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: key,
        side: BorderSide(color: keyLine),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDesign.rBadge),
        ),
        padding: EdgeInsets.symmetric(
          vertical: AppDesign.chipPadV,
          horizontal: AppDesign.chipPadH,
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: scaffold,
        selectedItemColor: accent,
        unselectedItemColor: muted,
        elevation: AppDesign.elevation,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: TextStyle(
          fontSize: 12.sp,
          fontWeight: FontWeight.w500,
          fontFamily: AppFont.body.family(),
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 12.sp,
          fontWeight: FontWeight.w500,
          fontFamily: AppFont.body.family(),
        ),
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: ink,
        dividerColor: line,
        dividerHeight: 1.h,
        unselectedLabelColor: muted,
        splashFactory: NoSplash.splashFactory,
        indicatorSize: TabBarIndicatorSize.tab,
        overlayColor: const WidgetStatePropertyAll(Colors.transparent),
        indicator: UnderlineTabIndicator(
          borderSide: BorderSide(width: 2.h, color: accent),
        ),
        labelStyle: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w600,
          fontFamily: AppFont.body.family(),
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
          fontFamily: AppFont.body.family(),
        ),
      ),
      scrollbarTheme: ScrollbarThemeData(
        mainAxisMargin: 12.h,
        crossAxisMargin: scrollGap,
        radius: Radius.circular(scrollWidth / 2),
        trackColor: WidgetStatePropertyAll(key),
        thumbColor: WidgetStatePropertyAll(muted),
        thickness: WidgetStatePropertyAll(scrollWidth),
        trackBorderColor: const WidgetStatePropertyAll(Colors.transparent),
      ),
      // ── Input Fields ──
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        isDense: false,
        fillColor: card,
        prefixIconColor: muted,
        suffixIconColor: muted,
        border: _fieldBorder(line),
        enabledBorder: _fieldBorder(line),
        hintStyle: TextStyle(color: muted),
        labelStyle: TextStyle(color: muted),
        errorBorder: _fieldBorder(AppColors.down),
        constraints: BoxConstraints(minHeight: AppDesign.hField),
        focusedBorder: _fieldBorder(accent, AppDesign.borderWidthFocus),
        focusedErrorBorder: _fieldBorder(
          AppColors.down,
          AppDesign.borderWidthFocus,
        ),
        contentPadding: EdgeInsetsDirectional.symmetric(
          vertical: AppDesign.fieldPadV,
          horizontal: AppDesign.sCardPad,
        ),
      ),
    );
  }
}
