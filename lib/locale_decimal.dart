import 'package:intl/intl.dart';

/// Returns the decimal separator (`.` or `,`) of [localeName] from the intl
/// number symbols, falling back to the language and then to `.`.
String decimalSeparatorFor(String localeName) {
  final verified = Intl.verifiedLocale(
    localeName,
    NumberFormat.localeExists,
    onFailure: (_) => 'en',
  );
  final separator = NumberFormat.decimalPattern(verified).symbols.DECIMAL_SEP;
  return separator == ',' ? ',' : '.';
}

/// Converts Arabic-Indic, Eastern Arabic-Indic and Devanagari digits to ASCII
/// and the Arabic decimal separator `٫` to `.`.
String normalizeDigits(String text) {
  final buffer = StringBuffer();
  for (final rune in text.runes) {
    if (rune >= 0x0660 && rune <= 0x0669) {
      buffer.writeCharCode(0x30 + rune - 0x0660);
    } else if (rune >= 0x06F0 && rune <= 0x06F9) {
      buffer.writeCharCode(0x30 + rune - 0x06F0);
    } else if (rune >= 0x0966 && rune <= 0x096F) {
      buffer.writeCharCode(0x30 + rune - 0x0966);
    } else if (rune == 0x066B) {
      buffer.write('.');
    } else {
      buffer.writeCharCode(rune);
    }
  }
  return buffer.toString();
}

/// Rewrites a decimal typed in a locale whose decimal separator is
/// [decimalSeparator] with ASCII digits and `.` as the only decimal point.
///
/// A thousands separator is never read as a decimal point and never stripped:
/// input mixing `,` and `.`, using the other separator in a thousands-group
/// shape (`1,000` for a `.` locale, `1.000` for a `,` locale) or containing
/// spaces (including no-break spaces) returns `null`. The locale's own
/// separator is always accepted (`8,5` in German), and the other one is read
/// as a decimal point only when it cannot be a thousands group (`0.5`).
String? normalizeDecimalInput(String text, {String decimalSeparator = '.'}) {
  final normalized = normalizeDigits(text.trim());
  if (normalized.contains(RegExp(r'\s'))) return null;
  if (normalized.contains(',') && normalized.contains('.')) return null;
  final foreign = decimalSeparator == ',' ? '.' : ',';
  final grouping = RegExp(
    '^[+-]?[1-9][0-9]{0,2}(${RegExp.escape(foreign)}[0-9]{3})+\$',
  );
  if (grouping.hasMatch(normalized)) return null;
  return normalized.replaceAll(',', '.');
}
