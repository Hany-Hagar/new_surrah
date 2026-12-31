import 'package:flutter/material.dart';
import '../../manager/home_cubit.dart';
import '../../manager/home_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../../core/widgets/custom_divider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/app_widgets/custom_currency.dart';
import '../../../../../core/extensions/money_extensions.dart';
import '../../../../../translations/generated/translations.g.dart';

class HomeBalance extends StatelessWidget {
  const HomeBalance({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeStates>(
      builder: (context, state) {
        final data = HomeCubit.get(context).data;
        final diff = data.monthDiff;
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _Title(),
            SizedBox(height: 8.h),
            _Amount(value: data.balance),
            if (diff != null && diff != 0) _MonthChange(value: diff),
            CustomDivider(space: 16.h),
          ],
        );
      },
    );
  }
}

class _Title extends StatelessWidget {
  const _Title();

  @override
  Widget build(BuildContext context) {
    return CustomText(
      context.t.home.balance.currentBalance,
      size: 11,
      type: AppFont.body,
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    );
  }
}

class _Amount extends StatelessWidget {
  final double value;
  const _Amount({required this.value});

  @override
  Widget build(BuildContext context) {
    final isAr = Directionality.of(context) == TextDirection.rtl;

    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: AlignmentDirectional.centerStart,
      child: Row(
        spacing: 4.w,
        mainAxisSize: MainAxisSize.min,
        textBaseline: TextBaseline.alphabetic,
        crossAxisAlignment: CrossAxisAlignment.baseline,
        children: [
          CustomText(
            value.amount,
            size: 48,
            height: 1.1,
            type: AppFont.figures,
            weight: FontWeight.w600,
          ),
          CustomCurrency(size: isAr ? 14 : 11),
        ],
      ),
    );
  }
}

class _MonthChange extends StatelessWidget {
  final double value;
  const _MonthChange({required this.value});

  @override
  Widget build(BuildContext context) {
    final color = value.trendColor(context);
    return Row(
      spacing: 4.w,
      children: [
        Icon(value.trendIcon, size: 10.r, color: color),
        CustomText(
          value.signedAmount,
          size: 11,
          color: color,
          type: AppFont.body,
          weight: FontWeight.w600,
        ),
        CustomText(
          context.t.home.balance.vsLastMonth,
          size: 11,
          type: AppFont.body,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ],
    );
  }
}
