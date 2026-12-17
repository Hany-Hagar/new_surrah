import '../../const/app_design.dart';
import 'package:flutter/material.dart';

class BottomSheetService {
  static Future<T?> show<T>(BuildContext context, {required Widget content}) {
    return showModalBottomSheet<T>(
      context: context,
      showDragHandle: true,
      clipBehavior: Clip.antiAlias,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDesign.rCardMd),
        ),
      ),
      builder: (_) => content,
    );
  }
}
