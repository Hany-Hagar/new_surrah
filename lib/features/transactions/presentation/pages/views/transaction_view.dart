import 'package:flutter/material.dart';
import 'manager_transaction_view.dart';
import '../widgets/transaction_body.dart';
import '../../../../../const/app_design.dart';
import '../../../../../core/app_widgets/custom_top.dart';
import '../../../../../core/widgets/custom_add_button.dart';
import '../../../../../core/services/navigation_service.dart';
import '../../../../../translations/generated/translations.g.dart';

class TransactionView extends StatelessWidget {
  const TransactionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: CustomAddButton(
        onPressed: () => NavTo.push(context, ManagerTransactionView()),
      ),
      body: Column(
        children: [
          CustomTop(showBack: false, title: context.t.transactions.title),
          Expanded(
            child: Padding(
              padding: AppDesign.screenPadding,
              child: TransactionBody(),
            ),
          ),
        ],
      ),
    );
  }
}
