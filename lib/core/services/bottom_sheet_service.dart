
import '../../const/app_design.dart';
import 'package:flutter/material.dart';

class BottomSheetService {
  static Future<T?> show<T>(
    BuildContext context, {
    required Widget content,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      clipBehavior: Clip.antiAlias,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDesign.rCardMd),
        ),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsetsDirectional.fromSTEB(
            AppDesign.sCardPad,
            AppDesign.sGapS,
            AppDesign.sCardPad,
            MediaQuery.viewInsetsOf(context).bottom + AppDesign.sCardPad,
          ),
          child: SingleChildScrollView(
            child: content,
          ),
        );
      },
    );
  }
}
