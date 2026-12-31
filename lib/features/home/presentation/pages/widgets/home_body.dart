import 'home_recent.dart';
import 'home_balance.dart';
import 'package:flutter/material.dart';
import '../../manager/home_cubit.dart';
import '../../manager/home_states.dart';
import '../../../../../core/utils/theme.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/custom_divider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/app_widgets/amount_summary.dart';
import '../../../../../core/extensions/money_extensions.dart';
import '../../../../../translations/generated/translations.g.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const HomeBalance(),
        SizedBox(height: 8.h),
        const _Totals(),
        SizedBox(height: 14.h),
        const _Actions(),
        SizedBox(height: 18.h),
        const Expanded(child: HomeRecent()),
        const _OfflineNote(),
      ],
    );
  }
}

class _Totals extends StatelessWidget {
  const _Totals();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeStates>(
      builder: (context, state) {
        final data = HomeCubit.get(context).data;
        return Row(
          children: [
            Expanded(
              child: AmountSummary(
                amount: data.income.amount,
                color: AppColors.upOf(context),
                label: context.t.home.totals.income,
              ),
            ),
            CustomDivider(
              space: 25.w,
              length: 45.h,
              type: DividerType.vertical,
            ),
            Expanded(
              child: AmountSummary(
                amount: data.expense.amount,
                color: AppColors.downOf(context),
                label: context.t.home.totals.expense,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _Actions extends StatelessWidget {
  const _Actions();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return SizedBox(
      height: 44.h,
      child: Row(
        spacing: 11.w,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 18.r,
                    offset: Offset(0, 8.h),
                    color: Colors.black.withValues(alpha: .12),
                  ),
                ],
              ),
              child: CustomButton(
                context.t.home.actions.addExpense,
                icon: Icons.add,
                iconAtEnd: true,
                onPressed: () {},
              ),
            ),
          ),
          Expanded(
            child: CustomButton(
              context.t.home.actions.addIncome,
              outlined: true,
              icon: Icons.add,
              iconAtEnd: true,
              onPressed: () {},
              background: scheme.surface,
              foreground: scheme.onSurface,
              borderColor: isDark
                  ? scheme.onSurface.withValues(alpha: .45)
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}

class _OfflineNote extends StatelessWidget {
  const _OfflineNote();

  @override
  Widget build(BuildContext context) {
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;

    return Column(
      children: [
        CustomDivider(space: 24.h),
        Row(
          spacing: 5.w,
          textDirection: TextDirection.ltr,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.lock_outline, size: 13.r, color: muted),
            Flexible(
              child: CustomText(
                context.t.home.offlineNote,
                size: 10,
                color: muted,
                type: AppFont.body,
              ),
            ),
          ],
        ),
        SizedBox(height: 12.h),
      ],
    );
  }
}
