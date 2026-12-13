import 'package:flutter/material.dart';
import 'package:share_it/theme/app_colors.dart';

class FilterChips extends StatelessWidget {
  final List<String> values;
  final List<String> labels;
  final String selected;
  final void Function(String value) onSelected;

  const FilterChips({
    super.key,
    required this.values,
    required this.labels,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: values.length,
        itemBuilder: (context, index) {
          final isSelected = values[index] == selected;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: TextButton(
              onPressed: () => onSelected(values[index]),
              style: TextButton.styleFrom(
                foregroundColor: isSelected ? Colors.white : AppColors.text,
                backgroundColor: isSelected ? AppColors.primary : Colors.white,
                side: BorderSide(
                  color: isSelected ? AppColors.primary : AppColors.neutral,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
              child: Text(isSelected ? ' ${labels[index]}' : labels[index]),
            ),
          );
        },
      ),
    );
  }
}
