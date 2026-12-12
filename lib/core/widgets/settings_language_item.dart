import 'custom_settings_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../translations/generated/translations.g.dart';
import '../../features/settings/models/app_user_pref.dart';
import '../../features/settings/presentation/manager/settings_cubit.dart';

class SettingsLanguageItem extends StatelessWidget {
  const SettingsLanguageItem({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.t.settings;

    return BlocSelector<SettingsCubit, AppUserPref, String>(
      selector: (s) => s.lang,
      builder: (context, lang) => CustomSettingsItem(
        selected: lang,
        title: t.language,
        subtitle: t.language_sub,
        type: Type.toggle,
        items: const {'ar': 'العربي', 'en': 'EN'},
        onChanged: (v) => SettingsCubit.get(context).changeLanguage(v),
      ),
    );
  }
}
