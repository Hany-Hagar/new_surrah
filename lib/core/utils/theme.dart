import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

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

  static const rButton = 16.0;
  static const rCard = 22.0;
  static const rCardLg = 26.0;
  static const rTile = 9.0;
  static const rTab = 8.0;
  static const rBadge = 99.0;
  static const rBar = 4.0;
  static const rTrack = 3.0;

  static const sScreenH = 24.0;
  static const sCardPad = 16.0;
  static const sGapS = 8.0;
  static const sGapM = 14.0;
}

class AppText {
  AppText._();

  static const arBody = 'IBM Plex Sans Arabic';
  static const arHead = 'Noto Naskh Arabic';
  static const enBody = 'Inter';
  static const enHead = 'Fraunces';
  static const figures = 'Fraunces';

  static TextTheme textThemeAr(Color ink, Color muted) => TextTheme(
    headlineMedium: TextStyle(
      fontFamily: arHead,
      fontWeight: FontWeight.w700,
      fontSize: 28,
      height: 1.35,
      letterSpacing: -0.3,
      color: ink,
    ),
    headlineSmall: TextStyle(
      fontFamily: figures,
      fontWeight: FontWeight.w600,
      fontSize: 26,
      letterSpacing: -0.6,
      color: ink,
    ),
    titleLarge: TextStyle(
      fontFamily: arBody,
      fontWeight: FontWeight.w600,
      fontSize: 27,
      height: 1.5,
      color: ink,
    ),
    titleSmall: TextStyle(
      fontFamily: arBody,
      fontWeight: FontWeight.w600,
      fontSize: 15,
      color: ink,
    ),
    bodyMedium: TextStyle(
      fontFamily: arBody,
      fontWeight: FontWeight.w400,
      fontSize: 13,
      height: 1.85,
      color: muted,
    ),
    labelLarge: TextStyle(
      fontFamily: arBody,
      fontWeight: FontWeight.w600,
      fontSize: 15,
      color: ink,
    ),
    labelMedium: TextStyle(
      fontFamily: arBody,
      fontWeight: FontWeight.w500,
      fontSize: 12,
      color: muted,
    ),
    labelSmall: TextStyle(
      fontFamily: arBody,
      fontWeight: FontWeight.w400,
      fontSize: 10.5,
      color: muted,
    ),
  );

  static TextTheme textThemeEn(Color ink, Color muted) => TextTheme(
    headlineMedium: TextStyle(
      fontFamily: enHead,
      fontWeight: FontWeight.w600,
      fontSize: 28,
      height: 1.3,
      letterSpacing: -0.4,
      color: ink,
    ),
    headlineSmall: TextStyle(
      fontFamily: figures,
      fontWeight: FontWeight.w600,
      fontSize: 26,
      letterSpacing: -0.6,
      color: ink,
    ),
    titleLarge: TextStyle(
      fontFamily: enBody,
      fontWeight: FontWeight.w600,
      fontSize: 14,
      height: 1.5,
      letterSpacing: 0.1,
      color: ink,
    ),
    titleSmall: TextStyle(
      fontFamily: enBody,
      fontWeight: FontWeight.w600,
      fontSize: 15,
      color: ink,
    ),
    bodyMedium: TextStyle(
      fontFamily: enBody,
      fontWeight: FontWeight.w400,
      fontSize: 13,
      height: 1.75,
      color: muted,
    ),
    labelLarge: TextStyle(
      fontFamily: enBody,
      fontWeight: FontWeight.w600,
      fontSize: 15,
      color: ink,
    ),
    labelMedium: TextStyle(
      fontFamily: enBody,
      fontWeight: FontWeight.w500,
      fontSize: 12,
      color: muted,
    ),
    labelSmall: TextStyle(
      fontFamily: enBody,
      fontWeight: FontWeight.w400,
      fontSize: 10.5,
      color: muted,
    ),
  );

  static TextStyle smallBold(TextTheme base) =>
      base.labelLarge!.copyWith(fontSize: 11);
  static TextStyle tabs(TextTheme base) =>
      base.labelLarge!.copyWith(fontSize: 10);
  static TextStyle badge(TextTheme base) =>
      base.labelLarge!.copyWith(fontSize: 10.5);
  static TextStyle clock(TextTheme base) =>
      base.labelLarge!.copyWith(fontSize: 11, letterSpacing: 0.2);

  static TextStyle figureSmall(Color ink) => TextStyle(
    fontFamily: figures,
    fontWeight: FontWeight.w600,
    fontSize: 12,
    color: ink,
    fontFeatures: [FontFeature.tabularFigures()],
  );
  static TextStyle figureBig(Color ink) => TextStyle(
    fontFamily: figures,
    fontWeight: FontWeight.w600,
    fontSize: 26,
    letterSpacing: -0.6,
    color: ink,
    fontFeatures: [FontFeature.tabularFigures()],
  );
}

class AppTheme {
  AppTheme._();

  static ThemeData light({required bool arabic}) => _build(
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
    textTheme: arabic
        ? AppText.textThemeAr(AppColors.inkL, AppColors.mutedL)
        : AppText.textThemeEn(AppColors.inkL, AppColors.mutedL),
    statusBarIcons: Brightness.dark,
  );

  static ThemeData dark({required bool arabic}) => _build(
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
    textTheme: arabic
        ? AppText.textThemeAr(AppColors.inkD, AppColors.mutedD)
        : AppText.textThemeEn(AppColors.inkD, AppColors.mutedD),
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
    required TextTheme textTheme,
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
      surfaceVariant: key,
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
      textTheme: textTheme,
      fontFamily: textTheme.bodyMedium!.fontFamily,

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
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimens.rButton),
          ),
          textStyle: textTheme.labelLarge,
          elevation: 0,
          shadowColor: accentShadow,
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: muted,
          textStyle: textTheme.labelMedium,
        ),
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
        labelStyle: AppText.tabs(textTheme),
        unselectedLabelStyle: AppText.tabs(textTheme),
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
        labelStyle: AppText.badge(textTheme).copyWith(color: muted),
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
      ),

      dividerTheme: DividerThemeData(color: line, thickness: 1),
    );
  }
}
