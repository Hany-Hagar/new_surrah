import 'package:intl/intl.dart';
import '../../translations/generated/translations.g.dart';

extension NumberExtensions on Object {
  String get toDisplay {
    final locale = LocaleSettings.currentLocale.languageTag;
    final text = toString();
    if (this is num) {
      return _format(text, locale);
    }
    return text.replaceAllMapped(
      RegExp(r'\d+(?:\.\d+)?'),
      (match) => _format(match.group(0)!, locale),
    );
  }

  double get toStandardNumber =>
      double.tryParse(
        toString()
            .replaceAll('٫', '.')
            .replaceAll(RegExp(r'[٬,]'), '')
            .replaceAllMapped(RegExp(r'[٠-٩۰-۹]'), (m) {
              final c = m.group(0)!.codeUnitAt(0);
              return '${c >= 0x06F0 ? c - 0x06F0 : c - 0x0660}';
            }),
      ) ??
      0;
}

String _format(String value, String locale) {
  final number = num.tryParse(value);
  if (number == null) return value;

  final formatted = NumberFormat.decimalPattern(locale).format(number);

  if (!locale.startsWith('ar')) return formatted;

  return formatted.replaceAllMapped(
    RegExp(r'[0-9]'),
    (match) => String.fromCharCode(match.group(0)!.codeUnitAt(0) + 1584),
  );
}
