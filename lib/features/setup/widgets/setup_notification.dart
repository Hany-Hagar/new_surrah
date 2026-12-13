import '../../../core/services/time_picker_service.dart';
import 'setup_page.dart';

import 'package:flutter/material.dart';

import '../../../core/utils/theme.dart';
import '../../../core/widgets/custom_item.dart';
import '../../../core/widgets/custom_chip.dart';
import '../../../core/widgets/custom_text.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../settings/models/app_user_pref.dart';
import '../../../core/widgets/custom_settings_item.dart';
import '../../settings/models/app_notification_pref.dart';
import '../../../core/extensions/week_day_extensions.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../translations/generated/translations.g.dart';
import '../../settings/presentation/manager/settings_cubit.dart';

class SetupNotification extends StatelessWidget {
  const SetupNotification({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.t.setup.notification;
    return SetupPage(
      title: t.title,
      description: t.description,
      children: const [_Enable(), _Time(), _Days()],
    );
  }
}

class _Enable extends StatelessWidget {
  const _Enable();

  @override
  Widget build(BuildContext context) {
    final t = context.t.setup.notification.enable;
    return BlocSelector<SettingsCubit, AppUserPref, bool>(
      selector: (s) => s.notification.isEnabled,
      builder: (context, enabled) {
        var cubit = SettingsCubit.get(context);
        return CustomSettingsItem(
          value: enabled,
          title: t.title,
          type: Type.switcher,
          subtitle: t.subtitle,
          icon: Icons.notifications_rounded,
          iconColor: AppColors.amber(context),
          onChanged: (_) => cubit.toggleNotificationsEnabled(),
        );
      },
    );
  }
}

class _Time extends StatelessWidget {
  const _Time();

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    final t = context.t.setup.notification.time;
    return BlocSelector<SettingsCubit, AppUserPref, TimeOfDay?>(
      selector: (s) => s.notification.clock,
      builder: (context, clock) {
        var cubit = SettingsCubit.get(context);
        return CustomItem(
          onTap: () {
            TimeService.pick(
              context,
              title: t.title,
            ).then((time) => cubit.setNotificationTime(time));
          },
          title: t.title,
          trailing: CustomText(
            height: 2,
            fontSize: 17,
            font: AppFont.body,
            fontWeight: FontWeight.w600,
            color: theme.colorScheme.primary,
            clock?.format(context) ?? "--:--",
          ),
        );
      },
    );
  }
}

class _Days extends StatelessWidget {
  const _Days();

  @override
  Widget build(BuildContext context) {
    var t = context.t.setup.notification.days;
    return CustomItem(
      spacing: 8.h,
      title: t.title,
      child: BlocSelector<SettingsCubit, AppUserPref, List<WeekDays>>(
        selector: (s) => s.notification.days,
        builder: (context, state) => Wrap(
          spacing: 8.w,
          runSpacing: 8.h,
          children: WeekDays.values
              .map(
                (day) => CustomChip(
                  day.displayName(context),
                  selected: state.contains(day),
                  onTap: () =>
                      SettingsCubit.get(context).toggleNotificationDay(day),
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}
