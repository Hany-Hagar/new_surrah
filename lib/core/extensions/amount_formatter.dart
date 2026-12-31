import 'package:flutter/services.dart';
import '../../translations/generated/translations.g.dart';

String _toEnglish(String value) => value
    .replaceAll(RegExp('[,٬]'), '')
    .replaceAll('٫', '.')
    .replaceAllMapped(RegExp('[٠-٩۰-۹]'), (m) => '${m[0]!.codeUnitAt(0) % 16}');

String _localize(String value) {
  final parts = value.split('.');
  parts[0] = parts[0].replaceAll(RegExp(r'\B(?=(\d{3})+$)'), ',');
  final text = parts.join('.');

  if (!LocaleSettings.currentLocale.languageTag.startsWith('ar')) return text;

  return text
      .replaceAll(',', '٬')
      .replaceAll('.', '٫')
      .replaceAllMapped(
        RegExp('[0-9]'),
        (m) => String.fromCharCode(0x660 + int.parse(m[0]!)),
      );
}

class LocalizedNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final input = newValue.text;
    final end = newValue.selection.end < 0
        ? input.length
        : newValue.selection.end;

    final typedSeparator =
        input.length == oldValue.text.length + 1 &&
        end > 0 &&
        ',٬،'.contains(input[end - 1]);

    final raw = _toEnglish(input).replaceFirst(RegExp(r'^0+(?=\d)'), '');
    if (typedSeparator ||
        !RegExp(r'^\d*\.?\d{0,2}$').hasMatch(raw) ||
        (double.tryParse(raw) ?? 0) > 1000000000) {
      return oldValue;
    }

    final text = _localize(raw);
    var after = _toEnglish(input.substring(end)).length;
    var offset = text.length;
    while (after > 0 && offset > 0) {
      offset--;
      if (!',٬'.contains(text[offset])) after--;
    }

    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: offset),
    );
  }
}

extension AmountString on String {
  double? get parsedLocalizedNumber =>
      double.tryParse(_toEnglish(trim()).replaceFirst(RegExp(r'\.$'), ''));
}

extension AmountNum on num {
  String toLocalizedString({int decimals = 2, bool trim = true}) {
    var value = toStringAsFixed(decimals);
    if (trim && value.contains('.')) {
      value = value.replaceFirst(RegExp(r'\.?0+$'), '');
    }
    return _localize(value);
  }
}
