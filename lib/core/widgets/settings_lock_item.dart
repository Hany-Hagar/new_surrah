import 'custom_settings_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../translations/generated/translations.g.dart';
import '../../features/settings/models/app_user_pref.dart';
import '../../features/settings/presentation/manager/settings_cubit.dart';

class SettingsLockItem extends StatelessWidget {
  const SettingsLockItem({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.t.settings;

    return BlocBuilder<SettingsCubit, AppUserPref>(
      buildWhen: (a, b) =>
          a.appLockSupported != b.appLockSupported ||
          a.appLockEnabled != b.appLockEnabled,
      builder: (context, s) {
        if (!s.appLockSupported) return const SizedBox.shrink();

        return CustomSettingsItem(
          title: t.app_lock,
          value: s.appLockEnabled,
          type: Type.switcher,
          onChanged: (_) => SettingsCubit.get(context).toggleAppLock(),
        );
      },
    );
  }
}
