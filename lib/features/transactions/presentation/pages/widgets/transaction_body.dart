import 'package:flutter/material.dart';
import '../../manager/transactions_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../manager/transactions_states.dart';
import '../../../../../core/app_widgets/transactions_list.dart';

class TransactionBody extends StatelessWidget {
  const TransactionBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TransactionsCubit, TransactionsStates>(
      builder: (context, state) {
        return TransactionsList(
          isLoading: state is TransactionsLoading,
          items: TransactionsCubit.get(context).transactions,
        );
      },
    );
  }
}
