import 'package:dartz/dartz.dart';
import '../models/trnsactions_model.dart';
import '../../../../core/failures/failure.dart';

abstract class TransactionsRepo {
  Stream<List<TransactionModel>> watch({int? limit});

  Future<Either<Failure, void>> add(TransactionModel transaction);

  Future<Either<Failure, void>> update(TransactionModel transaction);

  Future<Either<Failure, void>> delete(int id);
}
