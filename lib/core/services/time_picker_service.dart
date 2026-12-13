import 'package:flutter/material.dart';

import '../../translations/generated/translations.g.dart';

class TimeService {
  TimeService._();

  static Future<TimeOfDay?> pick(
    BuildContext context, {
    TimeOfDay? initial,
    String? title,
  }) {
    final t = context.t.core.timePicker;
    return showTimePicker(
      context: context,
      cancelText: t.cancel,
      hourLabelText: t.hour,
      confirmText: t.confirm,
      minuteLabelText: t.minute,
      helpText: title ?? t.title,
      initialEntryMode: TimePickerEntryMode.dial,
      initialTime: initial ?? TimeOfDay(hour: 9, minute: 0),
    );
  }
}
