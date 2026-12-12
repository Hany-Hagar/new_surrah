import 'package:flutter/material.dart';

class CustomSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  const CustomSwitch({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;

    return Transform.scale(
      scale: 0.8,
      child: Switch(
        value: value,
        onChanged: onChanged,
        activeTrackColor: s.primary,
        activeThumbColor: s.onPrimary,
        inactiveTrackColor: s.outline,
        inactiveThumbColor: s.onSurfaceVariant,
        trackOutlineWidth: WidgetStateProperty.all(0),
        trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
      ),
    );
  }
}
