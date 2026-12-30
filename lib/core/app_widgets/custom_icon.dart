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
  final double? iconSize;
  final Color? fillColor; // خلفية الأيقونة وهي مش مختارة
  final bool circle;
  final bool ring; // إطار حوالين المختارة

  const CustomIcon({
    super.key,
    required this.icon,
    required this.isSelected,
    this.onTap,
    this.color,
    this.size = 40,
    this.iconSize,
    this.fillColor,
    this.circle = false,
    this.ring = false,
  });

  @override
  Widget build(BuildContext context) {
    final activeColor = color ?? Theme.of(context).colorScheme.primary;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: _Background(
        size: size,
        ring: ring,
        circle: circle,
        color: activeColor,
        fillColor: fillColor,
        isSelected: isSelected,
        child: _Icon(
          icon: icon,
          color: activeColor,
          isSelected: isSelected,
          size: iconSize ?? size * 0.575,
        ),
      ),
    );
  }
}

class _Background extends StatelessWidget {
  final Color color;
  final Color? fillColor;
  final double size;
  final bool circle;
  final bool ring;
  final bool isSelected;
  final Widget child;

  const _Background({
    required this.color,
    required this.fillColor,
    required this.size,
    required this.circle,
    required this.ring,
    required this.isSelected,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final idle = fillColor ?? color.withValues(alpha: 0);

    return AnimatedContainer(
      width: size.r,
      height: size.r,
      duration: _duration,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isSelected ? color.withValues(alpha: 0.10) : idle,
        borderRadius: BorderRadius.circular(
          circle ? size.r / 2 : AppDesign.rTile,
        ),
        border: ring
            ? Border.all(
                width: 1.5,
                color: isSelected ? color : Colors.transparent,
              )
            : null,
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
