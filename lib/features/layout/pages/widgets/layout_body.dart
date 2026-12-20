import 'package:flutter/material.dart';
import '../../../categories/presentation/pages/views/categories_view.dart';
import '../../manager/layout_cubit.dart';
import '../../manager/layout_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../settings/presentation/pages/views/settings_view.dart';



class LayoutBody extends StatelessWidget {
  const LayoutBody({super.key});

  @override
  Widget build(BuildContext context) {

    return BlocBuilder<LayoutCubit, LayoutStates>(
      builder: (context, state) {
        var cubit = LayoutCubit.get(context);
        return PageView(
          controller: cubit.pageController,
          onPageChanged: cubit.updateCurrentIndex,
          children: const [
            Placeholder(),
            CategoriesView(),
            Placeholder(),
            Placeholder(),
            SettingsView(),
          ],
        );
      },
    );
  }
}
