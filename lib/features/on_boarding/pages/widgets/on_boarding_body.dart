import 'on_boarding_card.dart';
import 'package:flutter/material.dart';
import '../../data/models/on_boarding_model.dart';

class OnBoardingBody extends StatelessWidget {
  final List<OnboardingModel> pages;
  final PageController controller;
  final ValueChanged<int> onChanged;
  const OnBoardingBody({
    super.key,
    required this.pages,
    required this.onChanged,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: controller,
      itemCount: pages.length,
      onPageChanged: onChanged,
      itemBuilder: (_, i) => OnBoardingCard(model: pages[i]),
    );
  }
}