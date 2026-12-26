import 'package:flutter/material.dart';

class CustomAddButton extends StatelessWidget {
  const new({super.key, required this.onPressed, this.tooltip});

  final VoidCallback onPressed;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      heroTag: null,
      tooltip: tooltip,
      onPressed: onPressed,
      child: const Icon(Icons.add_rounded),
    );
  }
}
