import '../widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AmountSummary extends StatelessWidget {
  final String label;
  final String amount;
  final Color color;
  final double labelSize;
  final double amountSize;
  final CrossAxisAlignment align;

  const AmountSummary({
    super.key,
    required this.label,
    required this.amount,
    required this.color,
    this.labelSize = 10,
    this.amountSize = 17,
    this.align = CrossAxisAlignment.start,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 4.h,
      crossAxisAlignment: align,
      mainAxisSize: MainAxisSize.min,
      children: [
        _Label(text: label, color: color, size: labelSize),
        _Value(text: amount, size: amountSize),
      ],
    );
  }
}

class _Label extends StatelessWidget {
  final String text;
  final Color color;
  final double size;

  const _Label({required this.text, required this.color, required this.size});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 6.w,
      mainAxisSize: MainAxisSize.min,
      children: [
        _Dot(color: color),
        CustomText(
          text,
          size: size,
          type: AppFont.body,
          weight: FontWeight.w500,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ],
    );
  }
}

class _Dot extends StatelessWidget {
  final Color color;
  const _Dot({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 6.r,
      height: 6.r,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class _Value extends StatelessWidget {
  final String text;
  final double size;
  const _Value({required this.text, required this.size});

  @override
  Widget build(BuildContext context) {
    return CustomText(
      text,
      size: size,
      type: AppFont.figures,
      weight: FontWeight.w600,
    );
  }
}
