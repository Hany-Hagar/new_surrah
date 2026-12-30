import '../widgets/about_body.dart';
import 'package:flutter/material.dart';
import '../../../../../core/app_widgets/custom_top.dart';
import '../../../../../translations/generated/translations.g.dart';

class AboutView extends StatelessWidget {
  const AboutView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomTop(title: context.t.settings.about.header),
          const Expanded(child: AboutBody()),
        ],
      ),
    );
  }
}
