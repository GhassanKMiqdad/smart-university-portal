import '../l10n/portal_strings.dart';

enum ProjectCategory {
  mobile(TextPair('Mobile', 'جوال')),
  web(TextPair('Web', 'ويب')),
  ai(TextPair('AI', 'ذكاء اصطناعي')),
  data(TextPair('Data', 'بيانات')),
  others(TextPair('Others', 'أخرى'));

  const ProjectCategory(this.label);

  final TextPair label;
}

class CatalogItem {
  const CatalogItem(
    this.id,
    this.title,
    this.description,
    this.detail, {
    this.category,
    this.tags = const [],
  });

  final String id;
  final TextPair title;
  final TextPair description;
  final TextPair detail;
  final ProjectCategory? category;
  final List<String> tags;

  bool matches(String query) =>
      title.matches(query) || description.matches(query);
}
