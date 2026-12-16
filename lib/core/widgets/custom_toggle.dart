import 'custom_text.dart';
import '../../const/app_design.dart';
import 'package:flutter/material.dart';

class CustomToggle<T> extends StatelessWidget {
  final T selected;
  final Map<T, String> items;
  final ValueChanged<T> onChanged;
  const CustomToggle({
    super.key,
    required this.items,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final w = AppDesign.wToggleSegment;

    return Container(
      padding: EdgeInsets.all(AppDesign.toggleInset),
      decoration: BoxDecoration(
        color: scheme.outlineVariant,
        borderRadius: BorderRadius.circular(AppDesign.rToggle),
      ),
      child: SizedBox(
        width: w * items.length,
        height: AppDesign.hToggle,
        child: Stack(
          children: [
            _Thumb(width: w, index: items.keys.toList().indexOf(selected)),
            Row(
              children: [
                for (final e in items.entries)
                  _Segment(
                    label: e.value,
                    width: w,
                    isSelected: e.key == selected,
                    onTap: () => onChanged(e.key),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Thumb extends StatelessWidget {
  final double width;
  final int index;
  const _Thumb({required this.width, required this.index});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return AnimatedPositionedDirectional(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      start: index * width,
      width: width,
      height: AppDesign.hToggle,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(AppDesign.rToggleThumb),
          boxShadow: const [BoxShadow(color: Color(0x14000000), blurRadius: 4)],
        ),
      ),
    );
  }
}

class _Segment extends StatelessWidget {
  final String label;
  final double width;
  final bool isSelected;
  final VoidCallback onTap;
  const _Segment({
    required this.label,
    required this.width,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: SizedBox(
        width: width,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppDesign.toggleSegmentPadH,
          ),
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: CustomText(
                label,
                size: 12,
                type: AppFont.body,
                weight: FontWeight.w600,
                color: isSelected ? scheme.primary : scheme.onSurfaceVariant,
              ),
            ),
          ),
        ),
      ),
    );
  }
}