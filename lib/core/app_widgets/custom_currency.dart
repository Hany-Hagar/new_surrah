import '../widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../features/settings/models/app_user_pref.dart';
import '../../features/settings/presentation/manager/settings_cubit.dart';

class CustomCurrency extends StatelessWidget {
  final double size;
  const CustomCurrency({super.key, this.size = 14});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<SettingsCubit, AppUserPref, String>(
      selector: (s) => s.currency.symbol ?? s.currency.code,
      builder: (context, code) => CustomText(
        code,
        size: size,
        type: AppFont.body,
        weight: FontWeight.w500,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
    );
  }
}
