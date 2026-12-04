import 'package:flutter/material.dart';

import '../l10n/portal_strings.dart';
import '../models/catalog_item.dart';
import 'portal_art.dart';

Future<void> showServiceDetail(BuildContext context, CatalogItem item) =>
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        icon: PortalArt(item.id, size: 112),
        title: Text(item.title.of(context)),
        content: SingleChildScrollView(
          child: Text((item.detail ?? item.description).of(context)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(context.tr('Close', 'إغلاق')),
          ),
        ],
      ),
    );
