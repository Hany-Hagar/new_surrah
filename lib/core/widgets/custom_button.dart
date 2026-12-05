import 'custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final IconData? icon;
  final VoidCallback? onPressed;
  final bool outlined;
  final bool isLoading;
  final bool iconAtEnd;

  const CustomButton(
    this.text, {
    super.key,
    this.icon,
    this.onPressed,
    this.outlined = false,
    this.isLoading = false,
    this.iconAtEnd = false,
  });

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;
    final fg = outlined ? s.primary : s.onPrimary;
    final bg = outlined ? Colors.transparent : s.primary;
    final items = [
      if (icon != null) Icon(icon, size: 19.sp),
      CustomText(
        text,
        color: fg,
        fontSize: 15,
        font: AppFont.body,
        fontWeight: FontWeight.w600,
      ),
    ];

    return Opacity(
      opacity: onPressed == null && !isLoading ? .5 : 1,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: bg,
          foregroundColor: fg,
          disabledBackgroundColor: bg,
          disabledForegroundColor: fg,
          side: outlined ? BorderSide(color: s.primary) : null,
        ),
        child: isLoading
            ? SizedBox.square(
                dimension: 20.r,
                child: CircularProgressIndicator(strokeWidth: 2.5, color: fg),
              )
            : Row(
                spacing: 6.w,
                mainAxisSize: MainAxisSize.min,
                children: iconAtEnd ? items.reversed.toList() : items,
              ),
      ),
    );
  }
}
