import '../../const/app_design.dart';
import 'package:flutter/material.dart';

class CustomSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  const CustomSwitch({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;

    return SizedBox(
      width: AppDesign.wSwitch,
      height: AppDesign.hSwitch,
      child: FittedBox(
        fit: BoxFit.contain,
        child: Switch(
          value: value,
          onChanged: onChanged,
          activeTrackColor: s.primary,
          activeThumbColor: s.onPrimary,
          inactiveTrackColor: s.outline,
          inactiveThumbColor: s.onSurfaceVariant,
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          trackOutlineWidth: WidgetStateProperty.all(AppDesign.switchOutline),
          trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
        ),
      ),
    );
  }
}