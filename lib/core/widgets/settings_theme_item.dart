import 'custom_settings_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../translations/generated/translations.g.dart';
import '../../features/settings/models/app_user_pref.dart';
import '../../features/settings/presentation/manager/settings_cubit.dart';

class SettingsThemeItem extends StatelessWidget {
  const SettingsThemeItem({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.t.settings;

    return BlocSelector<SettingsCubit, AppUserPref, ThemeMode>(
      selector: (s) => s.theme,
      builder: (context, theme) => CustomSettingsItem(
        selected: theme,
        title: t.theme,
        subtitle: t.theme_sub,
        type: Type.toggle,
        items: {
          ThemeMode.light: t.theme_light,
          ThemeMode.dark: t.theme_dark,
          ThemeMode.system: t.theme_system,
        },
        onChanged: (v) => SettingsCubit.get(context).changeTheme(v),
      ),
    );
  }
}
