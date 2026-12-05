import 'package:flutter/material.dart';
import '../../../../core/utils/theme.dart';
import '../../../../core/widgets/custom_text.dart';
import '../../../../core/widgets/custom_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../translations/generated/translations.g.dart';

class OnBoardingFooter extends StatelessWidget {
  final bool isLast;
  final String? note;
  final VoidCallback onPressed;
  const OnBoardingFooter({
    super.key,
    required this.isLast,
    required this.onPressed,
    this.note,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t.on_boarding;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppDimens.sScreenH),
      child: Column(
        children: [
          CustomButton(
            isLast ? t.getStarted : t.next,
            iconAtEnd: isLast,
            onPressed: onPressed,
            icon: isLast ? Icons.check_rounded : Icons.chevron_right_rounded,
          ),
          _Note(note),
        ],
      ),
    );
  }
}

class _Note extends StatelessWidget {
  final String? note;
  const _Note(this.note);

  @override
  Widget build(BuildContext context) {
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;
    return SizedBox(
      height: 32.h,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: note == null
            ? const SizedBox.shrink()
            : Row(
                key: ValueKey(note),
                spacing: 5.w,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.lock_outline_rounded, size: 12.sp, color: muted),
                  CustomText(
                    note!,
                    color: muted,
                    fontSize: 10.5,
                    font: AppFont.body,
                    fontWeight: FontWeight.w400,
                  ),
                ],
              ),
      ),
    );
  }
}