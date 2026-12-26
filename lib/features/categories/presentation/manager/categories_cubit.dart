import 'dart:developer';
import 'categories_states.dart';
import 'package:flutter/material.dart';
import '../../../../core/enum/type.dart';
import '../../data/repo/categories_repo.dart';
import '../../data/models/category_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/enum/category_color.dart';
import '../../data/database/categories_icons.dart';
import '../../data/database/categories_colors.dart';
import '../../../../core/extensions/category_extensions.dart';

class CategoriesCubit extends Cubit<CategoriesStates> {
  final CategoriesRepo repo;
  CategoriesCubit({required this.repo}) : super(CategoriesInitial());
  static CategoriesCubit get(BuildContext context) => BlocProvider.of(context);

  List<CategoryModel> categories = [];
  List<CategoryModel> selectedDefault = [];
  List<CategoryModel> incomeCategories = [];
  List<CategoryModel> expenseCategories = [];

  // Watching categories
  void watchCategories() async {
    emit(CategoriesLoading());
    repo.watch().listen(
      (data) {
        categories = data;
        incomeCategories = data.ofType(Type.income);
        expenseCategories = data.ofType(Type.expense);
        log("Income Length:${incomeCategories.length}");
        log("Expanse Length:${expenseCategories.length}");
        emit(CategoriesSuccess());
      },
      onError: (error) {
        emit(CategoriesFailure(message: error.toString()));
      },
    );
  }

  // Default categories
  void toggleDefault(CategoryModel category) async {
    if (selectedDefault.contains(category)) {
      selectedDefault.remove(category);
    } else {
      selectedDefault.add(category);
    }
    emit(UpdateDefaultCategories());
  }

  void addDefaultCategories() async {
    emit(DefaultCategoriesLoading());
    var result = await repo.addDefault(selectedDefault);
    result.fold(
      (failure) => emit(DefaultCategoriesFailure(message: failure.message)),
      (success) => emit(DefaultCategoriesSuccess()),
    );
  }

  // Managing category (add, update, delete)
  var id = 0;
  var type = Type.income;
  var name = TextEditingController();
  var formKey = GlobalKey<FormState>();
  var icon = CategoriesIcons.keys.first;
  final iconsController = ScrollController();
  var color = CategoryColors.data.values.first;

  // Initialization Data
  void initData({CategoryModel? category}) {
    if (category == null) {
      id = 0;
      name.text = "";
      type = Type.income;
      icon = CategoriesIcons.keys.first;
      color = CategoryColors.data.values.first;
      return;
    }
    id = category.id;
    type = category.type;
    icon = category.iconKey;
    name.text = category.name ?? "";
    color = category.colorKey.toColor();
  }

  // Initializing the category
  CategoryModel initCategory() {
    return CategoryModel(
      type: type,
      iconKey: icon,
      systemKey: null,
      name: name.text,
      colorKey: color.key,
    );
  }

  // Change category name
  void changeCategoryName(String? name) {
    this.name.text = name ?? "";
    emit(ChangeCategoryData());
  }

  // Change category type
  void changeCategoryType(Type type) {
    this.type = type;
    emit(ChangeCategoryData());
  }

  // Change category icon
  void changeCategoryIcon(String icon) {
    this.icon = icon;
    emit(ChangeCategoryData());
  }

  // Change category color
  void changeCategoryColor(CategoryColor color) {
    this.color = color;
    emit(ChangeCategoryData());
  }

  // Adding category
  void addCategory() async {
    if (!formKey.currentState!.validate()) return;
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
