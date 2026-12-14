import 'package:currency_picker/currency_picker.dart';
import 'package:flutter/material.dart';

class CurrencyServices {
  CurrencyServices._();

  static const _excluded = {'ILS'};
  static const _favorites = ['EGP', 'SAR', 'AED', 'USD', 'EUR'];

  static void pick(
    BuildContext context, {
    required ValueChanged<Currency> onSelect,
  }) {
    final allowed = CurrencyService()
        .getAll()
        .where((c) => !_excluded.contains(c.code))
        .map((c) => c.code)
        .toList();

    showCurrencyPicker(
      context: context,
      showFlag: true,
      showCurrencyName: true,
      showCurrencyCode: true,
      favorite: _favorites,
      currencyFilter: allowed,
      onSelect: onSelect,
    );
  }
}