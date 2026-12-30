import 'setup_page.dart';
import 'package:flutter/material.dart';
import '../../../core/app_widgets/custom_card.dart';
import '../../../core/app_widgets/amount_input.dart';
import '../../../core/extensions/amount_formatter.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../translations/generated/translations.g.dart';
import '../../settings/presentation/manager/settings_cubit.dart';

class SetupBalance extends StatelessWidget {
  const SetupBalance({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.t.setup.balance;

    return SetupPage(
      title: t.title,
      description: t.description,
      children: [
        CustomCard(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 24.h, horizontal: 12.w),
            child: AmountInput(
              onChanged: (v) =>
                  SettingsCubit.get(context)
                      .setOpeningBalance((v ?? '').parsedLocalizedNumber ?? 0),
            ),
          ),
        ),
      ],
    );
  }
}
