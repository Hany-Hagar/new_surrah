import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import '../../translations/generated/translations.g.dart';

extension LocaleContext on BuildContext {
  bool get isAr => Localizations.localeOf(this).languageCode == 'ar';
}

extension DateTimeFormatting on DateTime {
  String clock(BuildContext context) => _format(context, 'h:mm a');

  String meridiem(BuildContext context) => _format(context, 'a');

  String dayDateTime(BuildContext context) => _format(
    context,
    context.isAr ? 'EEEE d MMMM · h:mm a' : 'EEE, d MMM · h:mm a',
  );

  String dayMonth(BuildContext context) =>
      _format(context, context.isAr ? 'EEEE d MMMM' : 'EEE, d MMM');

  String dayWithTime(BuildContext context) =>
      '${_relativeDay(context)} · ${clock(context)}';

  String _relativeDay(BuildContext context) {
    final now = DateTime.now();

    if (DateUtils.isSameDay(this, now)) return context.t.core.date.today;

    final yesterday = DateTime(now.year, now.month, now.day - 1);
    if (DateUtils.isSameDay(this, yesterday)) {
      return context.t.core.date.yesterday;
    }

    return _format(context, context.isAr ? 'd MMMM' : 'd MMM');
  }

  String _format(BuildContext context, String pattern) =>
      DateFormat(pattern, context.isAr ? 'ar_EG' : 'en_US').format(this);
}

extension TimeOfDayFormatting on TimeOfDay? {
  DateTime get _date =>
      DateTime(2000, 1, 1, this?.hour ?? 9, this?.minute ?? 0);

  String clock(BuildContext context) => _date.clock(context);

  String meridiem(BuildContext context) => _date.meridiem(context);
}
