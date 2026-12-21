import '../models/category_model.dart';
import '../../../../core/services/drift_service.dart';

class CategoriesData {
  final DriftService service;
  CategoriesData({required this.service});

  // Watch all categories
  Stream<List<CategoryModel>> watch() {
    return service
        .watchAll(service.categories)
        .map((rows) => rows.map((row) => CategoryModel.fromRow(row)).toList());
  }

  // Add Default Categories
  Future<void> addDefaultCategories(List<CategoryModel> categories) async {
    for (var category in categories) {
      await service.add(service.categories, category.toInsert());
    }
  }

  // Add Category
  Future<void> add(CategoryModel category) async {
    await service.add(service.categories, category.toInsert());
  }

  // Edit Category
  Future<void> edit(CategoryModel category) async {
    await service.edit(service.categories, category.toUpdate());
  }

  // Remove Category
  Future<void> remove(int id) async {
    await service.remove(service.categories, id);
  }
}
