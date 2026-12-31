import 'package:flutter/material.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

enum DividerType { horizontal, vertical, dotted }

class CustomDivider extends StatelessWidget {
  final DividerType type;
  final double? space;
  final double? length;

  const new({
    super.key,
    this.type = DividerType.horizontal,
    this.space,
    this.length,
  });

  @override
  Widget build(BuildContext context) {
    final theme = DividerTheme.of(context);
    final color = theme.color!;
    final thickness = theme.thickness!;

    return switch (type) {
      DividerType.horizontal => Divider(height: space ?? 11.h),
      DividerType.vertical => SizedBox(
        height: length,
        child: VerticalDivider(width: space ?? 11.w),
      ),
      DividerType.dotted => SizedBox(
        height: space ?? 11.h,
        child: Center(
          child: DottedLine(
            dashLength: 4.w,
            dashColor: color,
            dashGapLength: 3.w,
            lineThickness: thickness,
          ),
        ),
      ),
    };
  }
}
