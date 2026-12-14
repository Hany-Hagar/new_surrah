import '../widgets/splash_body.dart';

import 'package:flutter/material.dart';

import '../../layout/pages/views/layout_view.dart';
import '../../../core/services/service_locator.dart';
import '../../../../core/services/navigation_service.dart';
import '../../on_boarding/pages/views/on_boarding_view.dart';
import '../../settings/presentation/manager/settings_cubit.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  Future<void> _onFinished(BuildContext context) async {
    await Future.delayed(const Duration(milliseconds: 300));
    if (!context.mounted) return;
    var isFirstTime = getIt<SettingsCubit>().state.isFirstTime;
    if (isFirstTime) {
      NavTo.pushReplacement(context, const OnBoardingView());
      return;
    } else {
      NavTo.pushReplacement(context, const LayoutView());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SplashBody(onFinished: () => _onFinished(context)));
  }
}
