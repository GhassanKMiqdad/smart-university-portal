import 'package:flutter/material.dart';

import '../theme/portal_theme.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.trailingIcon = false,
    this.primary = false,
    this.compact = false,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;
  final bool trailingIcon;
  final bool primary;
  final bool compact;

  @override
  Widget build(BuildContext context) => FilledButton(
    onPressed: onPressed,
    style: FilledButton.styleFrom(
      backgroundColor: primary ? warm : panel,
      foregroundColor: primary ? deep : light,
      minimumSize: Size(48, compact ? 35 : 48),
      visualDensity: compact ? VisualDensity.compact : null,
      textStyle: compact
          ? const TextStyle(fontSize: 12, fontWeight: FontWeight.w800)
          : null,
      padding: EdgeInsets.symmetric(horizontal: 13, vertical: compact ? 5 : 9),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
      side: BorderSide(color: primary ? warm : panelBorder),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null && !trailingIcon) ...[
          Icon(icon, size: 16),
          const SizedBox(width: 6),
        ],
        Flexible(child: Text(label, textAlign: TextAlign.center)),
        if (icon != null && trailingIcon) ...[
          const SizedBox(width: 6),
          Icon(icon, size: 16),
        ],
      ],
    ),
  );
}
