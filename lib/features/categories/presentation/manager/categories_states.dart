abstract class CategoriesStates {}

class CategoriesInitial extends CategoriesStates {}

// Watching categories

class CategoriesLoading extends CategoriesStates {}

class CategoriesSuccess extends CategoriesStates {}

class CategoriesFailure extends CategoriesStates {
  final String message;
  CategoriesFailure({required this.message});
}

// Default categories

class UpdateDefaultCategories extends CategoriesStates {}

class DefaultCategoriesLoading extends CategoriesStates {}

class DefaultCategoriesSuccess extends CategoriesStates {}

class DefaultCategoriesFailure extends CategoriesStates {
  final String message;
  DefaultCategoriesFailure({required this.message});
}

// Managing category

class ChangeCategoryData extends CategoriesStates {}

class ManageCategoryLoading extends CategoriesStates {}

class ManageCategorySuccess extends CategoriesStates {}

class ManageCategoryFailure extends CategoriesStates {
  final String message;
  ManageCategoryFailure({required this.message});
}
