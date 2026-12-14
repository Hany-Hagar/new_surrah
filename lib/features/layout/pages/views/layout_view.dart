import '../widgets/layout_body.dart';
import 'package:flutter/material.dart';
import '../../../../translations/generated/translations.g.dart';

class LayoutView extends StatelessWidget {
  const LayoutView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const LayoutBody(),
      bottomNavigationBar: _Bottom(index: 0, onTap: (value) {}),
    );
  }
}

class _Bottom extends StatelessWidget {
  final int index;
  final ValueChanged<int> onTap;
  const _Bottom({required this.index, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final t = context.t.layout;

    return BottomNavigationBar(
      currentIndex: index,
      onTap: onTap,
      items: [
        _item(t.home, Icons.home_outlined, Icons.home_rounded),
        _item(t.categories, Icons.grid_view_outlined, Icons.grid_view_rounded),
        _item(
          t.transactions,
          Icons.receipt_long_outlined,
          Icons.receipt_long_rounded,
        ),
        _item(t.reports, Icons.bar_chart_outlined, Icons.bar_chart_rounded),
        _item(t.settings, Icons.tune_outlined, Icons.tune_rounded),
      ],
    );
  }

  BottomNavigationBarItem _item(String label, IconData icon, IconData active) {
    return BottomNavigationBarItem(
      label: label,
      icon: Icon(icon),
      activeIcon: Icon(active),
    );
  }
}
