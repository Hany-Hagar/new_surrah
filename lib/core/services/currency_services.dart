// ignore_for_file: experimental_member_use

import '../widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:world_countries/world_countries.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CurrencyServices {
  CurrencyServices._();

  static const _excluded = {'ILS'};
  static const _favorites = ['EGP', 'SAR', 'AED', 'USD', 'EUR'];

  static Future<void> pick(
    BuildContext context, {
    required ValueChanged<FiatCurrency> onSelect,
    FiatCurrency? current,
  }) async {
    final codes = <String>{
      ?current?.code,
      ..._favorites,
      ...FiatCurrency.list.map((c) => c.code),
    }..removeAll(_excluded);

    final currencies = codes
        .map(FiatCurrency.maybeFromCode)
        .whereType<FiatCurrency>()
        .toList();

    final picker = CurrencyPicker.adaptiveFlags(
      currencies: currencies,
      chosen: current == null ? [] : [current],
      onSelect: (value) => Navigator.of(context).pop(value),
      padding: EdgeInsets.only(top: 0, left: 16.w, right: 16.w),
      searchBarPadding: EdgeInsets.all(16.w).copyWith(bottom: 0),
      itemBuilder: (itemProperties, {isDense}) =>
          _Item(currency: itemProperties.item),
    );

    final selected = await picker.showInModalBottomSheet(context);

    if (!context.mounted || selected == null) return;

    onSelect(selected);
  }
}

class _Item extends StatelessWidget {
  final FiatCurrency currency;

  const _Item({required this.currency});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return ListTile(
      minTileHeight: 58.h,
      minVerticalPadding: 0.h,
      horizontalTitleGap: 10.w,
      contentPadding: EdgeInsets.zero,
      leading: CustomText(_flag, size: 28),
      trailing: CustomText(
        size: 14,
        type: AppFont.body,
        currency.symbol ?? currency.code,
      ),
      title: CustomText(
        currency.code,
        type: AppFont.body,
        weight: FontWeight.w600,
        color: colors.onSurface,
      ),
      subtitle: CustomText(
        size: 10,
        currency.maybeCommonNameFor(context.maybeLocale) ?? currency.name,
        type: AppFont.body,
        weight: FontWeight.w500,
        color: colors.onSurfaceVariant,
      ),
    );
  }

  String get _flag {
    if (currency.code.startsWith('X')) return '🏳️';
    return String.fromCharCodes(
      currency.code.substring(0, 2).codeUnits.map((u) => u + 127397),
    );
  }
}
