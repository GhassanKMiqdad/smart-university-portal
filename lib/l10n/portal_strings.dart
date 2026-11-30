import 'package:flutter/widgets.dart';

class TextPair {
  const TextPair(this.en, this.ar);

  final String en;
  final String ar;

  String of(BuildContext context) => isArabic(context) ? ar : en;

  bool matches(String query) =>
      normalize(en).contains(query) || normalize(ar).contains(query);

  static String normalize(String value) => value
      .trim()
      .toLowerCase()
      .replaceAll(RegExp(r'[ـً-ْٰ]'), '')
      .replaceAll(RegExp(r'[أإآ]'), 'ا')
      .replaceAll('ى', 'ي');
}

bool isArabic(BuildContext context) =>
    Localizations.localeOf(context).languageCode == 'ar';

extension PortalLanguage on BuildContext {
  String tr(String en, String ar) => isArabic(this) ? ar : en;
}
