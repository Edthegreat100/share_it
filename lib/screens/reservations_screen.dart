import 'package:flutter/material.dart';
import 'package:share_it/app_scope.dart';
import 'package:share_it/controllers/reservation_controller.dart';
import 'package:share_it/data/api_client.dart';
import 'package:share_it/models/reservation.dart';
import 'package:share_it/screens/reservation_detail_screen.dart';
import 'package:share_it/widgets/empty_message.dart';
import 'package:share_it/widgets/messages.dart';
import 'package:share_it/widgets/reservation_card.dart';
import 'package:share_it/widgets/tab_button.dart';

class ReservationsScreen extends StatefulWidget {
  final ReservationController reservations;

  const ReservationsScreen({super.key, required this.reservations});

  @override
  State<ReservationsScreen> createState() => _ReservationsScreenState();
}

class _ReservationsScreenState extends State<ReservationsScreen> {
  bool showReceived = false;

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

  /// Puxar para baixo: vê se o outro lado já aceitou, entregou, etc.
  Future<void> reload() async {
    try {
      await AppScope.of(context).auth.refresh();
    } on ApiException catch (error) {
      if (!mounted) return;
      showError(context, error.message);
    }
  }

  void openReservation(Reservation reservation) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ReservationDetailScreen(
          reservationId: reservation.id,
          reservations: widget.reservations,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.reservations;
    final list = showReceived ? controller.asOwner : controller.asRenter;
    final pending = controller.pendingRequests;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: TabButton(
                  label: 'Os meus pedidos',
                  selected: !showReceived,
                  onPressed: () => setState(() => showReceived = false),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TabButton(
                  label: pending == 0 ? 'Recebidos' : 'Recebidos ($pending)',
                  selected: showReceived,
                  onPressed: () => setState(() => showReceived = true),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: reload,
            child: list.isEmpty
                ? ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: const [
                      SizedBox(height: 48),
                      EmptyMessage(
                        icon: Icons.calendar_today_outlined,
                        title: 'Ainda não há reservas aqui.',
                        message:
                            'Os pedidos aparecem nesta lista. '
                            'Puxe para baixo para atualizar.',
                      ),
                    ],
                  )
                : ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: list.length,
                    itemBuilder: (context, index) {
                      final reservation = list[index];
                      return ReservationCard(
                        reservation: reservation,
                        onTap: () => openReservation(reservation),
                      );
                    },
                  ),
          ),
        ),
      ],
    );
  }
}
