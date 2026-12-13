import 'package:flutter/material.dart';
import 'package:share_it/theme/app_colors.dart';

class TabButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onPressed;
  final IconData? icon;

  const TabButton({
    super.key,
    required this.label,
    required this.selected,
    required this.onPressed,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final iconData = icon;
    final content = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (iconData != null) Icon(iconData, size: 20),
        if (iconData != null) const SizedBox(width: 4),
        Text(label),
      ],
    );

    if (selected) {
      return ElevatedButton(onPressed: onPressed, child: content);
    }
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: AppColors.text,
        backgroundColor: Colors.white,
        side: const BorderSide(color: AppColors.neutral),
      ),
      child: content,
    );
  }
}
