import 'custom_icon.dart';
import '../widgets/custom_text.dart';
import '../../const/app_design.dart';

import 'package:flutter/material.dart';

import '../widgets/custom_switch.dart';
import '../widgets/custom_toggle.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomItem extends StatelessWidget {
  final bool expand;
  final String title;
  final double? titleSize;
  final Widget? child;
  final bool? selected;
  final IconData? icon;
  final double? height;
  final double spacing;
  final String? header;
  final bool showCard;
  final bool showIconCard;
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
    this.showIconCard = false,
    this.backgroundColor,
    this.titleSize,
    required this.title,
  });

  CustomItem.selectable({
    Key? key,
    String? subtitle,
    VoidCallback? onTap,
    double? titleSize,
    required String title,
    required bool selected,
    Color? backgroundColor,
  }) : this(
         key: key,
         title: title,
         titleSize: titleSize,
         onTap: onTap,
         selected: selected,
         backgroundColor: backgroundColor,
         subtitle: subtitle == null ? null : _Subtitle(subtitle),
       );

  CustomItem.arrow({
    Key? key,
    Widget? child,
    String? value,
    String? header,
    IconData? icon,
    double? height,
    double? titleSize,
    String? subtitle,
    Color? iconColor,
    VoidCallback? onTap,
    bool expand = false,
    double spacing = 0,
    bool showCard = true,
    required String title,
  }) : this(
         key: key,
         icon: icon,
         title: title,
         titleSize: titleSize,
         onTap: onTap,
         header: header,
         height: height,
         expand: expand,
         spacing: spacing,
         showCard: showCard,
         iconColor: iconColor,
         trailing: _Arrow(value),
         subtitle: subtitle == null ? null : _Subtitle(subtitle),
         child: child,
       );

  CustomItem.switcher({
    Key? key,
    String? header,
    IconData? icon,
    double? height,
    double? titleSize,
    String? subtitle,
    Color? iconColor,
    bool showCard = true,
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) : this(
         key: key,
         icon: icon,
         title: title,
         titleSize: titleSize,
         header: header,
         height: height,
         showCard: showCard,
         iconColor: iconColor,
         subtitle: subtitle == null ? null : _Subtitle(subtitle),
         trailing: CustomSwitch(value: value, onChanged: onChanged),
       );

  CustomItem.toggle({
    Key? key,
    String? header,
    IconData? icon,
    double? height,
    double? titleSize,
    String? subtitle,
    Color? iconColor,
    bool showCard = true,
    required String title,
    required dynamic selected,
    required Map<dynamic, String> items,
    required ValueChanged<dynamic> onChanged,
  }) : this(
         key: key,
         icon: icon,
         title: title,
         titleSize: titleSize,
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
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
      children: [
        if (header != null) _Header(header!),
        if (expand)
          Expanded(
            child: Semantics(
              selected: selected,
              child: _Card(item: this),
            ),
          )
        else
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
      clipBehavior: Clip.antiAlias,
      color: item.showCard
          ? item.backgroundColor ?? scheme.surface
          : Colors.transparent,
      shape: item.showCard
          ? RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppDesign.rTile),
              side: BorderSide(width: 1.5, color: _borderColor(scheme)),
            )
          : null,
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
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: item.expand ? MainAxisSize.max : MainAxisSize.min,
      children: [
        _Tile(item: item, padding: padding),
        if (item.child != null)
          _Child(padding: padding, expand: item.expand, child: item.child!),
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
      onTap: item.onTap,
      subtitle: item.subtitle,
      trailing: item.trailing,
      contentPadding: padding,
      horizontalTitleGap: 12.w,
      minTileHeight: item.height ?? AppDesign.hItem,
      title: CustomText(
        item.title,
        size: item.titleSize ?? 15,
        type: AppFont.body,
        weight: FontWeight.w600,
      ),
      leading: item.icon == null
          ? null
          : CustomIcon(
              icon: item.icon!,
              color: item.iconColor,
              isSelected: item.showIconCard,
            ),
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
            color: color,
            type: AppFont.body,
            weight: FontWeight.w600,
          ),
        Icon(Icons.chevron_right, size: 20.sp, color: color),
      ],
    );
  }
}
