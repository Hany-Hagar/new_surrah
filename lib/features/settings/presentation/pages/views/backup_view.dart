import '../widgets/backup_body.dart';
import 'package:flutter/material.dart';
import '../../../../../core/app_widgets/custom_top.dart';
import '../../../../../translations/generated/translations.g.dart';

class BackupView extends StatelessWidget {
  const BackupView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CustomTop(title: context.t.settings.data.backup.title),
            const Expanded(child: BackupBody()),
          ],
        ),
      ),
    );
  }
}
