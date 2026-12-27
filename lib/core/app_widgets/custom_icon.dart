import '../../const/app_design.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

const _duration = Duration(milliseconds: 250);

class CustomIcon extends StatelessWidget {
  final IconData icon;
  final bool isSelected;
  final VoidCallback? onTap;
  final Color? color;
  final double size;

  const CustomIcon({
    super.key,
    required this.icon,
    required this.isSelected,
    this.onTap,
    this.color,
    this.size = 40,
  });

  @override
  Widget build(BuildContext context) {
    final activeColor = color ?? Theme.of(context).colorScheme.primary;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: _Background(
        size: size,
        color: activeColor,
        isSelected: isSelected,
        child: _Icon(
          icon: icon,
          size: size * 0.575,
          color: activeColor,
          isSelected: isSelected,
        ),
      ),
    );
  }
}

class _Background extends StatelessWidget {
  final Color color;
  final double size;
  final bool isSelected;
  final Widget child;

  const _Background({
    required this.color,
    required this.size,
    required this.isSelected,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      width: size.r,
      height: size.r,
      duration: _duration,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color.withValues(alpha: isSelected ? 0.10 : 0),
        borderRadius: BorderRadius.circular(AppDesign.rTile),
      ),
      child: child,
    );
  }
}

class _Icon extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;
  final bool isSelected;

  const _Icon({
    required this.icon,
    required this.color,
    required this.size,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    final inactiveColor = Theme.of(context).colorScheme.onSurfaceVariant;

    return TweenAnimationBuilder<Color?>(
      duration: _duration,
      tween: ColorTween(end: isSelected ? color : inactiveColor),
      builder: (context, value, child) =>
          Icon(icon, color: value, size: size.sp),
    );
  }
}
