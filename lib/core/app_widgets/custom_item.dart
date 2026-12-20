import '../widgets/custom_text.dart';
import '../../const/app_design.dart';

import 'package:flutter/material.dart';

import '../widgets/custom_switch.dart';
import '../widgets/custom_toggle.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomItem extends StatelessWidget {
  final bool expand;
  final String title;
  final Widget? child;
  final bool? selected;
  final IconData? icon;
  final double? height;
  final double spacing;
  final String? header;
  final bool showCard;
  final Widget? trailing;
  final Widget? subtitle;
  final VoidCallback? onTap;
  final Color? iconColor;
  final Color? backgroundColor;

  const CustomItem({
    super.key,
    this.icon,
    this.child,
    this.onTap,
    this.header,
    this.height,
    this.selected,
    this.subtitle,
    this.trailing,
    this.spacing = 0,
    this.iconColor,
    this.expand = false,
    this.showCard = true,
    this.backgroundColor,
    required this.title,
  });

  CustomItem.selectable({
    Key? key,
    String? subtitle,
    VoidCallback? onTap,
    required String title,
    required bool selected,
    Color? backgroundColor,
  }) : this(
         key: key,
         title: title,
         onTap: onTap,
         selected: selected,
         subtitle: subtitle == null ? null : _Subtitle(subtitle),
         backgroundColor: backgroundColor,
       );

  CustomItem.arrow({
    Key? key,
    Widget? child,
    String? value,
    String? header,
    IconData? icon,
    double? height,
    String? subtitle,
    Color? iconColor,
    VoidCallback? onTap,
    bool expand = false,
    double spacing = 0,
    bool showCard = true,
    required String title,
  }) : this(
         key: key,
         title: title,
         icon: icon,
         child: child,
         onTap: onTap,
         header: header,
         height: height,
         spacing: spacing,
         expand: expand,
         showCard: showCard,
         iconColor: iconColor,
         trailing: _Arrow(value),
         subtitle: subtitle == null ? null : _Subtitle(subtitle),
       );

  CustomItem.switcher({
    Key? key,
    String? header,
    IconData? icon,
    double? height,
    String? subtitle,
    Color? iconColor,
    bool showCard = true,
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) : this(
         key: key,
         title: title,
         icon: icon,
         header: header,
         height: height,
         showCard: showCard,
         iconColor: iconColor,
         trailing: CustomSwitch(value: value, onChanged: onChanged),
         subtitle: subtitle == null ? null : _Subtitle(subtitle),
       );

  CustomItem.toggle({
    Key? key,
    String? header,
    IconData? icon,
    double? height,
    String? subtitle,
    Color? iconColor,
    bool showCard = true,
    required String title,
    required dynamic selected,
    required Map<dynamic, String> items,
    required ValueChanged<dynamic> onChanged,
  }) : this(
         key: key,
         title: title,
         icon: icon,
         header: header,
         height: height,
         showCard: showCard,
         iconColor: iconColor,
         subtitle: subtitle == null ? null : _Subtitle(subtitle),
         trailing: CustomToggle(
           items: items,
           selected: selected,
           onChanged: onChanged,
         ),
       );

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: AppDesign.sHeaderGap,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (header != null) _Header(header!),
        Semantics(
          selected: selected,
          child: _Card(item: this),
        ),
      ],
    );
  }
}

class _Card extends StatelessWidget {
  final CustomItem item;

  const _Card({required this.item});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Material(
      color: item.showCard
          ? item.backgroundColor ?? scheme.surface
          : Colors.transparent,
      shape: item.showCard
          ? RoundedRectangleBorder(
              side: BorderSide(color: _borderColor(scheme), width: 1.5),
              borderRadius: BorderRadius.circular(AppDesign.rTile),
            )
          : null,
      clipBehavior: Clip.antiAlias,
      child: _Content(item: item),
    );
  }

  Color _borderColor(ColorScheme scheme) {
    return switch (item.selected) {
      true => scheme.primary,
      false => scheme.outlineVariant,
      null => Colors.transparent,
    };
  }
}

class _Content extends StatelessWidget {
  final CustomItem item;

  const _Content({required this.item});

  @override
  Widget build(BuildContext context) {
    final padding = item.showCard
        ? EdgeInsetsDirectional.symmetric(
            vertical: AppDesign.sScreenH * 0.2,
            horizontal: AppDesign.sScreenH * 0.6,
          )
        : EdgeInsetsDirectional.zero;

    return Column(
      spacing: item.spacing.h,
      mainAxisSize: item.expand ? MainAxisSize.max : MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Tile(item: item, padding: padding),
        if (item.child != null)
          _Child(expand: item.expand, padding: padding, child: item.child!),
      ],
    );
  }
}

class _Tile extends StatelessWidget {
  final CustomItem item;
  final EdgeInsetsGeometry padding;

  const _Tile({required this.item, required this.padding});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: CustomText(
        item.title,
        size: 15,
        type: AppFont.body,
        weight: FontWeight.w600,
      ),
      leading: item.icon == null
          ? null
          : _Leading(icon: item.icon!, color: item.iconColor),
      onTap: item.onTap,
      subtitle: item.subtitle,
      trailing: item.trailing,
      contentPadding: padding,
      minTileHeight: item.height ?? AppDesign.hItem,
      horizontalTitleGap: 12.w,
    );
  }
}

class _Child extends StatelessWidget {
  final Widget child;
  final bool expand;
  final EdgeInsetsGeometry padding;

  const _Child({
    required this.child,
    required this.expand,
    required this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final content = Padding(
      padding: padding.add(EdgeInsetsDirectional.only(bottom: 10.h)),
      child: child,
    );

    return expand ? Expanded(child: content) : content;
  }
}

class _Leading extends StatelessWidget {
  final Color? color;
  final IconData icon;
  const _Leading({this.color, required this.icon});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final foreground = color ?? scheme.primary;
    return Container(
      width: 40.r,
      height: 40.r,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: foreground.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(AppDesign.rTile),
      ),
      child: Icon(icon, size: 23.sp, color: foreground),
    );
  }
}

class _Header extends StatelessWidget {
  final String text;

  const _Header(this.text);

  @override
  Widget build(BuildContext context) {
    return CustomText(
      text,
      size: 11,
      type: AppFont.body,
      weight: FontWeight.w500,
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    );
  }
}

class _Subtitle extends StatelessWidget {
  final String text;

  const _Subtitle(this.text);

  @override
  Widget build(BuildContext context) {
    return CustomText(
      text,
      size: 11,
      type: AppFont.body,
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    );
  }
}

class _Arrow extends StatelessWidget {
  final String? value;

  const _Arrow(this.value);

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.onSurfaceVariant;

    return Row(
      spacing: AppDesign.sTitleGap,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (value != null)
          CustomText(
            value!,
            size: 13,
            type: AppFont.body,
            weight: FontWeight.w600,
            color: color,
          ),
        Icon(Icons.chevron_right, size: 20.sp, color: color),
      ],
    );
  }
}
