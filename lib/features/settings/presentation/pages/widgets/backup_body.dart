import 'package:flutter/material.dart';
import '../../../../../const/app_design.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../../core/app_widgets/custom_item.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../translations/generated/translations.g.dart';

class BackupBody extends StatelessWidget {
  const BackupBody({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsetsDirectional.symmetric(horizontal: AppDesign.sScreenH),
      children: [
        SizedBox(height: 20.h),
        const _Description(),
        SizedBox(height: 20.h),
        const _DeviceItem(),
        const _DriveItem(),
      ],
    );
  }
}

class _Description extends StatelessWidget {
  const _Description();

  @override
  Widget build(BuildContext context) {
    return CustomText(
      size: 12.5,
      height: 18 / 12.5,
      type: AppFont.body,
      weight: FontWeight.w400,
      context.t.settings.data.backup.description,
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    );
  }
}

class _DeviceItem extends StatelessWidget {
  const _DeviceItem();

  @override
  Widget build(BuildContext context) {
    var t = context.t.settings.data.backup.device;
    return CustomItem.arrow(
      height: 60.h,
      title: t.title,
      showCard: false,
      subtitle: t.subtitle,
      onTap: () {},
    );
  }
}

class _DriveItem extends StatelessWidget {
  const _DriveItem();

  @override
  Widget build(BuildContext context) {
    var t = context.t.settings.data.backup.drive;
    return CustomItem.arrow(
      height: 60.h,
      title: t.title,
      showCard: false,
      subtitle: t.subtitle,
      onTap: () {},
    );
  }
}
