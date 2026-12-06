import '../models/category_model.dart';
import '../../../../core/services/drift_service.dart';

class CategoriesData {
  final DriftService service;
  CategoriesData({required this.service});

  // Watch all categories
  Stream<List<CategoryModel>> watchAllCategories() {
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
  Future<void> addCategory(CategoryModel category) async {
    await service.add(service.categories, category.toInsert());
  }

  // Edit Category
  Future<void> editCategory(CategoryModel category) async {
    await service.edit(service.categories, category.toInsert());
  }

  // Remove Category
  Future<void> removeCategory(int id) async {
    await service.remove(service.categories, id);
  }
}
