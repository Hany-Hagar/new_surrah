import 'package:flutter/material.dart';
import '../services/currency_services.dart';
import '../widgets/custom_settings_item.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:currency_picker/currency_picker.dart';
import '../../translations/generated/translations.g.dart';
import '../../features/settings/models/app_user_pref.dart';
import '../../features/settings/presentation/manager/settings_cubit.dart';

class SettingsCurrencyItem extends StatelessWidget {
  final VoidCallback onTap;

  const SettingsCurrencyItem({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final t = context.t.settings;
    return BlocSelector<SettingsCubit, AppUserPref, Currency>(
      selector: (s) => s.currency,
      builder: (context, currency) => CustomSettingsItem(
        onTap: () => CurrencyServices.pick(
          context,
          onSelect: (currency) =>
              SettingsCubit.get(context).setCurrency(currency),
        ),
        title: t.currency,
        subtitle: currency.code,
        type: Type.arrow,
      ),
    );
  }
}