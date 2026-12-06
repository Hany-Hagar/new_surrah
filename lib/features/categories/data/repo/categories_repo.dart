import 'package:dartz/dartz.dart';

import '../models/category_model.dart';
import '../../../../core/failures/failure.dart';

abstract class CategoriesRepo {
  Stream<List<CategoryModel>> watch();

  Future<Either<Failure, void>> addDefault(List<CategoryModel> categories);

  Future<Either<Failure, void>> add(CategoryModel category);

  Future<Either<Failure, void>> update(CategoryModel category);

  Future<Either<Failure, void>> delete(int id);
}
