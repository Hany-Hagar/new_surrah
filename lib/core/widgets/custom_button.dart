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
  final Color? foreground;
  final Color? background;
  final Color? borderColor;

  const CustomButton(
    this.text, {
    super.key,
    this.icon,
    this.onPressed,
    this.outlined = false,
    this.isLoading = false,
    this.iconAtEnd = false,
    this.foreground,
    this.background,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;
    final fg = foreground ?? (outlined ? s.primary : s.onPrimary);
    final bg = background ?? (outlined ? Colors.transparent : s.primary);

    return Opacity(
      opacity: onPressed == null && !isLoading ? .5 : 1,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: bg,
          foregroundColor: fg,
          disabledBackgroundColor: bg,
          disabledForegroundColor: fg,
          side: outlined ? BorderSide(color: borderColor ?? fg) : null,
        ),
        child: isLoading
            ? _Loader(color: fg)
            : _Content(color: fg, text: text, icon: icon, iconAtEnd: iconAtEnd),
      ),
    );
  }
}

class _Content extends StatelessWidget {
  final String text;
  final Color color;
  final IconData? icon;
  final bool iconAtEnd;

  const _Content({
    required this.text,
    required this.color,
    required this.iconAtEnd,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final items = [
      if (icon != null) Icon(icon, size: 19.sp),
      CustomText(
        text,
        size: 15,
        color: color,
        type: AppFont.body,
        weight: FontWeight.w600,
      ),
    ];

    return Row(
      spacing: 6.w,
      mainAxisSize: MainAxisSize.min,
      children: iconAtEnd ? items.reversed.toList() : items,
    );
  }
}

class _Loader extends StatelessWidget {
  final Color color;
  const _Loader({required this.color});

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: 20.r,
      child: CircularProgressIndicator(color: color, strokeWidth: 2.5),
    );
  }
}
