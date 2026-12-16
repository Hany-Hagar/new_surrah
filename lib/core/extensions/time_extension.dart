import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

extension TimeOfDayX on TimeOfDay? {
  DateTime get _date {
    final time = this ?? const TimeOfDay(hour: 9, minute: 0);
    return DateTime(2000, 1, 1, time.hour, time.minute);
  }

  String clock(BuildContext context) => DateFormat(
    'h:mm',
    Localizations.localeOf(context).toString(),
  ).format(_date);

  String meridiem(BuildContext context) =>
      DateFormat('a', Localizations.localeOf(context).toString()).format(_date);
}
