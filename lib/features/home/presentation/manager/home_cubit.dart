import 'home_states.dart';
import 'package:flutter/material.dart';
import '../../data/repo/home_repo.dart';
import '../../data/models/home_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<HomeStates> {
  final HomeRepo repo;
  HomeCubit({required this.repo}) : super(HomeInitial());
  static HomeCubit get(BuildContext context) => BlocProvider.of(context);

  HomeModel data = HomeModel.dummy();

  // Watching home data
  void watch(DateTime now) async {
    emit(HomeLoading());
    repo
        .watch(now)
        .listen(
          (data) {
            data.fold(
              (failure) => emit(HomeFailure(message: failure.message)),
              (model) {
                this.data = model;
                emit(HomeSuccess());
              },
            );
          },
          onError: (error) {
            emit(HomeFailure(message: error.toString()));
          },
        );
  }
}
