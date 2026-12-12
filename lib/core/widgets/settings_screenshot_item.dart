import 'custom_settings_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:no_screenshot/overlay_mode.dart';
import '../../translations/generated/translations.g.dart';
import '../../features/settings/models/app_user_pref.dart';
import '../../features/settings/presentation/manager/settings_cubit.dart';

class SettingsScreenshotItem extends StatelessWidget {
  const SettingsScreenshotItem({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.t.settings;

    return BlocSelector<SettingsCubit, AppUserPref, bool>(
      selector: (s) => s.screenShotProtection == OverlayMode.secure,
      builder: (context, isOn) => CustomSettingsItem(
        value: isOn,
        title: t.block_screenshot,
        type: Type.switcher,
        onChanged: (_) =>
            SettingsCubit.get(context).toggleScreenShotProtectionMode(),
      ),
    );
  }
}
