import 'package:flutter/material.dart';
import 'package:share_it/theme/app_colors.dart';
import 'package:share_it/theme/app_text.dart';

class EmptyMessage extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;

  const EmptyMessage({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: AppColors.neutral),
            const SizedBox(height: 16),
            Text(title, textAlign: TextAlign.center, style: AppText.title3),
            const SizedBox(height: 8),
            Text(message, textAlign: TextAlign.center, style: AppText.body),
          ],
        ),
      ),
    );
  }
}
