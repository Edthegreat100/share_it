import 'package:flutter/material.dart';
import 'package:share_it/models/reservation.dart';
import 'package:share_it/theme/app_text.dart';
import 'package:share_it/widgets/device_card.dart';
import 'package:share_it/widgets/status_chip.dart';

class ReservationCard extends StatelessWidget {
  final Reservation reservation;
  final VoidCallback? onTap;

  const ReservationCard({super.key, required this.reservation, this.onTap});

  @override
  Widget build(BuildContext context) {
    final r = reservation;

    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: DeviceThumbnail(
                category: r.device.category,
                photo: r.device.mainPhotoUrl,
              ),
        title: Text(r.device.name, style: AppText.title3),
        subtitle: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${r.otherPartyRole}: ${r.otherPartyName}'),
            Text('${r.periodLabel} · ${daysText(r.days)} · ${r.totalPrice} €'),
            const SizedBox(height: 8),
            StatusChip.forStatus(r.status),
          ],
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
