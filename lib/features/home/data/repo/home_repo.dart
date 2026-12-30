import 'package:dartz/dartz.dart';
import '../models/home_model.dart';
import '../../../../core/failures/failure.dart';

abstract class HomeRepo {
  Stream<Either<Failure, HomeModel>> watch(DateTime now);
}
