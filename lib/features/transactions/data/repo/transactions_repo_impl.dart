import 'transactions_repo.dart';
import 'package:dartz/dartz.dart';
import '../models/trnsactions_model.dart';
import '../database/transactions_data.dart';
import '../../../../core/failures/failure.dart';
import '../../../../core/failures/drift_failure.dart';

class TransactionsRepoImpl extends TransactionsRepo {
  final TransactionsData data;
  TransactionsRepoImpl({required this.data});

  @override
  Stream<List<TransactionModel>> watch({int? limit}) {
    return data.watch();
  }

  @override
  Future<Either<Failure, void>> add(TransactionModel transaction) async {
    try {
      await data.add(transaction);
      return const Right(null);
    } catch (e) {
      return Left(DriftFailure.handle(e));
    }
  }

  @override
  Future<Either<Failure, void>> update(TransactionModel transaction) async {
    try {
      await data.edit(transaction);
      return const Right(null);
    } catch (e) {
      return Left(DriftFailure.handle(e));
    }
  }

  @override
  Future<Either<Failure, void>> delete(int id) async {
    try {
      await data.remove(id);
      return const Right(null);
    } catch (e) {
      return Left(DriftFailure.handle(e));
    }
  }
}
