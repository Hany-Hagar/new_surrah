
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../features/settings/models/app_user_pref.dart';
import '../../features/settings/presentation/manager/settings_cubit.dart';
import '../../translations/generated/translations.g.dart';
import '../app_widgets/custom_item.dart';
import '../enum/week_days.dart';
import '../extensions/time_extension.dart';
import '../extensions/week_day_extensions.dart';
import '../widgets/custom_chip.dart';
import '../widgets/custom_text.dart';

class PickerService {
  static const _defaultTime = TimeOfDay(hour: 9, minute: 0);

  static Future<TimeOfDay?> time(
    BuildContext context, {
    String? title,
    TimeOfDay? initial,
  }) {
    final t = context.t.core.timePicker;

    return showTimePicker(
      context: context,
      cancelText: t.cancel,
      confirmText: t.confirm,
      helpText: title ?? t.title,
      hourLabelText: t.hour,
      minuteLabelText: t.minute,
      initialTime: initial ?? _defaultTime,
      initialEntryMode: TimePickerEntryMode.dial,
    );
  }

  static Future<TimeOfDay?> repeat(
    BuildContext context, {
    required SettingsCubit cubit,
    String? title,
    TimeOfDay? initial,
  }) {
    return showDialog<TimeOfDay>(
      context: context,
      builder: (context) => _RepeatDialog(
        cubit: cubit,
        title: title,
        initial: initial ?? _defaultTime,
      ),
    );
  }
}

class _RepeatDialog extends StatelessWidget {
  final SettingsCubit cubit;
  final String? title;
  final TimeOfDay initial;

  const _RepeatDialog({
    required this.cubit,
    this.title,
    required this.initial,
  });

  Future<void> _pickTime(BuildContext context) async {
    final selected = await PickerService.time(
      context,
      initial: initial,
    );

    if (selected == null || !context.mounted) return;

    Navigator.pop(context, selected);
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t.core.timePicker;
    final scheme = Theme.of(context).colorScheme;

    return AlertDialog(
      title: CustomText(
        title ?? t.title,
        size: 18,
        type: AppFont.body,
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomItem(
            showCard: false,
            title: t.reminder,
            iconColor: scheme.primary,
            icon: Icons.access_time_rounded,
            subtitle: _Subtitle(t.reminderSubtitle),
            child: _TimeSelector(
              time: initial,
              onTap: () => _pickTime(context),
            ),
          ),
          Divider(
            height: 2,
            color: scheme.outlineVariant.withValues(alpha: 0.5),
          ),
          CustomItem(
            showCard: false,
            title: t.repeatDays,
            iconColor: scheme.primary,
            icon: Icons.calendar_month_rounded,
            subtitle: _Subtitle(t.repeatDaysSubtitle),
            child: _Days(cubit: cubit),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: CustomText(
            t.confirm,
            type: AppFont.body,
          ),
        ),
      ],
    );
  }
}

class _Subtitle extends StatelessWidget {
  final String text;

  const _Subtitle(this.text);

  @override
  Widget build(BuildContext context) {
    return CustomText(
      text,
      size: 11,
      type: AppFont.body,
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    );
  }
}

class _TimeSelector extends StatelessWidget {
  final TimeOfDay time;
  final VoidCallback onTap;

  const _TimeSelector({
    required this.time,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Material(
      color: scheme.primary.withValues(alpha: 0.06),
      borderRadius: BorderRadius.circular(16.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16.r),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 12.h,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomText(
                time.clock(context),
                size: 42,
                type: AppFont.figures,
                weight: FontWeight.w600,
              ),
              SizedBox(width: 8.w),
              CustomText(
                time.meridiem(context),
                size: 16,
                type: AppFont.body,
              ),
              SizedBox(width: 10.w),
              Icon(
                Icons.edit_rounded,
                size: 18.r,
                color: scheme.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Days extends StatelessWidget {
  final SettingsCubit cubit;

  const _Days({
    required this.cubit,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsCubit, AppUserPref>(
      bloc: cubit,
      builder: (context, state) {
        return Wrap(
          spacing: 8.w,
          runSpacing: 8.h,
          alignment: WrapAlignment.start,
          children: WeekDays.values.map((day) {
            return CustomChip(
              day.displayName(context),
              selected: cubit.isDaySelected(day),
              onTap: () => cubit.toggleNotificationDay(day),
            );
          }).toList(),
        );
      },
    );
  }
}
