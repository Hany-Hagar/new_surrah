import '../widgets/settings_body.dart';
import 'package:flutter/material.dart';
import '../../../../../const/app_design.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../../translations/generated/translations.g.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          _Header(),
          Expanded(child: SettingsBody()),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppDesign.barPadding(context),
      child: Center(
        child: CustomText(
          context.t.settings.title,
          size: 20,
          type: AppFont.head,
          weight: FontWeight.w700,
        ),
      ),
    );
  }
}