import 'package:flutter/material.dart';

class AppNavigator {
  AppNavigator._();

  static const _duration = Duration(milliseconds: 500);

  static Route<T> _fade<T>(Widget page) => PageRouteBuilder<T>(
    transitionDuration: _duration,
    pageBuilder: (_, _, _) => page,
    transitionsBuilder: (_, animation, _, child) =>
        FadeTransition(opacity: animation, child: child),
  );

  static Future<T?> push<T>(BuildContext context, Widget page) {
    return Navigator.of(context).push<T>(_fade<T>(page));
  }

  static Future<T?> pushReplacement<T, R>(BuildContext context, Widget page) {
    return Navigator.of(context).pushReplacement<T, R>(_fade<T>(page));
  }

  static Future<T?> pushAndRemoveAll<T>(BuildContext context, Widget page) {
    return Navigator.of(context).pushAndRemoveUntil<T>(
      _fade<T>(page),
      (_) => false,
    );
  }

  static void pop<T>(BuildContext context, [T? result]) {
    Navigator.of(context).pop<T>(result);
  }
}