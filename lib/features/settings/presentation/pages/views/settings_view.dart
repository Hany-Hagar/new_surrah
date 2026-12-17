import '../widgets/settings_body.dart';
import 'package:flutter/material.dart';
import '../../../../../core/app_widgets/custom_top.dart';
import '../../../../../translations/generated/translations.g.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomTop(context.t.settings.title, showBack: false),
          const Expanded(child: SettingsBody()),
        ],
      ),
    );
  }
}