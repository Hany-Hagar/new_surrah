import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomSelectable extends StatelessWidget {
  final Color color;
  final IconData? icon;
  final bool isSelected;
  final VoidCallback onTap;

  const CustomSelectable({
    super.key,
    required this.color,
    required this.isSelected,
    required this.onTap,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final hasIcon = icon != null;

    return Center(
      child: ChoiceChip(
        selected: isSelected,
        onSelected: (_) => onTap(),
        showCheckmark: false,
        backgroundColor: Colors.transparent,
        selectedColor: hasIcon ? color.withValues(alpha: 0.15) : null,
        padding: EdgeInsets.all(hasIcon ? 6.r : 2.r),
        labelPadding: EdgeInsets.zero,
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        shape: hasIcon
            ? RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r))
            : CircleBorder(
                side: BorderSide(
                  width: 2,
                  color: isSelected ? color : Colors.transparent,
                ),
              ),
        side: BorderSide.none,
        label: hasIcon
            ? Icon(
                icon,
                size: 25.sp,
                color: isSelected
                    ? color
                    : Theme.of(context).colorScheme.onSurfaceVariant,
              )
            : CircleAvatar(radius: 12.r, backgroundColor: color),
      ),
    );
  }
}