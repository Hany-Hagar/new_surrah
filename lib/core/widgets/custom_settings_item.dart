import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_item.dart';
import 'custom_switch.dart';
import 'custom_text.dart';
import 'custom_toggle.dart';

enum Type { toggle, switcher, arrow }

class CustomSettingsItem extends StatelessWidget {
  final String title;
  final bool value;
  final IconData? icon;
  final String? subtitle;
  final Color? iconColor;
  final dynamic selected;
  final VoidCallback? onTap;
  final Function? onChanged;
  final Type type;
  final Map<dynamic, String>? items;
  const CustomSettingsItem({
    super.key,
    this.icon,
    this.onTap,
    this.items,
    this.selected,
    this.subtitle,
    this.iconColor,
    this.onChanged,
    this.value = false,
    required this.type,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final item = CustomItem(
      icon: icon,
      title: title,
      iconColor: iconColor,
      subtitle: subtitle == null ? null : _Sub(subtitle!),
      trailing: switch (type) {
        Type.arrow => const _Arrow(),
        Type.switcher => _Switch(
          value: value,
          onChanged: (v) => onChanged?.call(v),
        ),
        Type.toggle => _Toggle<dynamic>(
          items: items!,
          selected: selected,
          onChanged: (v) => onChanged?.call(v),
        ),
      },
    );

    if (type != Type.arrow) return item;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: item,
    );
  }
}

class _Arrow extends StatelessWidget {
  const _Arrow();

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    return Icon(
      isRtl ? Icons.chevron_left : Icons.chevron_right,
      size: 20.sp,
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    );
  }
}

class _Toggle<T> extends StatelessWidget {
  final T selected;
  final Map<T, String> items;
  final ValueChanged<T> onChanged;
  const _Toggle({
    required this.items,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return CustomToggle<T>(
      items: items,
      selected: selected,
      onChanged: onChanged,
    );
  }
}

class _Switch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  const _Switch({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return CustomSwitch(value: value, onChanged: onChanged);
  }
}

class _Sub extends StatelessWidget {
  final String text;
  const _Sub(this.text);

  @override
  Widget build(BuildContext context) {
    return CustomText(
      text,
      fontSize: 11,
      font: AppFont.body,
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    );
  }
}
