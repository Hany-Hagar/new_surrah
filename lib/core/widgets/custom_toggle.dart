import 'custom_text.dart';
import '../../const/app_design.dart';
import 'package:flutter/material.dart';

class CustomToggle<T> extends StatelessWidget {
  final T selected;
  final bool expand;
  final Map<T, String> items;
  final ValueChanged<T> onChanged;

  const CustomToggle({
    super.key,
    required this.items,
    required this.selected,
    required this.onChanged,
    this.expand = false,
  });

  @override
  Widget build(BuildContext context) {
    if (!expand) return _build(context, AppDesign.wToggleSegment);
    return LayoutBuilder(
      builder: (context, constraints) => _build(
        context,
        (constraints.maxWidth - AppDesign.toggleInset * 2) / items.length,
      ),
    );
  }

  Widget _build(BuildContext context, double w) {
    final scheme = Theme.of(context).colorScheme;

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
                    width: w,
                    label: e.value,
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
      width: width,
      start: index * width,
      height: AppDesign.hToggle,
      curve: Curves.easeOutCubic,
      duration: const Duration(milliseconds: 220),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(AppDesign.rToggleThumb),
          boxShadow: const [BoxShadow(blurRadius: 4, color: Color(0x14000000))],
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
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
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
