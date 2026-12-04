import '../../../../const/assets.dart';
import '../models/on_boarding_model.dart';
import '../../../../translations/generated/translations.g.dart';

List<OnboardingModel> buildOnboardingData(Translations t) {
  final o = t.on_boarding;

  return [
    OnboardingModel(
      title: o.welcome.title,
      subtitle: t.splash.tagline,
      description: o.welcome.description,
      enLight: Assets.onBoarding1Light,
      enDark: Assets.onBoarding1Dark,
      arLight: Assets.onBoarding1Light,
      arDark: Assets.onBoarding1Dark,
    ),
    OnboardingModel(
      title: o.offline.title,
      description: o.offline.description,
      note: o.offline.note,
      enLight: Assets.onBoarding2EnLight,
      enDark: Assets.onBoarding2EnDark,
      arLight: Assets.onBoarding2ArLight,
      arDark: Assets.onBoarding2ArDark,
    ),
    OnboardingModel(
      title: o.reports.title,
      description: o.reports.description,
      enLight: Assets.onBoarding3EnLight,
      enDark: Assets.onBoarding3EnDark,
      arLight: Assets.onBoarding3ArLight,
      arDark: Assets.onBoarding3ArDark,
    ),
  ];
}