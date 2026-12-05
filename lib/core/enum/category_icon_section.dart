import '../../../translations/generated/translations.g.dart';

enum CategoryIconSection {
  foodDrink,
  transport,
  shopping,
  billsServices,
  healthFitness,
  entertainmentLearning,
  home,
  income;

  String label(Translations t) => switch (this) {
    CategoryIconSection.foodDrink => t.categories.iconSections.foodDrink,
    CategoryIconSection.transport => t.categories.iconSections.transport,
    CategoryIconSection.shopping => t.categories.iconSections.shopping,
    CategoryIconSection.billsServices =>
      t.categories.iconSections.billsServices,
    CategoryIconSection.healthFitness =>
      t.categories.iconSections.healthFitness,
    CategoryIconSection.entertainmentLearning =>
      t.categories.iconSections.entertainmentLearning,
    CategoryIconSection.home => t.categories.iconSections.home,
    CategoryIconSection.income => t.categories.iconSections.income,
  };
}