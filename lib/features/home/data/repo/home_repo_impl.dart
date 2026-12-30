import 'dart:async';
import 'home_repo.dart';
import 'package:dartz/dartz.dart';
import '../models/home_model.dart';
import '../database/home_data.dart';
import '../../../../core/failures/failure.dart';
import '../../../../core/failures/drift_failure.dart';

class HomeRepoImpl extends HomeRepo {
  final HomeData data;
  HomeRepoImpl({required this.data});

  @override
  Stream<Either<Failure, HomeModel>> watch(DateTime now) {
    return data
        .watch(now)
        .transform(
          StreamTransformer<HomeModel, Either<Failure, HomeModel>>.fromHandlers(
            handleData: (model, sink) => sink.add(Right(model)),
            handleError: (e, _, sink) => sink.add(Left(DriftFailure.handle(e))),
          ),
        );
  }
}
