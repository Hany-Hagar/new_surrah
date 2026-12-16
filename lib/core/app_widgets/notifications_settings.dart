
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../features/settings/models/app_notification_pref.dart';
import '../../features/settings/models/app_user_pref.dart';
import '../../features/settings/presentation/manager/settings_cubit.dart';
import '../../translations/generated/translations.g.dart';
import '../app_widgets/custom_item.dart';
import '../services/picker_service.dart';

class NotificationsSettings extends StatelessWidget {
  final bool showCard;
  final bool showHeader;

  const NotificationsSettings({
    super.key,
    this.showCard = true,
    this.showHeader = false,
  });

  @override
  Widget build(BuildContext context) {
    return BlocSelector<SettingsCubit, AppUserPref, AppNotificationPref>(
      selector: (state) => state.notification,
      builder: (context, notification) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _Enable(
              enabled: notification.isEnabled,
              showCard: showCard,
              showHeader: showHeader,
            ),
            _Schedule(
              notification: notification,
              showCard: showCard,
              cubit: SettingsCubit.get(context),
            ),
          ],
        );
      },
    );
  }
}

class _Enable extends StatelessWidget {
  final bool enabled;
  final bool showCard;
  final bool showHeader;

  const _Enable({
    required this.enabled,
    required this.showCard,
    required this.showHeader,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t.settings.notification;

    return CustomItem.switcher(
      value: enabled,
      title: t.enable.title,
      subtitle: t.enable.subtitle,
      showCard: showCard,
      header: showHeader ? t.header : null,
      onChanged: (_) {
        SettingsCubit.get(context).toggleNotificationsEnabled();
      },
    );
  }
}

class _Schedule extends StatelessWidget {
  final bool showCard;
  final AppNotificationPref notification;
  final SettingsCubit cubit;

  const _Schedule({
    required this.showCard,
    required this.notification,
    required this.cubit,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t.settings.notification.schedule;

    return CustomItem.arrow(
      height: 40.h,
      title: t.title,
      subtitle: t.subtitle,
      showCard: showCard,
      value: notification.clock?.format(context) ?? t.not_set,
      onTap: () {
        PickerService.repeat(
          context,
          cubit: cubit,
          title: t.title,
          initial: notification.clock,
        );
      },
    );
  }
}
