import 'app_notification_pref.dart';
import 'package:flutter/material.dart';
import 'package:no_screenshot/overlay_mode.dart';
import 'package:world_countries/world_countries.dart';

class AppUserPref {
  final String lang;
  final ThemeMode theme;
  final bool isFirstTime;
  final FiatCurrency currency;
  final bool appLockEnabled;
  final bool appLockSupported;
  final double openingBalance;
  final AppNotificationPref notification;
  final OverlayMode screenShotProtection;
  bool get isAppLockActive => appLockSupported && appLockEnabled;

  AppUserPref({
    required this.lang,
    required this.theme,
    required this.currency,
    required this.isFirstTime,
    required this.notification,
    required this.appLockEnabled,
    required this.openingBalance,
    required this.appLockSupported,
    required this.screenShotProtection,
  });

  static FiatCurrency get _defaultCurrency =>
      FiatCurrency.maybeFromCode('EGP')!;

  factory AppUserPref.standard() {
    return AppUserPref(
      lang: 'ar',
      isFirstTime: true,
      openingBalance: 0.0,
      appLockEnabled: false,
      theme: ThemeMode.light,
      appLockSupported: true,
      currency: _defaultCurrency,
      screenShotProtection: OverlayMode.none,
      notification: AppNotificationPref.standard(),
    );
  }

  AppUserPref copyWith({
    String? lang,
    ThemeMode? theme,
    FiatCurrency? currency,
    bool? isFirstTime,
    bool? appLockEnabled,
    bool? appLockSupported,
    double? openingBalance,
    AppNotificationPref? notification,
    OverlayMode? screenShotProtection,
  }) {
    return AppUserPref(
      lang: lang ?? this.lang,
      theme: theme ?? this.theme,
      currency: currency ?? this.currency,
      isFirstTime: isFirstTime ?? this.isFirstTime,
      notification: notification ?? this.notification,
      openingBalance: openingBalance ?? this.openingBalance,
      appLockEnabled: appLockEnabled ?? this.appLockEnabled,
      appLockSupported: appLockSupported ?? this.appLockSupported,
      screenShotProtection: screenShotProtection ?? this.screenShotProtection,
    );
  }

  factory AppUserPref.fromJson(Map<String, dynamic> json) {
    final code = (json['currency'] as String?) ?? 'EGP';

    return AppUserPref(
      lang: json['lang'] ?? 'ar',
      isFirstTime: json['isFirstTime'] ?? true,
      theme: ThemeMode.values[json['theme'] ?? 0],
      notification: AppNotificationPref.fromJson(
        json['notification'] as Map<String, dynamic>?,
      ),
      appLockEnabled: json['appLockEnabled'] ?? false,
      appLockSupported: json['appLockSupported'] ?? true,
      currency: FiatCurrency.maybeFromCode(code) ?? _defaultCurrency,
      openingBalance: (json['openingBalance'] as num?)?.toDouble() ?? 0.0,
      screenShotProtection: OverlayMode.values[json['secureMode'] ?? 0],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lang': lang,
      'theme': theme.index,
      'currency': currency.code,
      'isFirstTime': isFirstTime,
      'openingBalance': openingBalance,
      'appLockEnabled': appLockEnabled,
      'appLockSupported': appLockSupported,
      'notification': notification.toJson(),
      'secureMode': screenShotProtection.index,
    };
  }
}