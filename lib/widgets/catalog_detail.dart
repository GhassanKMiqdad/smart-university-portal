import 'package:flutter/material.dart';

import '../models/catalog_item.dart';
import 'portal_art.dart';

Future<void> showServiceDetail(BuildContext context, CatalogItem item) =>
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        icon: PortalArt(item.id, size: 112),
        title: Text(item.title),
        content: SingleChildScrollView(
          child: Text((item.detail ?? item.description)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('Close'),
          ),
        ],
      ),
    );
