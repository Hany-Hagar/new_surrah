import 'setup_page.dart';
import 'package:flutter/material.dart';
import '../../../core/widgets/settings_lock_item.dart';
import '../../../core/widgets/settings_theme_item.dart';
import '../../../core/widgets/settings_currency_item.dart';
import '../../../core/widgets/settings_language_item.dart';
import '../../../core/widgets/settings_screenshot_item.dart';
import '../../../translations/generated/translations.g.dart';

class SetupCustomize extends StatelessWidget {
  const SetupCustomize({super.key});

  @override
  Widget build(BuildContext context) {
    var t = context.t.setup.customize;
    return SetupPage(
      title: t.title,
      description: t.description,
      children: [
        SettingsLanguageItem(),
        SettingsThemeItem(),
        SettingsCurrencyItem(onTap: () {}),
        SettingsScreenshotItem(),
        SettingsLockItem(),
      ],
    );
  }
}
