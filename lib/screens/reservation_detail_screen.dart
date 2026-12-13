import 'package:flutter/material.dart';
import 'package:share_it/controllers/reservation_controller.dart';
import 'package:share_it/data/api_client.dart';
import 'package:share_it/models/reservation.dart';
import 'package:share_it/screens/rate_reservation_screen.dart';
import 'package:share_it/screens/scan_code_screen.dart';
import 'package:share_it/screens/show_code_screen.dart';
import 'package:share_it/theme/app_text.dart';
import 'package:share_it/widgets/app_buttons.dart';
import 'package:share_it/widgets/device_card.dart';
import 'package:share_it/widgets/info_tile.dart';
import 'package:share_it/widgets/messages.dart';
import 'package:share_it/widgets/status_chip.dart';

class ReservationDetailScreen extends StatefulWidget {
  final String reservationId;
  final ReservationController reservations;

  const ReservationDetailScreen({
    super.key,
    required this.reservationId,
    required this.reservations,
  });

  @override
  State<ReservationDetailScreen> createState() =>
      _ReservationDetailScreenState();
}

class _ReservationDetailScreenState extends State<ReservationDetailScreen> {
  @override
  void initState() {
    super.initState();
    widget.reservations.addListener(refresh);
  }

  void refresh() => setState(() {});

  @override
  void dispose() {
    widget.reservations.removeListener(refresh);
    super.dispose();
  }

  void open(Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => page));
  }

  Future<void> cancel(Reservation r) async {
    final ok = await confirmAction(
      context,
      title: 'Cancelar pedido?',
      message:
          'O pedido de ${r.device.name} será cancelado e não pode ser desfeito.',
      confirmLabel: 'Cancelar pedido',
      danger: true,
    );
    if (!ok || !mounted) return;
    try {
      await widget.reservations.cancel(r.id);
    } on ApiException catch (error) {
      if (!mounted) return;
      showError(context, error.message);
      return;
    }
    if (!mounted) return;
    showSuccess(context, 'Pedido cancelado.');
  }

  Future<void> accept(Reservation r) async {
    try {
      await widget.reservations.accept(r.id);
    } on ApiException catch (error) {
      if (!mounted) return;
      showError(context, error.message);
      return;
    }
    if (!mounted) return;
    showSuccess(context, 'Pedido aceite. ${r.otherPartyName} foi avisado(a).');
  }

  Future<void> decline(Reservation r) async {
    final ok = await confirmAction(
      context,
      title: 'Recusar pedido?',
      message:
          '${r.otherPartyName} será avisado(a) de que o pedido foi recusado.',
      confirmLabel: 'Recusar',
      danger: true,
    );
    if (!ok || !mounted) return;
    try {
      await widget.reservations.decline(r.id);
    } on ApiException catch (error) {
      if (!mounted) return;
      showError(context, error.message);
      return;
    }
    if (!mounted) return;
    showSuccess(context, 'Pedido recusado.');
  }

  Future<void> startReturn(Reservation r) async {
    final ok = await confirmAction(
      context,
      title: 'Devolver o aparelho?',
      message:
          'Vai mostrar o código de devolução. Quando o proprietário confirmar, '
          'a reserva passa a concluída e não pode ser desfeita.',
      confirmLabel: 'Mostrar código',
    );
    if (!ok || !mounted) return;
    open(ShowCodeScreen(reservation: r, isReturn: true));
  }

  Future<void> rate(Reservation r) async {
    final saved = await Navigator.push<bool>(
      context,
      MaterialPageRoute<bool>(
        builder: (context) => RateReservationScreen(
          reservation: r,
          reservations: widget.reservations,
        ),
      ),
    );
    if (!mounted) return;
    if (saved == true) showSuccess(context, 'Obrigado pela avaliação!');
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.reservations.byId(widget.reservationId);
    final pickup = r.pickupCondition;
    final returned = r.returnCondition;

    return Scaffold(
      appBar: AppBar(title: Text('Reserva #${r.id}')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: DeviceThumbnail(
                category: r.device.category,
                photo: r.device.mainPhotoUrl,
              ),
              title: Text(r.device.name, style: AppText.title3),
              subtitle: Text('${r.otherPartyRole}: ${r.otherPartyName}'),
            ),
          ),
          const SizedBox(height: 8),
          Row(children: [StatusChip.forStatus(r.status)]),
          const SizedBox(height: 16),
          const Text('O que fazer a seguir', style: AppText.title2),
          const SizedBox(height: 4),
          Text(r.nextStep, style: AppText.body),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                InfoTile(
                  icon: Icons.calendar_today_outlined,
                  label: 'Período',
                  value: '${r.periodLabel} · ${daysText(r.days)}',
                ),
                InfoTile(
                  icon: Icons.euro,
                  label: 'Total',
                  value: '${r.totalPrice} €',
                ),
                InfoTile(
                  icon: Icons.location_on_outlined,
                  label: 'Levantamento',
                  value: r.device.area,
                ),
                if (pickup != null)
                  InfoTile(
                    icon: Icons.fact_check_outlined,
                    label: 'Estado na entrega',
                    value: pickup,
                  ),
                if (returned != null)
                  InfoTile(
                    icon: Icons.assignment_turned_in_outlined,
                    label: 'Estado na devolução',
                    value: returned,
                  ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: buildActions(r),
    );
  }

  Widget? buildActions(Reservation r) {
    if (r.status == statusPending && r.isRenter) {
      return BottomActions(
        children: [
          DangerButton(label: 'Cancelar pedido', onPressed: () => cancel(r)),
        ],
      );
    }
    if (r.status == statusPending) {
      return BottomActions(
        children: [
          PrimaryButton(label: 'Aceitar pedido', onPressed: () => accept(r)),
          const SizedBox(height: 8),
          SecondaryButton(label: 'Recusar', onPressed: () => decline(r)),
        ],
      );
    }
    if (r.status == statusConfirmed && r.isRenter) {
      return BottomActions(
        children: [
          PrimaryButton(
            label: 'Mostrar código de levantamento',
            onPressed: () =>
                open(ShowCodeScreen(reservation: r, isReturn: false)),
          ),
        ],
      );
    }
    if (r.status == statusConfirmed) {
      return BottomActions(
        children: [
          PrimaryButton(
            label: 'Ler código e confirmar entrega',
            onPressed: () => open(
              ScanCodeScreen(
                reservationId: r.id,
                isReturn: false,
                reservations: widget.reservations,
              ),
            ),
          ),
        ],
      );
    }
    if (r.status == statusOngoing && r.isRenter) {
      return BottomActions(
        children: [
          DangerButton(label: 'Devolver', onPressed: () => startReturn(r)),
        ],
      );
    }
    if (r.status == statusOngoing) {
      return BottomActions(
        children: [
          PrimaryButton(
            label: 'Ler código e confirmar devolução',
            onPressed: () => open(
              ScanCodeScreen(
                reservationId: r.id,
                isReturn: true,
                reservations: widget.reservations,
              ),
            ),
          ),
        ],
      );
    }
    if (r.canRate) {
      return BottomActions(
        children: [
          PrimaryButton(label: 'Avaliar aparelho', onPressed: () => rate(r)),
        ],
      );
    }
    if (r.status == statusCompleted && r.isRenter && r.alreadyRated) {
      return const BottomActions(
        children: [
          Text('Já avaliou este aparelho. Obrigado!', style: AppText.caption),
        ],
      );
    }
    return null;
  }
}
