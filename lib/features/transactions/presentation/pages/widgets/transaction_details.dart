import 'package:flutter/material.dart';
import '../../manager/transactions_cubit.dart';
import '../../manager/transactions_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../../core/services/time_picker_service.dart';
import '../../../../../core/app_widgets/custom_card.dart';
import '../../../../../core/app_widgets/custom_item.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/extensions/time_extension.dart';
import '../../../../../core/widgets/custom_text_form_field.dart';
import '../../../../../translations/generated/translations.g.dart';

class TransactionDetails extends StatelessWidget {
  const TransactionDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return CustomCard(
      radius: 14.r,
      borderColor: scheme.outlineVariant,
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const _Date(),
          Divider(height: 1, thickness: 1, color: scheme.outlineVariant),
          const _Note(),
        ],
      ),
    );
  }
}

class _Date extends StatelessWidget {
  const _Date();

  @override
  Widget build(BuildContext context) {
    final t = context.t.transactions.manage;
    final cubit = TransactionsCubit.get(context);

    return BlocBuilder<TransactionsCubit, TransactionsStates>(
      builder: (context, _) {
        final date = cubit.date;
        final isToday = DateUtils.isSameDay(date, DateTime.now());
        return CustomItem.arrow(
          height: 52.h,
          title: t.date,
          showCard: false,
          onTap: () => _pick(context, cubit),
          icon: Icons.calendar_today_outlined,
          iconColor: Theme.of(context).colorScheme.onSurfaceVariant,
          value: isToday
              ? '${t.today} · ${date.clock(context)}'
              : date.dayDateTime(context),
        );
      },
    );
  }

  // اليوم الأول، وبعده الوقت
  Future<void> _pick(BuildContext context, TransactionsCubit cubit) async {
    final current = cubit.date;
    final day = await showDatePicker(
      context: context,
      initialDate: current,
      lastDate: DateTime.now(),
      firstDate: DateTime(2000),
    );
    if (day == null || !context.mounted) return;

    final time = await TimeService.pick(
      context,
      initial: TimeOfDay.fromDateTime(current),
    );

    cubit.changeDate(
      DateTime(
        day.year,
        day.month,
        day.day,
        time?.hour ?? current.hour,
        time?.minute ?? current.minute,
      ),
    );
  }
}

class _Note extends StatelessWidget {
  const _Note();

  @override
  Widget build(BuildContext context) {
    final cubit = TransactionsCubit.get(context);

    return ListenableBuilder(
      listenable: cubit.noteFocus,
      builder: (context, _) {
        final isOpen = cubit.noteFocus.hasFocus;
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          child: Column(
            spacing: 8.h,
            children: [
              _NoteHeader(isOpen: isOpen, focusNode: cubit.noteFocus),
              _NoteField(isOpen: isOpen),
            ],
          ),
        );
      },
    );
  }
}

class _NoteHeader extends StatelessWidget {
  final bool isOpen;
  final FocusNode focusNode;

  const _NoteHeader({required this.isOpen, required this.focusNode});

  @override
  Widget build(BuildContext context) {
    final t = context.t.transactions.manage;
    final color = Theme.of(context).colorScheme.onSurfaceVariant;

    return TextFieldTapRegion(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: isOpen ? focusNode.unfocus : focusNode.requestFocus,
        child: Row(
          spacing: 4.w,
          children: [
            CustomText(
              t.note,
              size: 12,
              color: color,
              type: AppFont.body,
              weight: FontWeight.w500,
            ),
            const Spacer(),
            CustomText(t.optional, size: 11, color: color, type: AppFont.body),
            Icon(
              isOpen ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
              size: 18.sp,
              color: color,
            ),
          ],
        ),
      ),
    );
  }
}

class _NoteField extends StatelessWidget {
  final bool isOpen;

  const _NoteField({required this.isOpen});

  @override
  Widget build(BuildContext context) {
    final cubit = TransactionsCubit.get(context);
    final scheme = Theme.of(context).colorScheme;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 4.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14.r),
        color: isOpen ? Colors.transparent : scheme.surfaceContainerHighest,
        border: Border.all(
          width: 1.5,
          color: isOpen ? scheme.primary : Colors.transparent,
        ),
      ),
      child: MTextFormField(
        dense: true,
        height: 1.6,
        fontSize: 13,
        bordered: false,
        maxLines: isOpen ? 3 : 1,
        validator: (_) => null,
        focusNode: cubit.noteFocus,
        controller: cubit.description,
        keyboardType: TextInputType.text,
        textInputAction: TextInputAction.done,
        prefixIcon: Icons.sticky_note_2_outlined,
        hintText: context.t.transactions.manage.noteHint, // اختيارية
      ),
    );
  }
}
