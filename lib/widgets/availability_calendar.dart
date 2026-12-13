import 'package:flutter/material.dart';
import 'package:share_it/models/device_listing.dart';
import 'package:share_it/theme/app_colors.dart';
import 'package:share_it/theme/app_text.dart';

const _weekdays = ['S', 'T', 'Q', 'Q', 'S', 'S', 'D'];
const _monthNames = [
  'Janeiro',
  'Fevereiro',
  'Março',
  'Abril',
  'Maio',
  'Junho',
  'Julho',
  'Agosto',
  'Setembro',
  'Outubro',
  'Novembro',
  'Dezembro',
];

class AvailabilityCalendar extends StatelessWidget {
  final DeviceListing device;
  final int? firstDay;
  final int? lastDay;
  final void Function(int day) onDayPressed;

  const AvailabilityCalendar({
    super.key,
    required this.device,
    required this.firstDay,
    required this.lastDay,
    required this.onDayPressed,
  });

  bool isSelected(int day) {
    final first = firstDay;
    final last = lastDay;
    if (first == null || last == null) return false;
    return day >= first && day <= last;
  }

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final blanks = today.weekday - 1;

    final rows = <Widget>[];
    final header = <Widget>[];
    for (final letter in _weekdays) {
      header.add(
        Expanded(
          child: Center(child: Text(letter, style: AppText.caption)),
        ),
      );
    }
    rows.add(Row(children: header));

    var cells = <Widget>[];
    for (var i = 0; i < 21; i++) {
      final day = i - blanks;
      if (day < 0) {
        cells.add(const Expanded(child: SizedBox(height: 48)));
      } else {
        final date = today.add(Duration(days: day));
        cells.add(
          Expanded(
            child: _DayCell(
              number: date.day,
              free: device.isFree(day),
              selected: isSelected(day),
              isToday: day == 0,
              onPressed: () => onDayPressed(day),
            ),
          ),
        );
      }
      if (cells.length == 7) {
        rows.add(Row(children: cells));
        cells = <Widget>[];
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${_monthNames[today.month - 1]} ${today.year}',
          style: AppText.title3,
        ),
        const SizedBox(height: 8),
        Column(children: rows),
        const SizedBox(height: 12),
        const Row(
          children: [
            _LegendItem(
              color: Colors.white,
              border: AppColors.neutral,
              label: 'Livre',
            ),
            SizedBox(width: 16),
            _LegendItem(
              color: AppColors.disabled,
              border: AppColors.disabled,
              label: 'Ocupado',
            ),
            SizedBox(width: 16),
            _LegendItem(
              color: AppColors.primary,
              border: AppColors.primary,
              label: 'Selecionado',
            ),
          ],
        ),
      ],
    );
  }
}

class _DayCell extends StatelessWidget {
  final int number;
  final bool free;
  final bool selected;
  final bool isToday;
  final VoidCallback onPressed;

  const _DayCell({
    required this.number,
    required this.free,
    required this.selected,
    required this.isToday,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: TextButton(
        onPressed: free ? onPressed : null,
        style: TextButton.styleFrom(
          shape: CircleBorder(
            side: isToday && !selected
                ? const BorderSide(color: AppColors.primary, width: 2)
                : BorderSide.none,
          ),
          backgroundColor: selected ? AppColors.primary : Colors.transparent,
          foregroundColor: selected ? Colors.white : AppColors.text,
          disabledBackgroundColor: AppColors.disabled,
          disabledForegroundColor: AppColors.neutral,
          minimumSize: const Size(40, 40),
          padding: EdgeInsets.zero,
        ),
        child: Text(
          '$number',
          style: TextStyle(
            fontSize: 16,
            fontWeight: selected ? FontWeight.bold : FontWeight.normal,
            decoration: free ? null : TextDecoration.lineThrough,
          ),
        ),
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final Color border;
  final String label;

  const _LegendItem({
    required this.color,
    required this.border,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: Border.all(color: border),
          ),
        ),
        const SizedBox(width: 4),
        Text(label, style: AppText.caption),
      ],
    );
  }
}
