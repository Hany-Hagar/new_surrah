import 'package:flutter/material.dart';

enum TextKind { display, figure, title, subtitle, body, label, caption, tiny }

class CustomText extends StatelessWidget {
  const CustomText(
    this.text, {
    super.key,
    this.color,
    this.opacity,
    this.maxLines,
    this.textAlign,
    this.kind = TextKind.body,
  });

  final String text;
  final TextKind kind;
  final Color? color;
  final double? opacity;
  final int? maxLines;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final tt = t.textTheme;

    var style = switch (kind) {
      TextKind.display => tt.headlineMedium!,
      TextKind.figure => tt.headlineSmall!.copyWith(
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
      TextKind.title => tt.titleLarge!,
      TextKind.subtitle => tt.titleSmall!,
      TextKind.body => tt.bodyMedium!,
      TextKind.label => tt.labelLarge!,
      TextKind.caption => tt.labelMedium!,
      TextKind.tiny => tt.labelSmall!,
    };

    if (color != null || opacity != null) {
      style = style.copyWith(
        color: (color ?? style.color)?.withValues(alpha: opacity ?? 1),
      );
    }

    return Text(
      text,
      style: style,
      maxLines: maxLines,
      textAlign: textAlign,
      overflow: maxLines != null ? TextOverflow.ellipsis : null,
    );
  }
}
