import 'custom_item.dart';
import '../../const/app_design.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../translations/generated/translations.g.dart';
import '../../features/settings/models/app_user_pref.dart';
import '../../features/settings/presentation/manager/settings_cubit.dart';

class AppearanceSettings extends StatelessWidget {
  final bool showCard;
  final bool showHeader;
  final double? spacing;

  const AppearanceSettings({
    super.key,
    this.spacing,
    this.showCard = true,
    this.showHeader = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing:
          spacing ?? (showHeader ? AppDesign.sSectionTop : AppDesign.sGapM),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Theme(showCard: showCard, showHeader: showHeader),
        _Language(showCard: showCard, showHeader: showHeader),
      ],
    );
  }
}

class _Theme extends StatelessWidget {
  final bool showCard;
  final bool showHeader;
  const _Theme({required this.showCard, required this.showHeader});

  @override
  Widget build(BuildContext context) {
    final t = context.t.settings.theme;

    return BlocSelector<SettingsCubit, AppUserPref, ThemeMode>(
      selector: (s) => s.theme,
      builder: (context, theme) => CustomItem.toggle(
        selected: theme,
        title: t.title,
        showCard: showCard,
        subtitle: t.subtitle,
        header: showHeader ? t.header : null,
        items: {
          ThemeMode.light: t.light,
          ThemeMode.dark: t.dark,
          ThemeMode.system: t.system,
        },
        onChanged: (v) => SettingsCubit.get(context).changeTheme(v),
      ),
    );
  }
}

class _Language extends StatelessWidget {
  final bool showCard;
  final bool showHeader;
  const _Language({required this.showCard, required this.showHeader});

  @override
  Widget build(BuildContext context) {
    final t = context.t.settings.language;

    return BlocSelector<SettingsCubit, AppUserPref, String>(
      selector: (s) => s.lang,
      builder: (context, lang) => CustomItem.toggle(
        selected: lang,
        title: t.title,
        showCard: showCard,
        subtitle: t.subtitle,
        header: showHeader ? t.header : null,
        items: const {'ar': 'العربي', 'en': 'EN'},
        onChanged: (v) => SettingsCubit.get(context).changeLanguage(v),
      ),
    );
  }
}