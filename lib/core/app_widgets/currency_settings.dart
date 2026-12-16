import 'custom_item.dart';
import 'package:flutter/material.dart';
import '../services/currency_services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:currency_picker/currency_picker.dart';
import '../../translations/generated/translations.g.dart';
import '../../features/settings/models/app_user_pref.dart';
import '../../features/settings/presentation/manager/settings_cubit.dart';

class CurrencySettings extends StatelessWidget {
  final bool showCard;
  final bool showHeader;
  final double? spacing;
  const CurrencySettings({
    super.key,
    this.spacing,
    this.showCard = true,
    this.showHeader = false,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t.settings.currency;
    return BlocSelector<SettingsCubit, AppUserPref, Currency>(
      selector: (s) => s.currency,
      builder: (context, currency) => CustomItem.arrow(
        title: t.title,
        showCard: showCard,
        header: showHeader ? t.header : null,
        subtitle: '${currency.name} · ${currency.code}',
        onTap: () => CurrencyServices.pick(
          context,
          onSelect: (c) => SettingsCubit.get(context).setCurrency(c),
        ),
      ),
    );
  }
}