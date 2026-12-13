import 'package:flutter/material.dart';
import '../../translations/generated/translations.g.dart';
import '../../features/settings/models/app_notification_pref.dart';

extension WeekDaysX on WeekDays {
  String displayName(BuildContext context) {
    var days = context.t.setup.notification.days;
    switch (this) {
      case WeekDays.saturday:
        return days.names[0];
      case WeekDays.sunday:
        return days.names[1];
      case WeekDays.monday:
        return days.names[2];
      case WeekDays.tuesday:
        return days.names[3];
      case WeekDays.wednesday:
        return days.names[4];
      case WeekDays.thursday:
        return days.names[5];
      case WeekDays.friday:
        return days.names[6];
    }
  }
}