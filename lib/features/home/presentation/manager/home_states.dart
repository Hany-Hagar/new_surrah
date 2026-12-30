sealed class HomeStates {}

class HomeInitial extends HomeStates {}

class HomeLoading extends HomeStates {}

class HomeSuccess extends HomeStates {}

class HomeFailure extends HomeStates {
  final String message;
  HomeFailure({required this.message});
}
