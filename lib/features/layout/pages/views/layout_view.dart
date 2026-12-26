import '../widgets/layout_body.dart';
import 'package:flutter/material.dart';
import '../../manager/layout_cubit.dart';
import '../../manager/layout_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../translations/generated/translations.g.dart';

class LayoutView extends StatelessWidget {
  const LayoutView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: const LayoutBody(), bottomNavigationBar: _Bottom());
  }
}

class _Bottom extends StatelessWidget {
  const _Bottom();

  @override
  Widget build(BuildContext context) {
    final t = context.t.layout;
    return BlocBuilder<LayoutCubit, LayoutStates>(
      builder: (context, state) {
        var cubit = LayoutCubit.get(context);
        return BottomNavigationBar(
          elevation: 1,
          currentIndex: cubit.currentIndex,
          onTap: (index) => cubit.changeBottomNavBarIndex(index),
          items: [
            _item(t.home, Icons.home_outlined, Icons.home_rounded),
            _item(
              t.categories,
              Icons.grid_view_outlined,
              Icons.grid_view_rounded,
            ),
            _item(
              t.transactions,
              Icons.receipt_long_outlined,
              Icons.receipt_long_rounded,
            ),
            _item(t.reports, Icons.bar_chart_outlined, Icons.bar_chart_rounded),
            _item(t.settings, Icons.tune_outlined, Icons.tune_rounded),
          ],
        );
      },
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
