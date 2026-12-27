import 'package:flutter/material.dart';
import 'package:mosaic_grid/mosaic_grid.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CustomList<T> extends StatelessWidget {
  final double gap;
  final List<T> items;
  final T? loadingItem;
  final Widget? header;
  final bool isLoading;
  final Widget? separator;
  final int skeletonCount;
  final EdgeInsets padding;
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
    required this.itemBuilder,
    this.columnSpans = const [24],
    this.padding = EdgeInsets.zero,
  });

  @override
  Widget build(BuildContext context) {
    final data = isLoading && loadingItem != null
        ? List<T>.filled(skeletonCount, loadingItem as T)
        : items;

    return Skeletonizer(
      enabled: isLoading,
      child: MosaicGrid.builder(
        rowGap: gap,
        columnGap: gap,
        header: header,
        shrinkWrap: true,
        padding: padding,
        itemCount: data.length,
        scrollController: controller,
        columns: const MosaicColumns.count(24),
        physics: physics ?? const AlwaysScrollableScrollPhysics(),
        layout: const MosaicLayout.rows(fit: MosaicRowFit.stretch),
        columnSpan: (index) => columnSpans[index % columnSpans.length],
        itemBuilder: (context, index) {
          final child = itemBuilder(data[index]);
          if (separator == null || index == data.length - 1) return child;
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [child, separator!],
          );
        },
      ),
    );
  }
}
