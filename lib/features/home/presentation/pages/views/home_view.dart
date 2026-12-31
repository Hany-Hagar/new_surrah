import '../widgets/home_body.dart';
import 'package:flutter/material.dart';
import '../../../../../const/app_design.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../../core/app_widgets/custom_top.dart';
import '../../../../../core/extensions/time_extension.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../translations/generated/translations.g.dart';

// ضيف هنا import الملف اللي فيه context.home

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        spacing: 20.h,
        children: [
          const _Top(),
          Expanded(
            child: Padding(
              padding: AppDesign.screenPadding,
              child: const HomeBody(),
            ),
          ),
        ],
      ),
    );
  }
}

class _Top extends StatelessWidget {
  const _Top();

  @override
  Widget build(BuildContext context) {
    return CustomTop(
      showBack: false,
      top: const _Date(),
      bottom: const _Wordmark(),
      align: CrossAxisAlignment.start,
      actions: [
        TopAction(onTap: () {}, icon: Icons.notifications_none_rounded),
      ],
    );
  }
}

class _Date extends StatelessWidget {
  const _Date();

  @override
  Widget build(BuildContext context) {
    return CustomText(
      DateTime.now().dayMonth(context),
      size: 10.5,
      type: AppFont.body,
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    );
  }
}

class _Wordmark extends StatelessWidget {
  const _Wordmark();

  @override
  Widget build(BuildContext context) {
    final name = context.t.home.appName;
    final isAr = Directionality.of(context) == TextDirection.rtl;
    final accent = Theme.of(context).colorScheme.primary;

    final english = CustomText(
      isAr ? 'SURRAH' : name.toUpperCase(),
      color: accent,
      size: isAr ? 9 : 21,
      letterSpacing: 3,
      type: AppFont.figures,
      weight: FontWeight.w600,
    );

    // الإنجليزي: SURRAH لوحدها
    if (!isAr) return english;

    // العربي: صُرّة وجنبها SURRAH
    return Row(
      mainAxisSize: MainAxisSize.min,
      textBaseline: TextBaseline.alphabetic,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      children: [
        CustomText(
          name,
          size: 19.7,
          type: AppFont.head,
          weight: FontWeight.w700,
        ),
        SizedBox(width: 8.w),
        english,
      ],
    );
  }
}
