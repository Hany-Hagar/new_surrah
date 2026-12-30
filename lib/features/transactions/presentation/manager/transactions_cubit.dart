import 'transactions_states.dart';
import 'package:flutter/material.dart';
import '../../../../core/enum/type.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repo/transactions_repo.dart';
import '../../data/models/trnsactions_model.dart';
import '../../../../core/extensions/amount_formatter.dart';
import '../../../categories/data/models/category_model.dart';
import '../../../../translations/generated/translations.g.dart';
import '../../../categories/presentation/manager/categories_cubit.dart';

class TransactionsCubit extends Cubit<TransactionsStates> {
  final TransactionsRepo repo;
  final CategoriesCubit categoriesCubit;
  TransactionsCubit({required this.repo, required this.categoriesCubit})
    : super(TransactionsInitial());
  static TransactionsCubit get(BuildContext context) =>
      BlocProvider.of(context);

  List<TransactionModel> transactions = [];

  // Watching categories
  void watchTransactions() async {
    emit(TransactionsLoading());
    repo.watch().listen(
      (data) {
        transactions = data;
        emit(TransactionsSuccess());
      },
      onError: (error) {
        emit(TransactionsFailure(message: error.toString()));
      },
    );
  }

  // Managing category (add, update, delete)
  var id = 0;
  var type = Type.expense;
  var date = DateTime.now();
  var amount = TextEditingController();
  var formKey = GlobalKey<FormState>();
  var description = TextEditingController();
  CategoryModel category = CategoryModel.dummy();
  final categoriesScroll = ScrollController();
  final noteFocus = FocusNode();

  // First category of a type
  CategoryModel _firstCategory(Type type) {
    final categories = type == Type.income
        ? categoriesCubit.incomeCategories
        : categoriesCubit.expenseCategories;
    return categories.firstOrNull ?? CategoryModel.dummy();
  }

  // Change Type
  void changeType(Type type) {
    if (this.type == type) return;
    this.type = type;
    category = _firstCategory(type);
    emit(ChangeTransactionData());
  }

  // Change Category
  void changeCategory(CategoryModel category) {
    this.category = category;
    emit(ChangeTransactionData());
  }

  // Change Date
  void changeDate(DateTime date) {
    this.date = date;
    emit(ChangeTransactionData());
  }

  // Init Variables
  void initVariables(TransactionModel? transaction) {
    if (transaction != null) {
      id = transaction.id;
      type = transaction.type;
      date = transaction.date;
      category = transaction.category;
      description.text = transaction.note ?? '';
      amount.text = transaction.amount.toLocalizedString();
    } else {
      id = 0;
      type = Type.expense;
      date = DateTime.now();
      category = _firstCategory(type);
      description.clear();
      amount.clear();
    }
    emit(ChangeTransactionData());
  }

  // Init Transaction
  TransactionModel initTransaction() {
    return TransactionModel(
      id: id,
      type: type,
      date: date,
      category: category,
      note: description.text,
      amount: amount.text.parsedLocalizedNumber ?? 0,
    );
  }

  // Add Test Transaction
  void addTestTransaction() async {
    emit(ManageTransactionLoading());
    var transaction = TransactionModel(
      id: 0,
      amount: 100.0,
      type: Type.income,
      date: DateTime.now(),
      note: 'Test Transaction',
      category: CategoryModel(
        id: 1,
        type: Type.income,
        iconKey: 'test_icon',
        name: 'Test Category',
        colorKey: 'test_color',
      ),
    );
    var result = await repo.add(transaction);
    result.fold(
      (failure) => emit(ManageTransactionFailure(message: failure.message)),
      (success) => emit(ManageTransactionSuccess()),
    );
  }

  // Save (add or update)
  void saveTransaction() => id == 0 ? addTransaction() : updateTransaction();

  // Validation before saving
  bool _isValid() {
    if (!formKey.currentState!.validate()) return false;

    final hasCategory = categoriesCubit.categories.any(
      (c) => c.id == category.id && c.type == type,
    );
    final message = (amount.text.parsedLocalizedNumber ?? 0) <= 0
        ? t.transactions.manage.amountRequired
        : !hasCategory
        ? t.transactions.manage.categoryRequired
        : null;

    if (message == null) return true;
    emit(ManageTransactionFailure(message: message));
    return false;
  }

  // Add Transaction
  void addTransaction() async {
    if (!_isValid()) return;
    emit(ManageTransactionLoading());
    var transaction = initTransaction();
    var result = await repo.add(transaction);
    result.fold(
      (failure) => emit(ManageTransactionFailure(message: failure.message)),
      (success) => emit(ManageTransactionSuccess()),
    );
  }

  // Update Transaction
  void updateTransaction() async {
    if (!_isValid()) return;
    emit(ManageTransactionLoading());
    var transaction = initTransaction();
    var result = await repo.update(transaction);
    result.fold(
      (failure) => emit(ManageTransactionFailure(message: failure.message)),
      (success) => emit(ManageTransactionSuccess()),
    );
  }

  // Delete Transaction
  void deleteTransaction(int id) async {
    emit(ManageTransactionLoading());
    var result = await repo.delete(id);
    result.fold(
      (failure) => emit(ManageTransactionFailure(message: failure.message)),
      (success) => emit(ManageTransactionSuccess()),
    );
  }

  @override
  Future<void> close() {
    amount.dispose();
    description.dispose();
    categoriesScroll.dispose();
    noteFocus.dispose();
    return super.close();
  }
}
