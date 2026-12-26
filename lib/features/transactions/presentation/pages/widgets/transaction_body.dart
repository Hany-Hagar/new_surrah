import 'package:flutter/material.dart';
import '../../manager/transactions_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../manager/transactions_states.dart';
import '../../../data/models/trnsactions_model.dart';
import '../../../../../core/widgets/custom_list.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../../core/widgets/custom_divider.dart';
import '../../../../../core/app_widgets/custom_item.dart';
import '../../../../../core/extensions/category_extensions.dart';
import '../../../../../core/extensions/transaction_extensions.dart';

class TransactionBody extends StatelessWidget {
  const TransactionBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TransactionsCubit, TransactionsStates>(
      builder: (context, state) {
        return CustomList<TransactionModel>(
          separator: const CustomDivider(),
          loadingItem: TransactionModel.dummy(),
          isLoading: state is TransactionsLoading,
          items: TransactionsCubit.get(context).transactions,
          itemBuilder: (item) => CustomItem(
            showCard: false,
            icon: item.category.icon,
            iconColor: item.category.color(context),
            title: item.category.displayName(context),
            trailing: CustomText(
              size: 16,
              item.displayAmount,
              type: AppFont.figures,
              weight: FontWeight.w600,
              color: item.color(context),
            ),
          ),
        );
      },
    );
  }
}
