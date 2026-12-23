abstract class TransactionsStates {}

class TransactionsInitial extends TransactionsStates {}

// Watching transactions

class TransactionsLoading extends TransactionsStates {}

class TransactionsSuccess extends TransactionsStates {}

class TransactionsFailure extends TransactionsStates {
  final String message;
  TransactionsFailure({required this.message});
}

// Form data (keypad, type, category, date, note)

class ChangeTransactionData extends TransactionsStates {}

// Managing transaction (add, update, delete)

class ManageTransactionLoading extends TransactionsStates {}

class ManageTransactionSuccess extends TransactionsStates {}

class ManageTransactionFailure extends TransactionsStates {
  final String message;
  ManageTransactionFailure({required this.message});
}
