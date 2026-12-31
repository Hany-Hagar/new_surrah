import '../utils/theme.dart';
import 'amount_formatter.dart';
import 'package:flutter/material.dart';

extension MoneyX on double {
  bool get _isUp => this >= 0;

  String get amount => '\u2066${toLocalizedString()}\u2069';

  String get signedAmount => toSigned();

  // +18,200 أو -420.5
  String toSigned({bool trim = true}) {
    final sign = _isUp ? '+' : '-';
    return '\u2066$sign${abs().toLocalizedString(trim: trim)}\u2069';
  }

  IconData get trendIcon => _isUp ? Icons.north_east : Icons.south_east;

  Color trendColor(BuildContext context) =>
      _isUp ? AppColors.upOf(context) : AppColors.downOf(context);
}
