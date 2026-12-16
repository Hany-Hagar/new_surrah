import '../enum/week_days.dart';
import 'package:flutter/material.dart';
import '../../translations/generated/translations.g.dart';

extension WeekDaysX on WeekDays {
  String displayName(BuildContext context) {
    final t = context.t.settings.notification.days;
    return switch (this) {
      WeekDays.saturday => t.sat,
      WeekDays.sunday => t.sun,
      WeekDays.monday => t.mon,
      WeekDays.tuesday => t.tue,
      WeekDays.wednesday => t.wed,
      WeekDays.thursday => t.thu,
      WeekDays.friday => t.fri,
    };
  }
}

extension WeekDaysSelectionX on Iterable<WeekDays> {
  /// الأسبوع بيبدأ بالسبت زي التصميم، حتى لو الـ enum بيبدأ بالاثنين
  static const _weekOrder = [
    WeekDays.saturday,
    WeekDays.sunday,
    WeekDays.monday,
    WeekDays.tuesday,
    WeekDays.wednesday,
    WeekDays.thursday,
    WeekDays.friday,
  ];

  String summary(BuildContext context) {
    final t = context.t.settings.notification.days;
    final selected = toSet();

    if (selected.isEmpty) return t.none;
    if (selected.length == WeekDays.values.length) return t.every_day;

    return _weekOrder
        .where(selected.contains)
        .map((d) => d.displayName(context))
        .join(t.separator);
  }
}