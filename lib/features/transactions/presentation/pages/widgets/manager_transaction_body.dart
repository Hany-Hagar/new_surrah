import 'transaction_details.dart';
import 'transaction_categories.dart';
import 'package:flutter/material.dart';
import '../../../../../core/enum/type.dart';
import '../../manager/transactions_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../manager/transactions_states.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../../core/app_widgets/custom_card.dart';
import '../../../../../core/app_widgets/amount_input.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../translations/generated/translations.g.dart';

class ManagerTransactionBody extends StatelessWidget {
  const ManagerTransactionBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<TransactionsCubit, TransactionsStates>(
      listener: (context, state) {
        if (state is ManageTransactionSuccess) Navigator.of(context).pop();
        if (state is ManageTransactionFailure) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Form(
        key: TransactionsCubit.get(context).formKey,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  spacing: 10.h,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: const [
                    _Type(),
                    _Amount(),
                    TransactionCategories(),
                    TransactionDetails(),
                  ],
                ),
              ),
            ),
            const _SaveButton(),
          ],
        ),
      ),
    );
  }
}

class _Type extends StatelessWidget {
  const _Type();

  @override
  Widget build(BuildContext context) {
    final cubit = TransactionsCubit.get(context);
    final t = context.t.transactions.manage;
    return DefaultTabController(
      length: Type.values.length,
      initialIndex: cubit.type.index,
      child: TabBar(
        onTap: (index) => cubit.changeType(Type.values[index]),
        tabs: [
          Tab(height: 42.h, text: t.expense),
          Tab(height: 42.h, text: t.income),
        ],
      ),
    );
  }
}

class _Amount extends StatelessWidget {
  const _Amount();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final cubit = TransactionsCubit.get(context);

    return CustomCard(
      radius: 24.r,
      padding: EdgeInsets.all(12.w),
      borderColor: scheme.outlineVariant,
      title: context.t.transactions.manage.amount,
      child: AmountInput(
        fontSize: 40,
        centered: false,
        controller: cubit.amount,
      ),
    );
  }
}

class _SaveButton extends StatelessWidget {
  const _SaveButton();

  @override
  Widget build(BuildContext context) {
    final cubit = TransactionsCubit.get(context);
    final scheme = Theme.of(context).colorScheme;

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.only(top: 10.h, bottom: 12.h),
        child: BlocBuilder<TransactionsCubit, TransactionsStates>(
          builder: (context, state) {
            final isLoading = state is ManageTransactionLoading;
            return FilledButton(
              onPressed: isLoading ? null : cubit.saveTransaction,
              style: FilledButton.styleFrom(
                minimumSize: Size.fromHeight(52.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                ),
              ),
              child: isLoading
                  ? SizedBox.square(
                      dimension: 20.r,
                      child: const CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Row(
                      spacing: 6.w,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.check, size: 18.sp),
                        CustomText(
                          context.t.transactions.manage.save,
                          size: 15,
                          type: AppFont.body,
                          weight: FontWeight.w600,
                          color: scheme.onPrimary,
                        ),
                      ],
                    ),
            );
          },
        ),
      ),
    );
  }
}
