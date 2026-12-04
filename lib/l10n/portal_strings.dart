import 'package:flutter/widgets.dart';

class TextPair {
  const TextPair(this.en, this.ar);

  final String en;
  final String ar;

  String of(BuildContext context) => isArabic(context) ? ar : en;
}

bool isArabic(BuildContext context) =>
    Localizations.localeOf(context).languageCode == 'ar';

extension PortalLanguage on BuildContext {
  String tr(String en, String ar) => isArabic(this) ? ar : en;
}
