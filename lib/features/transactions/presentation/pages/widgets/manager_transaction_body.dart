import 'package:flutter/material.dart';
import '../../../../../core/enum/type.dart';
import '../../manager/transactions_cubit.dart';
import '../../../../../core/app_widgets/custom_card.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../translations/generated/translations.g.dart';

class ManagerTransactionBody extends StatelessWidget {
  const ManagerTransactionBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: TransactionsCubit.get(context).formKey,
      child: SingleChildScrollView(
        child: Column(
          spacing: 10.h,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: const [_Type(), _Amount(), _Categories(), _Date(), _Note()],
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
    return const _Card('Amount');
  }
}

class _Categories extends StatelessWidget {
  const _Categories();

  @override
  Widget build(BuildContext context) {
    return const _Card('Category');
  }
}

class _Date extends StatelessWidget {
  const _Date();

  @override
  Widget build(BuildContext context) {
    return const _Card('Date');
  }
}

class _Note extends StatelessWidget {
  const _Note();

  @override
  Widget build(BuildContext context) {
    return const _Card('Note');
  }
}

class _Card extends StatelessWidget {
  final String title;
  const _Card(this.title);

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return CustomCard(title: title, backgroundColor: scheme.surface);
  }
}
