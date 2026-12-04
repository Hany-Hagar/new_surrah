import '../widgets/splash_body.dart';
import 'package:flutter/material.dart';
import '../../../../core/services/navigation_service.dart';
import '../../on_boarding/pages/views/on_boarding_view.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  Future<void> _onFinished(BuildContext context) async {
    await Future.delayed(const Duration(milliseconds: 300));
    if (!context.mounted) return;
    AppNavigator.pushReplacement(context, const OnBoardingView());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SplashBody(onFinished: () => _onFinished(context)));
  }
}