import 'package:flutter/material.dart';

import '../../models/app_user_pref.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:no_screenshot/overlay_mode.dart';

import '../../models/app_notification_pref.dart';

import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:world_countries/world_countries.dart';
import 'package:native_theme_mode/native_theme_mode.dart';

class SettingsCubit extends HydratedCubit<AppUserPref> {
  SettingsCubit() : super(AppUserPref.standard()) {
    NativeThemeMode.instance.setThemeMode(state.theme);
  }
  static SettingsCubit get(BuildContext context) => BlocProvider.of(context);

  void changeLanguage(String lang) {
    emit(state.copyWith(lang: lang));
  }

  void changeTheme(ThemeMode theme) {
    NativeThemeMode.instance.setThemeMode(theme);
    emit(state.copyWith(theme: theme));
  }

  void setFirstTime(bool isFirstTime) {
    emit(state.copyWith(isFirstTime: isFirstTime));
  }

  void setCurrency(FiatCurrency currency) {
    emit(state.copyWith(currency: currency));
  }

  // Toggle notifications enabled/disabled
  void toggleNotificationsEnabled() {
    final enabled = !state.notification.isEnabled;
    emit(
      state.copyWith(
        notification: state.notification.copyWith(isEnabled: enabled),
      ),
    );
  }

  // Set opening balance
  void setOpeningBalance(double balance) {
    emit(state.copyWith(openingBalance: balance));
  }

  // Set notification time
  void setNotificationTime(TimeOfDay? time) {
    if(time == null) return;
    emit(
      state.copyWith(notification: state.notification.copyWith(clock: time)),
    );
  }

  // Toggle notification day
  void toggleNotificationDay(WeekDays day) {
    final days = List<WeekDays>.of(state.notification.days);
    days.contains(day) ? days.remove(day) : days.add(day);
    emit(state.copyWith(notification: state.notification.copyWith(days: days)));
  }

  // Toggle app lock enabled/disabled
  void toggleAppLock() {
    final enabled = !state.appLockEnabled;
    emit(state.copyWith(appLockEnabled: enabled));
  }

  // Set app lock supported
  void setAppLockSupported(bool supported) {
    emit(state.copyWith(appLockSupported: supported));
  }

  // Toggle screenshot protection mode
  void toggleScreenShotProtectionMode() {
    final newMode = state.screenShotProtection == OverlayMode.secure
        ? OverlayMode.none
        : OverlayMode.secure;
    emit(state.copyWith(screenShotProtection: newMode));
  }

  @override
  AppUserPref? fromJson(Map<String, dynamic> json) {
    return AppUserPref.fromJson(json);
  }

  @override
  Map<String, dynamic>? toJson(AppUserPref state) {
    return state.toJson();
  }
}
