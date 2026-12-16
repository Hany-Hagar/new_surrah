import 'package:flutter/material.dart';
import '../../../core/enum/week_days.dart';

class AppNotificationPref {
  final bool isEnabled;
  final TimeOfDay? clock; 
  final List<WeekDays> days;

  const AppNotificationPref({
    required this.days,
    required this.clock,
    required this.isEnabled,
  });

  factory AppNotificationPref.standard() {
    return AppNotificationPref(
      isEnabled: true,
      days: List.of(WeekDays.values),
      clock: const TimeOfDay(hour: 9, minute: 0),
    );
  }

  AppNotificationPref copyWith({
    TimeOfDay? clock,
    bool? isEnabled,
    List<WeekDays>? days,
  }) {
    return AppNotificationPref(
      clock: clock ?? this.clock,
      days: days ?? this.days,
      isEnabled: isEnabled ?? this.isEnabled,
    );
  }

  factory AppNotificationPref.fromJson(Map<String, dynamic>? json) {
    if (json == null) return AppNotificationPref.standard();

    final hour = json['hour'] as int?;
    final minute = json['minute'] as int?;
    final days = (json['days'] as List?)
        ?.map((e) => WeekDays.values.asNameMap()[e])
        .whereType<WeekDays>()
        .toList();

    return AppNotificationPref(
      isEnabled: json['isEnabled'] ?? true,
      days: days ?? List.of(WeekDays.values),
      clock: (hour == null || minute == null)
          ? null
          : TimeOfDay(hour: hour.clamp(0, 23), minute: minute.clamp(0, 59)),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'isEnabled': isEnabled,
      'hour': clock?.hour,
      'minute': clock?.minute,
      'days': days.map((d) => d.name).toList(),
    };
  }
}
