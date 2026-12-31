import '../enum/type.dart';
import 'money_extensions.dart';
import 'package:flutter/material.dart';
import '../../features/transactions/data/models/trnsactions_model.dart';

extension TransactionModelX on TransactionModel {
  double get _value =>
      type == Type.income ? amount.abs().toDouble() : -amount.abs().toDouble();

  String get displayAmount => _value.toSigned(trim: false);

  Color color(BuildContext context) => _value.trendColor(context);
}

extension TransactionListX on List<TransactionModel> {
  List<TransactionModel> get recent => take(5).toList();
}
