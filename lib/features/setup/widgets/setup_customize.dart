import 'setup_page.dart';
import 'package:flutter/material.dart';
import '../../../core/app_widgets/privacy_settings.dart';
import '../../../core/app_widgets/currency_settings.dart';
import '../../../core/app_widgets/appearance_settings.dart';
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
        AppearanceSettings(),
        CurrencySettings(),
        PrivacySettings(),
      ],
    );
  }
}
