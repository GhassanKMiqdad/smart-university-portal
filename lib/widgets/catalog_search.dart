import 'package:material_ui/material_ui.dart';

import '../l10n/portal_strings.dart';
import '../theme/portal_theme.dart';
import 'custom_button.dart';

class CatalogSearch extends StatelessWidget {
  const CatalogSearch({
    super.key,
    required this.controller,
    required this.label,
    required this.onChanged,
    required this.onClear,
  });

  final TextEditingController controller;
  final String label;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    onChanged: onChanged,
    textInputAction: TextInputAction.search,
    decoration: InputDecoration(
      hintText: label,
      prefixIcon: const Icon(Icons.search, color: mint),
      suffixIcon: controller.text.isEmpty
          ? null
          : IconButton(
              tooltip: context.tr('Clear search', 'مسح البحث'),
              onPressed: onClear,
              icon: const Icon(Icons.clear),
            ),
    ),
  );
}

class EmptyCatalog extends StatelessWidget {
  const EmptyCatalog({super.key, required this.onClear});

  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.search_off_rounded, color: mint, size: 36),
          const SizedBox(height: 8),
          Text(context.tr('No results found', 'لم يتم العثور على نتائج')),
          const SizedBox(height: 8),
          CustomButton(
            label: context.tr('Clear search', 'مسح البحث'),
            onPressed: onClear,
          ),
        ],
      ),
    ),
  );
}
