import '../enum/type.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import '../../features/transactions/data/models/trnsactions_model.dart';

final _amountFormat = NumberFormat('#,##0.00', 'en_US');

extension TransactionModelX on TransactionModel {
  // +18,200.00 أو -420.50
  String get displayAmount {
    final sign = type == Type.income ? '+' : '-';
    return '\u200E$sign${_amountFormat.format(amount.abs())}';
  }

  Color color(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return type == Type.income ? scheme.tertiary : scheme.primary;
  }
}
