import 'package:material_ui/material_ui.dart';

import '../data/catalog.dart';
import '../l10n/portal_strings.dart';
import '../models/catalog_item.dart';
import 'catalog_detail.dart';

Future<void> showPortalSearch(BuildContext context) async {
  final result = await showDialog<(CatalogItem, CatalogKind)>(
    context: context,
    builder: (_) => const PortalSearchDialog(),
  );
  if (result != null && context.mounted) {
    await showCatalogDetail(context, result.$1, result.$2);
  }
}

class PortalSearchDialog extends StatefulWidget {
  const PortalSearchDialog({super.key});

  @override
  State<PortalSearchDialog> createState() => _PortalSearchDialogState();
}

class _PortalSearchDialogState extends State<PortalSearchDialog> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final matches = [
      for (final (items, kind) in [
        (services, CatalogKind.service),
        (technologies, CatalogKind.technology),
        (projects, CatalogKind.project),
      ])
        for (final item in items)
          if (_query.isNotEmpty && item.matches(_query)) (item, kind),
    ];
    return AlertDialog(
      title: Text(context.tr('Search portal', 'البحث في البوابة')),
      content: SizedBox(
        width: 380,
        height: 280,
        child: Column(
          children: [
            TextField(
              autofocus: true,
              onChanged: (value) =>
                  setState(() => _query = TextPair.normalize(value)),
              decoration: InputDecoration(
                hintText: context.tr(
                  'Services, technologies, projects',
                  'الخدمات، التقنيات، المشاريع',
                ),
                prefixIcon: const Icon(Icons.search),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: matches.isEmpty
                  ? Center(
                      child: Text(
                        _query.isEmpty
                            ? context.tr(
                                'Enter a search term',
                                'أدخل عبارة البحث',
                              )
                            : context.tr(
                                'No results found',
                                'لم يتم العثور على نتائج',
                              ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: matches.length,
                      itemBuilder: (context, index) {
                        final (item, kind) = matches[index];
                        return ListTile(
                          title: Text(item.title.of(context)),
                          onTap: () => Navigator.pop(context, (item, kind)),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(context.tr('Close', 'إغلاق')),
        ),
      ],
    );
  }
}
