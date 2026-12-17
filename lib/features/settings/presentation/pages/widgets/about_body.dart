import 'package:flutter/material.dart';
import '../../../../../const/app_design.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../../core/services/url_service.dart';
import '../../../../../core/app_widgets/custom_card.dart';
import '../../../../../core/app_widgets/custom_item.dart';
import '../../../../../core/services/version_service.dart';
import '../../../../../translations/generated/translations.g.dart';

class AboutBody extends StatelessWidget {
  const AboutBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: AppDesign.sScreenH,
        vertical: AppDesign.sGapM,
      ),
      child: Column(
        spacing: AppDesign.sGapM,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: const [
          _Hero(),
          _Description(),
          _ShareAndRate(),
          _Legal(),
          _Footer(),
        ],
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero();

  @override
  Widget build(BuildContext context) {
    final t = context.t.settings.about;
    final scheme = Theme.of(context).colorScheme;

    return CustomCard(
      padding: EdgeInsetsDirectional.symmetric(
        vertical: AppDesign.sSectionTop,
        horizontal: AppDesign.sCardPad,
      ),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: AppDesign.sGapS,
          children: [
            CustomText(
              t.name,
              size: 40,
              type: AppFont.head,
              weight: FontWeight.w700,
            ),
            CustomText(
              t.tagline,
              size: 15,
              type: AppFont.body,
              color: scheme.onSurfaceVariant,
            ),
            const _VersionPill(),
          ],
        ),
      ),
    );
  }
}

class _VersionPill extends StatelessWidget {
  const _VersionPill();

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      radius: AppDesign.rBadge,
      value: context.t.settings.about.version(version: VersionService.version),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: AppDesign.chipPadH,
        vertical: AppDesign.chipPadV,
      ),
    );
  }
}

class _Description extends StatelessWidget {
  const _Description();

  @override
  Widget build(BuildContext context) {
    return CustomText(
      context.t.settings.about.description,
      size: 13,
      type: AppFont.body,
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    );
  }
}

class _ShareAndRate extends StatelessWidget {
  const _ShareAndRate();

  @override
  Widget build(BuildContext context) {
    final t = context.t.settings.about;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CustomItem.arrow(
          showCard: false,
          header: t.share_header,
          title: t.share.title,
          subtitle: t.share.subtitle,
          onTap: () => UrlService.shareApp(message: '${t.name}: ${t.tagline}'),
        ),
        CustomItem.arrow(
          showCard: false,
          title: t.rate.title,
          subtitle: t.rate.subtitle,
          onTap: UrlService.rateApp,
        ),
      ],
    );
  }
}

class _Legal extends StatelessWidget {
  const _Legal();

  @override
  Widget build(BuildContext context) {
    final t = context.t.settings.about;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CustomItem.arrow(
          showCard: false,
          header: t.legal_header,
          title: t.privacy.title,
          subtitle: t.privacy.subtitle,
          onTap: () => UrlService.openLink(
            'https://surrah-livid.vercel.app/privacy-policy',
          ),
        ),
        CustomItem.arrow(
          showCard: false,
          title: t.terms.title,
          subtitle: t.terms.subtitle,
          onTap: () =>
              UrlService.openLink('https://surrah-livid.vercel.app/faq'),
        ),
      ],
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CustomText(
        context.t.settings.about.made_by(version: VersionService.version),
        size: 11,
        type: AppFont.body,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
    );
  }
}
