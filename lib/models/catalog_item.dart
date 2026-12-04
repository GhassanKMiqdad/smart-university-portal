import '../l10n/portal_strings.dart';

class CatalogItem {
  const CatalogItem(this.id, this.title, this.description, [this.detail]);

  final String id;
  final TextPair title;
  final TextPair description;
  final TextPair? detail;
}
