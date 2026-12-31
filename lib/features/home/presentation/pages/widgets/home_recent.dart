import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../layout/manager/layout_cubit.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/app_widgets/transactions_list.dart';
import '../../../../../translations/generated/translations.g.dart';
import '../../../../../core/extensions/transaction_extensions.dart';
import '../../../../transactions/presentation/manager/transactions_cubit.dart';
import '../../../../transactions/presentation/manager/transactions_states.dart';

class HomeRecent extends StatelessWidget {
  const HomeRecent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const _Header(),
        SizedBox(height: 6.h),
        const Expanded(child: _List()),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomText(
          context.t.home.recent.title,
          size: 13,
          type: AppFont.head,
          weight: FontWeight.w700,
        ),
        InkWell(
          onTap: () => LayoutCubit.get(context).jumpToTransactions(),
          child: Row(
            spacing: 3.w,
            children: [
              CustomText(
                context.t.home.recent.viewAll,
                size: 12,
                color: accent,
                type: AppFont.body,
                weight: FontWeight.w600,
              ),
              Icon(Icons.arrow_forward_ios, size: 9.r, color: accent),
            ],
          ),
        ),
      ],
    );
  }
}

class _List extends StatelessWidget {
  const _List();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TransactionsCubit, TransactionsStates>(
      builder: (context, state) {
        return TransactionsList(
          isLoading: state is TransactionsLoading,
          items: TransactionsCubit.get(context).transactions.recent,
        );
      },
    );
  }
}
