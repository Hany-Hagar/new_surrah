import '../views/about_view.dart';
import '../views/backup_view.dart';
import 'package:flutter/material.dart';
import '../../../../../const/app_design.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/app_widgets/custom_card.dart';
import '../../../../../core/app_widgets/custom_item.dart';
import '../../../../../core/services/version_service.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/services/navigation_service.dart';
import '../../../../../core/app_widgets/privacy_settings.dart';
import '../../../../../core/services/bottom_sheet_service.dart';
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
          showCard: false,
          header: t.header,
          title: t.backup.title,
          subtitle: t.backup.subtitle,
          onTap: () => NavTo.push(context, const BackupView()),
        ),
        CustomItem.arrow(
          showCard: false,
          title: t.clear.title,
          subtitle: t.clear.subtitle,
          onTap: () =>
              BottomSheetService.show(context, content: const _ClearData()),
        ),
      ],
    );
  }
}

class _ClearData extends StatelessWidget {
  const _ClearData();

  @override
  Widget build(BuildContext context) {
    final t = context.t.settings.data.clear;
    final s = Theme.of(context).colorScheme;
    return Column(
      spacing: 8.h,
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomText(
          t.confirm_title,
          size: 17,
          type: AppFont.body,
          weight: FontWeight.w600,
          textAlign: TextAlign.center,
        ),
        CustomText(
          t.confirm_description,
          size: 12,
          type: AppFont.body,
          color: s.onSurfaceVariant,
          textAlign: TextAlign.center,
          height: 1.5,
        ),
        SizedBox(height: 2.h),
        CustomButton(t.confirm, onPressed: () {}),
        CustomButton(
          t.cancel,
          outlined: true,
          onPressed: () => Navigator.pop(context),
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

    return CustomItem(
      title: t.name,
      showCard: false,
      header: t.header,
      onTap: () => NavTo.push(context, const AboutView()),
      subtitle: CustomText(
        t.version(version: VersionService.version),
        size: 11,
        type: AppFont.body,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
    );
  }
}

class _OfflineNote extends StatelessWidget {
  const _OfflineNote();

  @override
  Widget build(BuildContext context) {
    return CustomCard(value: context.t.settings.about.offline_note);
  }
}
