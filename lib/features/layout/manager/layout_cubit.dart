import 'layout_states.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LayoutCubit extends Cubit<LayoutStates> {
  LayoutCubit() : super(LayoutInitialState());
  static LayoutCubit get(BuildContext context) => BlocProvider.of(context);

  int currentIndex = 0;
  var pageController = PageController(initialPage: 0);

  void changeBottomNavBarIndex(int index) {
    if (index == currentIndex) return;
    final bool isFarJump = (index - currentIndex).abs() > 1;
    currentIndex = index;
    if (isFarJump) {
      pageController.jumpToPage(index);
    } else {
      pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
    emit(ChangePageState());
  }

  void updateCurrentIndex(int index) {
    if (index == currentIndex) return;
    currentIndex = index;
    emit(ChangePageState());
  }
}
