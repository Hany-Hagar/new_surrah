import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppColors {
  AppColors._();

  static const bgL = Color(0xFFFBF6EE);
  static const cardL = Color(0xFFFFFFFF);
  static const inkL = Color(0xFF191410);
  static const mutedL = Color(0xFF7A6E62);
  static const lineL = Color(0xFFE7DCCC);
  static const accentL = Color(0xFFC0562F);
  static const onAccentL = Color(0xFFFFF6EF);
  static const accentSoftL = Color(0xFFF6E3D9);
  static const keyL = Color(0xFFF3EADE);
  static const keyLineL = Color(0xFFEADFCE);
  static const sandL = Color(0xFFEFE3D2);
  static const trackL = Color(0xFFEFE4D5);

  static const bgD = Color(0xFF17120E);
  static const cardD = Color(0xFF221B15);
  static const inkD = Color(0xFFF6EEE4);
  static const mutedD = Color(0xFFA3948A);
  static const lineD = Color(0xFF352A21);
  static const accentD = Color(0xFFE07C4F);
  static const onAccentD = Color(0xFF20130C);
  static const accentSoftD = Color(0x29E07C4F);
  static const keyD = Color(0xFF241C16);
  static const keyLineD = Color(0xFF332820);
  static const sandD = Color(0x21EFE3D2);
  static const trackD = Color(0x1FF6EEE4);

  static const up = Color(0xFF6FC79B);
  static const upSoft = Color(0x266FC79B);
  static const down = Color(0xFFE87A63);
  static const downSoft = Color(0x26E87A63);
  static const olive = Color(0xFFB7C49B);
  static const oliveSoft = Color(0x24B7C49B);

  static const accentShadowL = Color(0x47C0562F);
  static const accentShadowD = Color(0x47E07C4F);
}

class AppDimens {
  AppDimens._();

  // Radii (responsive)
  static double get rButton => 16.r;
  static double get rCard => 22.r;
  static double get rCardLg => 26.r;
  static double get rTile => 9.r;
  static double get rTab => 8.r;
  static double get rBadge => 99.r;
  static double get rBar => 4.r;
  static double get rTrack => 3.r;

  // Spacing (responsive)
  static double get sScreenH => 24.w;
  static double get sCardPad => 16.w;
  static double get sGapS => 8.h;
  static double get sGapM => 14.h;
}

/// الثيم هنا مفيهوش أي TextStyle ولا خط ولا حجم.
/// كل النصوص بتتحكم فيها من CustomText (أو TextStyle مباشر في المكان).
class AppTheme {
  AppTheme._();

  static ThemeData light() => _build(
    brightness: Brightness.light,
    scaffold: AppColors.bgL,
    card: AppColors.cardL,
    ink: AppColors.inkL,
    muted: AppColors.mutedL,
    line: AppColors.lineL,
    accent: AppColors.accentL,
    onAccent: AppColors.onAccentL,
    key: AppColors.keyL,
    keyLine: AppColors.keyLineL,
    accentShadow: AppColors.accentShadowL,
    statusBarIcons: Brightness.dark,
  );

  static ThemeData dark() => _build(
    brightness: Brightness.dark,
    scaffold: AppColors.bgD,
    card: AppColors.cardD,
    ink: AppColors.inkD,
    muted: AppColors.mutedD,
    line: AppColors.lineD,
    accent: AppColors.accentD,
    onAccent: AppColors.onAccentD,
    key: AppColors.keyD,
    keyLine: AppColors.keyLineD,
    accentShadow: AppColors.accentShadowD,
    statusBarIcons: Brightness.light,
  );

  static ThemeData _build({
    required Brightness brightness,
    required Color scaffold,
    required Color card,
    required Color ink,
    required Color muted,
    required Color line,
    required Color accent,
    required Color onAccent,
    required Color key,
    required Color keyLine,
    required Color accentShadow,
    required Brightness statusBarIcons,
  }) {
    final scheme = ColorScheme(
      brightness: brightness,
      primary: accent,
      onPrimary: onAccent,
      secondary: accent,
      onSecondary: onAccent,
      surface: card,
      onSurface: ink,
      onSurfaceVariant: muted,
      outline: line,
      outlineVariant: keyLine,
      error: AppColors.down,
      onError: onAccent,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: scaffold,

      appBarTheme: AppBarTheme(
        backgroundColor: scaffold,
        elevation: 0,
        scrolledUnderElevation: 0,
        foregroundColor: ink,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: statusBarIcons,
          statusBarBrightness: brightness,
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accent,
          foregroundColor: onAccent,
          minimumSize: Size.fromHeight(52.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimens.rButton),
          ),
          elevation: 0,
          shadowColor: accentShadow,
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: muted),
      ),

      cardTheme: CardThemeData(
        color: card,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimens.rCard),
          side: BorderSide(color: line),
        ),
      ),

      tabBarTheme: TabBarThemeData(
        labelColor: onAccent,
        unselectedLabelColor: muted,
        indicator: BoxDecoration(
          color: accent,
          borderRadius: BorderRadius.circular(AppDimens.rTab),
        ),
        dividerColor: Colors.transparent,
      ),

      chipTheme: ChipThemeData(
        backgroundColor: key,
        side: BorderSide(color: keyLine),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimens.rBadge),
        ),
        padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: 5.h),
      ),

      dividerTheme: DividerThemeData(color: line, thickness: 1),
    );
  }
}