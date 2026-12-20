import 'package:material_ui/material_ui.dart';

final _anyDigit = RegExp(r'[0-9٠-٩]+');

extension DigitText on String {
  String toArabicDigits() => replaceAllMapped(
    RegExp(r'[0-9]'),
    (m) => String.fromCharCode(0x0660 + int.parse(m[0]!)),
  );

  String toWesternDigits() => replaceAllMapped(
    RegExp(r'[٠-٩]'),
    (m) => (m[0]!.codeUnitAt(0) - 0x0660).toString(),
  );

  TextSpan toSpan({
    required TextStyle base,
    required TextStyle digits,
    bool arabicDigits = true,
  }) {
    final text = arabicDigits ? toArabicDigits() : toWesternDigits();
    final parts = <InlineSpan>[];
    var last = 0;
    for (final m in _anyDigit.allMatches(text)) {
      if (m.start > last) {
        parts.add(TextSpan(text: text.substring(last, m.start)));
      }
      parts.add(TextSpan(text: m[0], style: digits));
      last = m.end;
    }
    if (last < text.length) parts.add(TextSpan(text: text.substring(last)));
    return TextSpan(style: base, children: parts);
  }

  TextSpan toTitleSpan({
    required TextStyle style,
    required Color accent,
    bool arabicDigits = true,
  }) => toSpan(
    base: style,
    digits: TextStyle(color: accent),
    arabicDigits: arabicDigits,
  );
}
