import '../../const/app_design.dart';
import 'package:flutter/material.dart';
import 'package:mosaic_grid/mosaic_grid.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomList<T> extends StatelessWidget {
  final double gap;
  final List<T> items;
  final T? loadingItem;
  final Widget? header;
  final bool isLoading;
  final Widget? separator;
  final int skeletonCount;
  final EdgeInsets padding;
  final bool useScrollbar;
  final List<int> columnSpans;
  final ScrollPhysics? physics;
  final ScrollController? controller;
  final Widget Function(T item) itemBuilder;

  const CustomList({
    super.key,
    this.header,
    this.physics,
    this.gap = 0,
    this.separator,
    this.controller,
    this.loadingItem,
    required this.items,
    this.isLoading = false,
    this.skeletonCount = 6,
    this.useScrollbar = false,
    required this.itemBuilder,
    this.columnSpans = const [24],
    this.padding = EdgeInsets.zero,
  });

  @override
  Widget build(BuildContext context) {
    final list = _List<T>(list: this);
    if (!useScrollbar) return list;
    return _Scroll(physics: physics, controller: controller, child: list);
  }
}

class _Scroll extends StatelessWidget {
  final Widget child;
  final ScrollPhysics? physics;
  final ScrollController? controller;
  const _Scroll({required this.child, this.controller, this.physics});

  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      thickness: 4.w,
      controller: controller,
      radius: Radius.circular(4.r),
      thumbVisibility: controller != null,
      child: ScrollConfiguration(
        behavior: ScrollConfiguration.of(context).copyWith(scrollbars: false),
        child: SingleChildScrollView(
          physics: physics,
          controller: controller,
          padding: EdgeInsetsDirectional.only(end: AppDesign.sCardPad),
          child: child,
        ),
      ),
    );
  }
}

class _List<T> extends StatelessWidget {
  final CustomList<T> list;
  const _List({required this.list});

  @override
  Widget build(BuildContext context) {
    final data = list.isLoading && list.loadingItem != null
        ? List<T>.filled(list.skeletonCount, list.loadingItem as T)
        : list.items;

    return Skeletonizer(
      enabled: list.isLoading,
      child: MosaicGrid.builder(
        rowGap: list.gap,
        shrinkWrap: true,
        columnGap: list.gap,
        header: list.header,
        padding: list.padding,
        itemCount: data.length,
        columns: const MosaicColumns.count(24),
        scrollController: list.useScrollbar ? null : list.controller,
        layout: const MosaicLayout.rows(fit: MosaicRowFit.stretch),
        columnSpan: (index) =>
            list.columnSpans[index % list.columnSpans.length],
        physics: list.useScrollbar
            ? const NeverScrollableScrollPhysics()
            : list.physics ?? const AlwaysScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          final child = list.itemBuilder(data[index]);
          if (list.separator == null || index == data.length - 1) return child;
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [child, list.separator!],
          );
        },
      ),
    );
  }
}
