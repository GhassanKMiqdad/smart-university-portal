import 'package:flutter/material.dart';

import '../theme/portal_theme.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.label,
    required this.onPressed,
    required this.icon,
    this.primary = false,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData icon;
  final bool primary;

  @override
  Widget build(BuildContext context) => FilledButton(
    onPressed: onPressed,
    style: FilledButton.styleFrom(
      backgroundColor: primary ? warm : panel,
      foregroundColor: primary ? deep : light,
      minimumSize: const Size(48, 48),
      textStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
      side: BorderSide(color: primary ? warm : panelBorder),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 16),
        const SizedBox(width: 7),
        Flexible(child: Text(label, textAlign: TextAlign.center)),
      ],
    ),
  );
}
