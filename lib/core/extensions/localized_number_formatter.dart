import 'package:flutter/services.dart';

import '../../translations/generated/translations.g.dart';

class LocalizedNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final isArabic = LocaleSettings.currentLocale.languageTag.startsWith('ar');

    final text = newValue.text
        .replaceAll('٫', '.')
        .replaceAllMapped(
          RegExp(r'[٠-٩]'),
          (match) => (match.group(0)!.codeUnitAt(0) - 0x0660).toString(),
        )
        .replaceAllMapped(RegExp(r'[0-9]'), (match) {
          final digit = match.group(0)!;
          return isArabic
              ? String.fromCharCode(digit.codeUnitAt(0) + 1584)
              : digit;
        });

    final decimalCount = '.'.allMatches(text).length;

    if (decimalCount > 1 ||
        !RegExp(r'^[٠-٩0-9]*\.?[٠-٩0-9]*$').hasMatch(text)) {
      return oldValue;
    }

    final displayed = isArabic ? text.replaceAll('.', '٫') : text;

    return newValue.copyWith(
      text: displayed,
      selection: TextSelection.collapsed(offset: displayed.length),
    );
  }
}

extension LocalizedNumberInput on String {
  double? get parsedLocalizedNumber {
    final normalized = replaceAll('٫', '.').replaceAllMapped(
      RegExp(r'[٠-٩]'),
      (match) => (match.group(0)!.codeUnitAt(0) - 0x0660).toString(),
    );
    return double.tryParse(normalized);
  }
}
