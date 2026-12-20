import 'package:drift/drift.dart';

import '../../../../core/enum/type.dart';
import '../../../../core/services/drift_service.dart';
import '../../../categories/data/models/category_model.dart'; // عدّل المسار حسب مشروعك

class TransactionModel {
  final int id;
  final Type type;
  final String? note;
  final DateTime date;
  final double amount;
  final CategoryModel category;

  const TransactionModel({
    this.note,
    this.id = 0,
    required this.date,
    required this.type,
    required this.amount,
    required this.category,
  });

  factory TransactionModel.dummy() => TransactionModel(
    id: 0,
    amount: 0,
    type: Type.expense,
    category: CategoryModel.dummy(),
    date: DateTime.now(),
    note: 'Loading...',
  );

  factory TransactionModel.fromRow(Transaction row, Category categoryRow) =>
      TransactionModel(
        id: row.id,
        amount: row.amount,
        type: row.type,
        category: CategoryModel.fromRow(categoryRow),
        date: row.date,
        note: row.note,
      );

  TransactionsCompanion toInsert() => TransactionsCompanion.insert(
    amount: amount,
    type: type,
    categoryId: category.id,
    date: Value(date),
    note: Value(note),
  );

  TransactionsCompanion toUpdate() => TransactionsCompanion(
    amount: Value(amount),
    type: Value(type),
    categoryId: Value(category.id),
    date: Value(date),
    note: Value(note),
  );
}