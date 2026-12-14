import 'package:flutter/material.dart';

class LayoutBody extends StatelessWidget {
  const LayoutBody({super.key});

  @override
  Widget build(BuildContext context) {
    return PageView(
      controller: PageController(),
      onPageChanged: (value) {},
      children: const [
        Placeholder(),
        Placeholder(),
        Placeholder(),
        Placeholder(),
        Placeholder(),
      ],
    );
  }
}
