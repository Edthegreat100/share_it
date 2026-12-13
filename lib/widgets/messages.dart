import 'package:flutter/material.dart';
import 'package:share_it/theme/app_colors.dart';
import 'package:share_it/theme/app_text.dart';
import 'package:share_it/widgets/app_buttons.dart';

void _showSnackBar(
  BuildContext context,
  String text,
  IconData icon,
  Color color,
  Color background,
) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      backgroundColor: background,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: color, width: 2),
      ),
      content: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: AppText.body)),
        ],
      ),
    ),
  );
}

void showSuccess(BuildContext context, String text) => _showSnackBar(
  context,
  text,
  Icons.check,
  AppColors.success,
  AppColors.successLight,
);

void showError(BuildContext context, String text) => _showSnackBar(
  context,
  text,
  Icons.warning_amber,
  AppColors.error,
  AppColors.errorLight,
);

void showInfo(BuildContext context, String text) => _showSnackBar(
  context,
  text,
  Icons.info_outline,
  AppColors.neutral,
  Colors.white,
);

Future<bool> confirmAction(
  BuildContext context, {
  required String title,
  required String message,
  required String confirmLabel,
  bool danger = false,
}) async {
  final answer = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title, style: AppText.title1),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message, style: AppText.body),
          const SizedBox(height: 24),
          danger
              ? DangerButton(
                  label: confirmLabel,
                  onPressed: () => Navigator.pop(context, true),
                )
              : PrimaryButton(
                  label: confirmLabel,
                  onPressed: () => Navigator.pop(context, true),
                ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text(
              'Cancelar',
              style: TextStyle(color: AppColors.text),
            ),
          ),
        ],
      ),
    ),
  );
  return answer == true;
}
