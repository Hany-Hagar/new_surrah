import 'package:flutter/material.dart';
import '../widgets/on_boarding_body.dart';
import '../widgets/on_boarding_footer.dart';
import '../widgets/on_boarding_header.dart';
import '../../data/database/on_boarding_data.dart';
import '../../../../translations/generated/translations.g.dart';

class OnBoardingView extends StatefulWidget {
  const OnBoardingView({super.key});

  @override
  State<OnBoardingView> createState() => _OnBoardingViewState();
}

class _OnBoardingViewState extends State<OnBoardingView> {
  final _controller = PageController();
  int _current = 0;

  void _finish() {}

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
      body: SafeArea(
        child: Column(
          children: [
            OnBoardingHeader(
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
      ),
    );
  }
}