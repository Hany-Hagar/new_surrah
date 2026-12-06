import 'categories_states.dart';

import 'package:flutter/material.dart';

import '../../data/repo/categories_repo.dart';
import '../../data/models/category_model.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/enum/category_type.dart';

class CategoriesCubit extends Cubit<CategoriesStates> {
  final CategoriesRepo repo;
  CategoriesCubit({required this.repo}) : super(CategoriesInitial());

  List<CategoryModel> categories = [];

  // Watching categories
  void watchCategories() async {
    emit(CategoriesLoading());
    repo.watch().listen(
      (categories) {
        this.categories = categories;
        emit(CategoriesSuccess());
      },
      onError: (error) {
        emit(CategoriesFailure(message: error.toString()));
      },
    );
  }

  // Adding categories
  void addDefaultCategories(List<CategoryModel> categories) async {
    emit(AddDefaultCategoriesLoading());
    var result = await repo.addDefault(categories);
    result.fold(
      (failure) => emit(AddDefaultCategoriesFailure(message: failure.message)),
      (success) => emit(AddDefaultCategoriesSuccess()),
    );
  }

  // Managing category (add, update, delete)
  var id = 0;
  var icon = "";
  var color = "";
  var type = CategoryType.income;
  var name = TextEditingController();

  // Initialization Data
  void initData({required CategoryModel? category}) {
    if (category == null) return;
    id = category.id;
    type = category.type;
    icon = category.iconKey;
    color = category.colorKey;
    name.text = category.name ?? "";
  }

  // Initializing the category
  CategoryModel initCategory() {
    return CategoryModel(
      type: type,
      iconKey: icon,
      colorKey: color,
      systemKey: null,
      name: name.text,
    );
  }

  // Adding category
  void addCategory() async {
    emit(ManageCategoryLoading());
    var result = await repo.add(initCategory());
    result.fold(
      (failure) => emit(ManageCategoryFailure(message: failure.message)),
      (success) => emit(ManageCategorySuccess()),
    );
  }

  // Updating category
  void updateCategory() async {
    emit(ManageCategoryLoading());
    var result = await repo.update(initCategory());
    result.fold(
      (failure) => emit(ManageCategoryFailure(message: failure.message)),
      (success) => emit(ManageCategorySuccess()),
    );
  }

  // Deleting category
  void deleteCategory(int id) async {
    emit(ManageCategoryLoading());
    var result = await repo.delete(id);
    result.fold(
      (failure) => emit(ManageCategoryFailure(message: failure.message)),
      (success) => emit(ManageCategorySuccess()),
    );
  }
}
