import '../../../translations/generated/translations.g.dart';

enum CategoryIconSection {
  home,
  income,
  shopping,
  foodDrink,
  transport,
  billsServices,
  healthFitness,
  entertainmentLearning;

  String label(Translations t) => switch (this) {
    CategoryIconSection.home => t.categories.iconSections.home,
    CategoryIconSection.income => t.categories.iconSections.income,
    CategoryIconSection.shopping => t.categories.iconSections.shopping,
    CategoryIconSection.foodDrink => t.categories.iconSections.foodDrink,
    CategoryIconSection.transport => t.categories.iconSections.transport,
    CategoryIconSection.billsServices =>
      t.categories.iconSections.billsServices,
    CategoryIconSection.healthFitness =>
      t.categories.iconSections.healthFitness,
    CategoryIconSection.entertainmentLearning =>
      t.categories.iconSections.entertainmentLearning,
  };
}
