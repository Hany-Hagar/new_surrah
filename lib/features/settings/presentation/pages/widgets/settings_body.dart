import 'package:flutter/material.dart';
import '../../../../../const/app_design.dart';
import '../../../../../core/utils/theme.dart';
import '../../../../../core/widgets/custom_text.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../../../../../core/app_widgets/custom_item.dart';
import '../../../../../core/app_widgets/privacy_settings.dart';
import '../../../../../core/app_widgets/currency_settings.dart';
import '../../../../../core/app_widgets/appearance_settings.dart';
import '../../../../../translations/generated/translations.g.dart';
import '../../../../../core/app_widgets/notifications_settings.dart';

class SettingsBody extends StatelessWidget {
  const SettingsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: AppDesign.sScreenH,
        vertical: AppDesign.sGapM,
      ),
      child: Column(
        spacing: AppDesign.sGapM,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: const [
          AppearanceSettings(showCard: false, showHeader: true),
          CurrencySettings(showCard: false, showHeader: true),
          PrivacySettings(showCard: false, showHeader: true),
          NotificationsSettings(showCard: false, showHeader: true),
          _Data(),
          _AppInfo(),
          _OfflineNote(),
          SizedBox(height: 1),
        ],
      ),
    );
  }
}

class _Data extends StatelessWidget {
  const _Data();

  @override
  Widget build(BuildContext context) {
    final t = context.t.settings.data;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CustomItem.arrow(
          onTap: () {},
          showCard: false,
          header: t.header,
          title: t.backup.title,
          subtitle: t.backup.subtitle,
        ),
        CustomItem.arrow(
          onTap: () {},
          showCard: false,
          title: t.clear.title,
          subtitle: t.clear.subtitle,
        ),
      ],
    );
  }
}

class _AppInfo extends StatelessWidget {
  const _AppInfo();

  @override
  Widget build(BuildContext context) {
    final t = context.t.settings.about;
    return FutureBuilder<PackageInfo>(
      future: PackageInfo.fromPlatform(),
      builder: (context, snap) => CustomItem(
        title: t.name,
        showCard: false,
        header: t.header,
        subtitle: CustomText(
          t.version(version: snap.data?.version ?? ''),
          size: 11,
          type: AppFont.body,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

class _OfflineNote extends StatelessWidget {
  const _OfflineNote();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsetsDirectional.symmetric(
        vertical: AppDesign.sGapM,
        horizontal: AppDesign.sCardPad,
      ),
      decoration: BoxDecoration(
        color: AppColors.accentSoft(context),
        borderRadius: BorderRadius.circular(AppDesign.rButton),
      ),
      child: CustomText(
        context.t.settings.about.offline_note,
        size: 12,
        type: AppFont.body,
        weight: FontWeight.w500,
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }
}