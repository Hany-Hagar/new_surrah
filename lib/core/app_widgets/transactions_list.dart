import 'package:flutter/material.dart';
import '../extensions/time_extension.dart';
import '../extensions/transaction_extensions.dart';
import '../../../../../core/widgets/custom_list.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../../core/widgets/custom_divider.dart';
import '../../../../../core/app_widgets/custom_item.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/extensions/category_extensions.dart';
import '../../features/transactions/data/models/trnsactions_model.dart';

class TransactionsList extends StatelessWidget {
  final List<TransactionModel> items;
  final bool isLoading;

  const TransactionsList({
    super.key,
    required this.items,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return CustomList<TransactionModel>(
      items: items,
      isLoading: isLoading,
      loadingItem: TransactionModel.dummy(),
      itemBuilder: (item) => _Item(item: item),
      separator: const CustomDivider(type: DividerType.dotted),
    );
  }
}

class _Item extends StatelessWidget {
  final TransactionModel item;
  const _Item({required this.item});

  @override
  Widget build(BuildContext context) {
    return CustomItem(
      height: 58.h,
      titleSize: 16,
      showCard: false,
      showIconCard: true,
      icon: item.category.icon,
      trailing: _Amount(item: item),
      subtitle: _SubTitle(date: item.date),
      iconColor: item.category.color(context),
      title: item.category.displayName(context),
    );
  }
}

class _SubTitle extends StatelessWidget {
  final DateTime date;
  const _SubTitle({required this.date});

  @override
  Widget build(BuildContext context) {
    return CustomText(
      size: 11,
      type: AppFont.body,
      date.dayWithTime(context),
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    );
  }
}

class _Amount extends StatelessWidget {
  final TransactionModel item;
  const _Amount({required this.item});

  @override
  Widget build(BuildContext context) {
    return CustomText(
      item.displayAmount,
      size: 16,
      type: AppFont.figures,
      weight: FontWeight.w600,
      color: item.color(context),
    );
  }
}
