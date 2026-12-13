import 'package:flutter/material.dart';
import 'package:share_it/controllers/reservation_controller.dart';
import 'package:share_it/data/api_client.dart';
import 'package:share_it/models/device_listing.dart';
import 'package:share_it/models/reservation.dart';
import 'package:share_it/theme/app_colors.dart';
import 'package:share_it/theme/app_text.dart';
import 'package:share_it/widgets/app_buttons.dart';
import 'package:share_it/widgets/device_card.dart';
import 'package:share_it/widgets/info_tile.dart';
import 'package:share_it/widgets/messages.dart';
import 'package:share_it/widgets/price_bar.dart';
import 'package:share_it/widgets/status_chip.dart';

class ReservationRequestScreen extends StatefulWidget {
  final DeviceListing device;
  final int startDay;
  final int days;
  final ReservationController reservations;

  const ReservationRequestScreen({
    super.key,
    required this.device,
    required this.startDay,
    required this.days,
    required this.reservations,
  });

  @override
  State<ReservationRequestScreen> createState() =>
      _ReservationRequestScreenState();
}

class _ReservationRequestScreenState extends State<ReservationRequestScreen> {
  bool sending = false;
  bool sent = false;

  Future<void> send() async {
    if (sending) return;
    setState(() => sending = true);
    try {
      await widget.reservations.request(
        widget.device,
        widget.startDay,
        widget.days,
      );
    } on ApiException catch (error) {
      if (!mounted) return;
      setState(() => sending = false);
      showError(context, error.message);
      return;
    }
    if (!mounted) return;
    setState(() {
      sending = false;
      sent = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final device = widget.device;
    final total = device.totalPrice(widget.days);
    final lastDay = widget.startDay + widget.days - 1;

    if (sent) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Pedido enviado'),
          automaticallyImplyLeading: false,
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.check_circle_outline,
                  size: 80,
                  color: AppColors.success,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Pedido enviado ao proprietário',
                  style: AppText.title2,
                ),
                const SizedBox(height: 8),
                Text(
                  '${device.ownerName} tem até 24 h para aceitar ou recusar.',
                  textAlign: TextAlign.center,
                  style: AppText.body,
                ),
                const SizedBox(height: 16),
                StatusChip.forStatus(statusPending),
              ],
            ),
          ),
        ),
        bottomNavigationBar: BottomActions(
          children: [
            PrimaryButton(
              label: 'Concluir',
              onPressed: () => Navigator.pop(
                context,
                'Pedido de ${device.name} enviado. Acompanhe-o em Reservas.',
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Resumo da reserva')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: DeviceThumbnail(
                category: device.category,
                photo: device.mainPhotoUrl,
              ),
              title: Text(device.name, style: AppText.title3),
              subtitle: Text('${device.category} · ${device.ownerName}'),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.calendar_today_outlined),
              title: const Text('Datas', style: AppText.caption),
              subtitle: Text(
                '${dayLabel(widget.startDay)} a ${dayLabel(lastDay)} · ${daysText(widget.days)}',
                style: AppText.body,
              ),
              trailing: TextButton(
                onPressed: sending ? null : () => Navigator.pop(context),
                child: const Text('Alterar'),
              ),
            ),
          ),
          Card(
            child: Column(
              children: [
                InfoTile(
                  icon: Icons.euro,
                  label: 'Preço',
                  value:
                      '${device.pricePerDay} € × ${daysText(widget.days)} = $total €',
                ),
                InfoTile(
                  icon: Icons.location_on_outlined,
                  label: 'Levantamento',
                  value:
                      'Zona aproximada: ${device.area}. '
                      'A morada exata aparece quando o pedido for aceite.',
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(8),
            child: Text(
              'Não é cobrado nada até o pedido ser aceite.',
              style: AppText.caption,
            ),
          ),
        ],
      ),
      bottomNavigationBar: PriceBar(
        title: '$total €',
        subtitle: 'Total · ${daysText(widget.days)}',
        buttonLabel: 'Confirmar pedido',
        loading: sending,
        onPressed: send,
      ),
    );
  }
}
