import 'package:flutter/material.dart';

import '../widgets/setup_body.dart';
import '../widgets/setup_header.dart';
import '../../../const/app_design.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../translations/generated/translations.g.dart';

class SetupView extends StatefulWidget {
  const SetupView({super.key});

  @override
  State<SetupView> createState() => _SetupViewState();
}

class _SetupViewState extends State<SetupView> {
  int _current = 0;
  static const _total = 4;
  final _controller = PageController();
  bool get _isLast => _current == _total - 1;

  void _finish() {}

  void _next() {
    if (_isLast) return _finish();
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
    return Scaffold(
      body: Column(
        children: [
          SetupHeader(
            total: _total,
            onSkip: _next,
            controller: _controller,
            showSkip: _current == 0,
          ),
          Expanded(
            child: SetupBody(
              controller: _controller,
              onChanged: (i) => setState(() => _current = i),
            ),
          ),
          _Button(isLast: _isLast, onPressed: _next),
        ],
      ),
    );
  }
}

class _Button extends StatelessWidget {
  final bool isLast;
  final VoidCallback onPressed;
  const _Button({required this.isLast, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final s = context.t.core;
    return Padding(
      padding: EdgeInsets.all(AppDesign.sScreenH),
      child: CustomButton(isLast ? s.getStarted : s.next, onPressed: onPressed),
    );
  }
}
