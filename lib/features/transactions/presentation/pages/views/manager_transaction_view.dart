import 'package:flutter/material.dart';
import '../../../../../const/app_design.dart';
import '../../manager/transactions_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../widgets/manager_transaction_body.dart';
import '../../../data/models/trnsactions_model.dart';
import '../../../../../core/app_widgets/custom_top.dart';
import '../../../../../core/extensions/time_extension.dart';
import 'package:new_surrah/core/services/service_locator.dart';
import '../../../../../translations/generated/translations.g.dart';

class ManagerTransactionView extends StatelessWidget {
  final TransactionModel? transaction;
  const ManagerTransactionView({super.key, this.transaction});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<TransactionsCubit>()..initVariables(transaction),
      child: Scaffold(
        body: Column(
          children: [
            _Top(transaction: transaction),
            Expanded(
              child: Padding(
                padding: AppDesign.screenPadding,
                child: ManagerTransactionBody(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Top extends StatelessWidget {
  final TransactionModel? transaction;
  const _Top({required this.transaction});

  @override
  Widget build(BuildContext context) {
    final t = context.t.transactions.manage;
    final title = transaction == null ? t.newTransaction : t.editTransaction;
    return CustomTop(
      title: title,
      showBack: true,
      align: CrossAxisAlignment.start,
      subtitle: DateTime.now().dayDateTime(context),
    );
  }
}
