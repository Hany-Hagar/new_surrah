import 'package:flutter/material.dart';

import '../../../../const/app_design.dart';
import '../widgets/on_boarding_body.dart';
import '../widgets/on_boarding_footer.dart';
import '../../../setup/views/setup_view.dart';
import '../../data/database/on_boarding_data.dart';
import '../../../../core/widgets/custom_skip.dart';
import '../../../../core/widgets/custom_stepper.dart';
import '../../../../core/services/navigation_service.dart';
import '../../../../translations/generated/translations.g.dart';

class OnBoardingView extends StatefulWidget {
  const OnBoardingView({super.key});

  @override
  State<OnBoardingView> createState() => _OnBoardingViewState();
}

class _OnBoardingViewState extends State<OnBoardingView> {
  final _controller = PageController();
  int _current = 0;

  void _finish() {
    NavTo.pushReplacement(context, SetupView());
  }

  void _next(int last) {
    if (_current == last) return _finish();
    _controller.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pages = buildOnboardingData(context.t);
    final last = pages.length - 1;

    return Scaffold(
      body: Column(
        children: [
          _Header(
            onSkip: _finish,
            controller: _controller,
            count: pages.length,
            showSkip: _current != last,
          ),
          Expanded(
            child: OnBoardingBody(
              pages: pages,
              controller: _controller,
              onChanged: (i) => setState(() => _current = i),
            ),
          ),
          OnBoardingFooter(
            isLast: _current == last,
            onPressed: () => _next(last),
            note: pages[_current].note,
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final int count;
  final bool showSkip;
  final VoidCallback onSkip;
  final PageController controller;
  const _Header({
    required this.count,
    required this.showSkip,
    required this.onSkip,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppDesign.barPadding(context),
      child: Row(
        spacing: AppDesign.sScreenH,
        children: [
          Expanded(
            child: CustomStepper(controller: controller, count: count),
          ),
          if (showSkip) CustomSkip(onTap: onSkip),
        ],
      ),
    );
  }
}
