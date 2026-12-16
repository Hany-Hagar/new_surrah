import '../../const/app_design.dart';
import 'package:flutter/material.dart';
import '../app_widgets/custom_item.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:no_screenshot/overlay_mode.dart';
import '../../translations/generated/translations.g.dart';
import '../../features/settings/models/app_user_pref.dart';
import '../../features/settings/presentation/manager/settings_cubit.dart';

class PrivacySettings extends StatelessWidget {
  final bool showCard;
  final bool showHeader;
  final double? spacing;

  const PrivacySettings({
    super.key,
    this.spacing,
    this.showCard = true,
    this.showHeader = false,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsCubit, AppUserPref>(
      buildWhen: (a, b) =>
          a.appLockSupported != b.appLockSupported ||
          a.appLockEnabled != b.appLockEnabled,
      builder: (context, s) => Column(
        mainAxisSize: MainAxisSize.min,
        spacing: spacing ?? AppDesign.sGapS,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (s.appLockSupported)
            _Lock(
              showCard: showCard,
              showHeader: showHeader,
              enabled: s.appLockEnabled,
            ),
          _Screenshot(showCard: showCard),
        ],
      ),
    );
  }
}

class _Lock extends StatelessWidget {
  final bool enabled;
  final bool showCard;
  final bool showHeader;
  const _Lock({
    required this.showCard,
    required this.enabled,
    required this.showHeader,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t.settings.privacy;
    return CustomItem.switcher(
      value: enabled,
      showCard: showCard,
      title: t.app_lock.title,
      subtitle: t.app_lock.subtitle,
      header: showHeader ? t.header : null,
      onChanged: (_) => SettingsCubit.get(context).toggleAppLock(),
    );
  }
}

class _Screenshot extends StatelessWidget {
  final bool showCard;
  const _Screenshot({required this.showCard});

  @override
  Widget build(BuildContext context) {
    final t = context.t.settings.privacy.screenshot;
    return BlocSelector<SettingsCubit, AppUserPref, bool>(
      selector: (s) => s.screenShotProtection == OverlayMode.secure,
      builder: (context, isOn) => CustomItem.switcher(
        value: isOn,
        title: t.title,
        showCard: showCard,
        subtitle: t.subtitle,
        onChanged: (_) => SettingsCubit.get(context).toggleScreenShotMode(),
      ),
    );
  }
}