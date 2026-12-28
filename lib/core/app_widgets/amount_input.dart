import '../widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../features/settings/models/app_user_pref.dart';
import '../../features/settings/presentation/manager/settings_cubit.dart';

class AmountInput extends StatelessWidget {
  const AmountInput({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(children: [_Currency(), _Name()]);
  }
}

class _Input extends StatelessWidget {
  const _Input();

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

class _Currency extends StatelessWidget {
  const _Currency();

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return BlocSelector<SettingsCubit, AppUserPref, String>(
      selector: (s) => s.currency.symbol,
      builder: (_, code) => CustomText(
        code,
        size: 18,
        type: AppFont.body,
        weight: FontWeight.w600,
        color: theme.colorScheme.primary,
      ),
    );
  }
}

class _Name extends StatelessWidget {
  const _Name();

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return BlocSelector<SettingsCubit, AppUserPref, String>(
      selector: (s) => s.currency.name,
      builder: (_, code) => CustomText(
        code,
        size: 18,
        type: AppFont.body,
        weight: FontWeight.w600,
        color: theme.colorScheme.primary,
      ),
    );
  }
}
