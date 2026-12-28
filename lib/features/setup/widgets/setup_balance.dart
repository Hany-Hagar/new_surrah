import 'setup_page.dart';
import 'package:flutter/material.dart';
import '../../../core/utils/validators.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/widgets/custom_text.dart';
import '../../settings/models/app_user_pref.dart';
import '../../../core/app_widgets/amount_input.dart';
import '../../../core/extensions/number_extensions.dart';
import '../../../core/widgets/custom_text_form_field.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../translations/generated/translations.g.dart';
import '../../settings/presentation/manager/settings_cubit.dart';
import '../../../core/extensions/localized_number_formatter.dart';

class SetupBalance extends StatelessWidget {
  const SetupBalance({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.t.setup.balance;

    return SetupPage(
      title: t.title,
      description: t.description,
      children: const [_Balance(), AmountInput()],
    );
  }
}

class _Balance extends StatelessWidget {
  const _Balance();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final t = context.t.setup.balance;
    final initial = SettingsCubit.get(context).state.openingBalance;

    return Container(
      padding: EdgeInsets.symmetric(vertical: 24.h, horizontal: 12.w),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        spacing: 6.w,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IntrinsicWidth(
            child: ConstrainedBox(
              constraints: BoxConstraints(minWidth: 60.w),
              child: MTextFormField(
                fontSize: 44,
                bordered: false,
                hintText: t.hint,
                textAlign: TextAlign.center,
                validator: Validators.decimal,
                inputFormatters: [LocalizedNumberFormatter()],
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                onChanged: (v) {
                  SettingsCubit.get(context)
                      .setOpeningBalance((v ?? '').parsedLocalizedNumber ?? 0);
                },
              ),
            ),
          ),
          BlocSelector<SettingsCubit, AppUserPref, String>(
            selector: (s) => s.currency.symbol,
            builder: (_, code) => CustomText(
              code,
              size: 18,
              type: AppFont.body,
              weight: FontWeight.w600,
              color: theme.colorScheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}
