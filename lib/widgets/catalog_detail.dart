import 'package:material_ui/material_ui.dart';

import '../l10n/portal_strings.dart';
import '../models/catalog_item.dart';
import '../theme/portal_theme.dart';
import 'portal_art.dart';

enum CatalogKind { service, technology, project }

String tagLabel(BuildContext context, String tag) => switch (tag) {
  'Flutter' => context.tr(tag, 'فلاتر'),
  'Dart' => context.tr(tag, 'دارت'),
  'Java' => context.tr(tag, 'جافا'),
  'Python' => context.tr(tag, 'بايثون'),
  'JavaScript' => context.tr(tag, 'جافاسكربت'),
  'AI' => context.tr(tag, 'ذكاء اصطناعي'),
  'UX' => context.tr(tag, 'تجربة المستخدم'),
  _ => tag,
};

Future<void> showCatalogDetail(
  BuildContext context,
  CatalogItem item,
  CatalogKind kind,
) {
  final reduce = MediaQuery.disableAnimationsOf(context);
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: const Color(0xbf001b17),
    transitionDuration: reduce
        ? Duration.zero
        : const Duration(milliseconds: 430),
    pageBuilder: (context, _, _) => AlertDialog(
      icon: PortalArt(item.id, size: 138),
      title: Text(item.title.of(context)),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(item.detail.of(context)),
            if (kind == CatalogKind.service) ...[
              const SizedBox(height: 14),
              Text(
                context.tr(
                  'Local preview. No official service request has been submitted.',
                  'معاينة محلية. لم يتم تقديم أي طلب رسمي.',
                ),
                style: const TextStyle(color: warm),
              ),
            ],
            if (kind == CatalogKind.project) ...[
              const SizedBox(height: 12),
              Text(
                context.tr('Sample project concept', 'فكرة مشروع توضيحية'),
                style: const TextStyle(color: warm),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final tag in item.tags)
                    Chip(label: Text(tagLabel(context, tag))),
                ],
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.tr('Close', 'إغلاق')),
        ),
      ],
    ),
    transitionBuilder: (context, animation, _, child) {
      final t = Curves.easeOutCubic.transform(animation.value);
      return Opacity(
        opacity: t,
        child: Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, .001)
            ..rotateY((1 - t) * (kind == CatalogKind.technology ? .42 : .12))
            ..scaleByDouble(.86 + .14 * t, .86 + .14 * t, 1, 1),
          child: child,
        ),
      );
    },
  );
}
