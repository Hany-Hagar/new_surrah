abstract class CategoriesStates {}

class CategoriesInitial extends CategoriesStates {}

// Watching categories
class CategoriesLoading extends CategoriesStates {}

class CategoriesSuccess extends CategoriesStates {}

class CategoriesFailure extends CategoriesStates {
  final String message;
  CategoriesFailure({required this.message});
}

// Adding default categories
class AddDefaultCategoriesLoading extends CategoriesStates {}

class AddDefaultCategoriesSuccess extends CategoriesStates {}

class AddDefaultCategoriesFailure extends CategoriesStates {
  final String message;
  AddDefaultCategoriesFailure({required this.message});
}

// Managing category

class ChangeCategoryData extends CategoriesStates {}

class ManageCategoryLoading extends CategoriesStates {}

class ManageCategorySuccess extends CategoriesStates {}

class ManageCategoryFailure extends CategoriesStates {
  final String message;
  ManageCategoryFailure({required this.message});
}


