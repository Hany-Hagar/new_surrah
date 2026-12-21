import 'package:flutter/material.dart';

import '../widgets/transaction_body.dart';
import '../../../../../const/app_design.dart';
import '../../../../../core/app_widgets/custom_top.dart';

class TransactionView extends StatelessWidget {
  const TransactionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomTop('Transactions', showBack: false),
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
