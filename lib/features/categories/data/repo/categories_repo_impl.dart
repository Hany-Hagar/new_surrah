import 'categories_repo.dart';
import 'package:dartz/dartz.dart';
import '../models/category_model.dart';
import '../database/categories_data.dart';
import '../../../../core/failures/failure.dart';
import '../../../../core/failures/drift_failure.dart';

class CategoriesRepoImpl extends CategoriesRepo {
  final CategoriesData data;
  CategoriesRepoImpl({required this.data});

  @override
  Stream<List<CategoryModel>> watch() {
    return data.watchAllCategories();
  }

  @override
  Future<Either<Failure, void>> addDefault(
    List<CategoryModel> categories,
  ) async {
    try {
      await data.addDefaultCategories(categories);
      return const Right(null);
    } catch (e) {
      return Left(DriftFailure.handle(e));
    }
  }

  @override
  Future<Either<Failure, void>> add(CategoryModel category) async {
    try {
      await data.addCategory(category);
      return const Right(null);
    } catch (e) {
      return Left(DriftFailure.handle(e));
    }
  }

  @override
  Future<Either<Failure, void>> update(CategoryModel category) async {
    try {
      await data.editCategory(category);
      return const Right(null);
    } catch (e) {
      return Left(DriftFailure.handle(e));
    }
  }

  @override
  Future<Either<Failure, void>> delete(int id) async {
    try {
      await data.removeCategory(id);
      return const Right(null);
    } catch (e) {
      return Left(DriftFailure.handle(e));
    }
  }
}
