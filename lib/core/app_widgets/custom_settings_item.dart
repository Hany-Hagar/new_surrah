// import 'custom_item.dart';
// import '../widgets/custom_text.dart';
// import '../widgets/custom_switch.dart';
// import '../widgets/custom_toggle.dart';
// import '../../const/app_design.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// class CustomSettingsItem extends StatelessWidget {
//   final String title;
//   final bool showCard;
//   final String? header;
//   final double? height;
//   final IconData? icon;
//   final String? subtitle;
//   final Color? iconColor;
//   final Widget? trailing;
//   final VoidCallback? onTap;

//   const CustomSettingsItem({
//     super.key,
//     this.icon,
//     this.onTap,
//     this.header,
//     this.height,
//     this.subtitle,
//     this.trailing,
//     this.iconColor,
//     required this.title,
//     this.showCard = true,
//   });

//   CustomSettingsItem.arrow({
//     super.key,
//     this.icon,
//     this.onTap,
//     this.header,
//     this.height,
//     String? value,
//     this.subtitle,
//     this.iconColor,
//     required this.title,
//     this.showCard = true,
//   }) : trailing = _Arrow(value: value);

//   CustomSettingsItem.switcher({
//     super.key,
//     this.icon,
//     this.header,
//     this.height,
//     this.subtitle,
//     this.iconColor,
//     required this.title,
//     this.showCard = true,
//     required bool value,
//     required ValueChanged<bool> onChanged,
//   }) : onTap = null,
//        trailing = CustomSwitch(value: value, onChanged: onChanged);

//   CustomSettingsItem.toggle({
//     super.key,
//     this.icon,
//     this.header,
//     this.height,
//     this.subtitle,
//     this.iconColor,
//     required this.title,
//     this.showCard = true,
//     required dynamic selected,
//     required Map<dynamic, String> items,
//     required ValueChanged<dynamic> onChanged,
//   }) : onTap = null,
//        trailing = CustomToggle(
//          items: items,
//          selected: selected,
//          onChanged: onChanged,
//        );

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       spacing: AppDesign.sHeaderGap,
//       mainAxisSize: MainAxisSize.min,
//       crossAxisAlignment: CrossAxisAlignment.stretch,
//       children: [
//         if (header != null) _Header(title: header!),
//         _Item(item: this),
//       ],
//     );
//   }
// }

// class _Header extends StatelessWidget {
//   final String title;
//   const _Header({required this.title});

//   @override
//   Widget build(BuildContext context) {
//     return CustomText(
//       title,
//       size: 11,
//       type: AppFont.body,
//       weight: FontWeight.w500,
//       color: Theme.of(context).colorScheme.onSurfaceVariant,
//     );
//   }
// }

// class _Item extends StatelessWidget {
//   final CustomSettingsItem item;
//   const _Item({required this.item});

//   @override
//   Widget build(BuildContext context) {
//     return CustomItem(
//       icon: item.icon,
//       title: item.title,
//       onTap: item.onTap,
//       height: item.height,
//       showCard: item.showCard,
//       trailing: item.trailing,
//       iconColor: item.iconColor,
//       subtitle: item.subtitle == null ? null : _Sub(item.subtitle!),
//     );
//   }
// }

// class _Arrow extends StatelessWidget {
//   final String? value;
//   const _Arrow({this.value});

//   @override
//   Widget build(BuildContext context) {
//     final text = value;
//     final color = Theme.of(context).colorScheme.onSurfaceVariant;
//     final isRtl = Directionality.of(context) == TextDirection.rtl;

//     return Row(
//       spacing: AppDesign.sTitleGap,
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         if (text != null)
//           CustomText(
//             text,
//             size: 13,
//             color: color,
//             type: AppFont.body,
//             weight: FontWeight.w600,
//           ),
//         Icon(
//           size: 20.sp,
//           color: color,
//           isRtl ? Icons.chevron_right : Icons.chevron_left,
//         ),
//       ],
//     );
//   }
// }

// class _Sub extends StatelessWidget {
//   final String text;
//   const _Sub(this.text);

//   @override
//   Widget build(BuildContext context) {
//     return CustomText(
//       text,
//       size: 11,
//       type: AppFont.body,
//       color: Theme.of(context).colorScheme.onSurfaceVariant,
//     );
//   }
// }