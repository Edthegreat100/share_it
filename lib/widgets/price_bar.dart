import 'package:flutter/material.dart';
import 'package:share_it/theme/app_text.dart';
import 'package:share_it/widgets/app_buttons.dart';

class PriceBar extends StatelessWidget {
  final String title;
  final String subtitle;
  final String buttonLabel;
  final VoidCallback? onPressed;
  final bool loading;
  final String? note;

  const PriceBar({
    super.key,
    required this.title,
    required this.subtitle,
    required this.buttonLabel,
    this.onPressed,
    this.loading = false,
    this.note,
  });

  @override
  Widget build(BuildContext context) {
    final noteText = note;

    return BottomActions(
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(title, style: AppText.priceLarge),
                  Text(subtitle, style: AppText.caption),
                ],
              ),
            ),
            const SizedBox(width: 16),
            ElevatedButton(
              onPressed: loading ? () {} : onPressed,
              child: loading ? const LoadingLabel() : Text(buttonLabel),
            ),
          ],
        ),
        if (noteText != null) const SizedBox(height: 8),
        if (noteText != null) Text(noteText, style: AppText.caption),
      ],
    );
  }
}
