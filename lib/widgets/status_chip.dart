import 'package:flutter/material.dart';
import 'package:share_it/models/reservation.dart';
import 'package:share_it/theme/app_colors.dart';

class StatusChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final Color background;

  const StatusChip({
    super.key,
    required this.label,
    required this.icon,
    required this.color,
    required this.background,
  });

  factory StatusChip.forStatus(String status) {
    if (status == statusPending) {
      return StatusChip(
        label: status,
        icon: Icons.schedule,
        color: AppColors.warning,
        background: AppColors.warningLight,
      );
    }
    if (status == statusConfirmed) {
      return StatusChip(
        label: status,
        icon: Icons.check,
        color: AppColors.primary,
        background: AppColors.primaryLight,
      );
    }
    if (status == statusOngoing) {
      return StatusChip(
        label: status,
        icon: Icons.toggle_on_outlined,
        color: AppColors.success,
        background: AppColors.successLight,
      );
    }
    if (status == statusCompleted) {
      return StatusChip(
        label: status,
        icon: Icons.check,
        color: AppColors.neutral,
        background: AppColors.disabled,
      );
    }
    return StatusChip(
      label: status,
      icon: Icons.close,
      color: AppColors.error,
      background: AppColors.errorLight,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(color: color, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
