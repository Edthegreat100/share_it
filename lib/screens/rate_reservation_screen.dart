import 'package:flutter/material.dart';
import 'package:share_it/controllers/reservation_controller.dart';
import 'package:share_it/data/api_client.dart';
import 'package:share_it/models/reservation.dart';
import 'package:share_it/theme/app_colors.dart';
import 'package:share_it/theme/app_text.dart';
import 'package:share_it/widgets/app_buttons.dart';
import 'package:share_it/widgets/app_fields.dart';
import 'package:share_it/widgets/messages.dart';

/// Quem alugou avalia o aparelho: 1 a 5 estrelas e um comentário opcional.
/// Devolve true com Navigator.pop quando a avaliação é guardada.
class RateReservationScreen extends StatefulWidget {
  final Reservation reservation;
  final ReservationController reservations;

  const RateReservationScreen({
    super.key,
    required this.reservation,
    required this.reservations,
  });

  @override
  State<RateReservationScreen> createState() => _RateReservationScreenState();
}

class _RateReservationScreenState extends State<RateReservationScreen> {
  final formKey = GlobalKey<FormState>();
  final commentController = TextEditingController();
  int stars = 0;
  bool showStarsError = false;
  bool sending = false;

  static const labels = ['', 'Muito mau', 'Mau', 'Razoável', 'Bom', 'Excelente'];

  @override
  void dispose() {
    commentController.dispose();
    super.dispose();
  }

  Future<void> submit() async {
    final fieldsOk = formKey.currentState!.validate();
    setState(() => showStarsError = stars == 0);
    if (!fieldsOk || stars == 0 || sending) return;
    setState(() => sending = true);
    try {
      await widget.reservations.rate(
        widget.reservation.id,
        stars,
        commentController.text.trim(),
      );
    } on ApiException catch (error) {
      if (!mounted) return;
      setState(() => sending = false);
      showError(context, error.message);
      return;
    }
    if (!mounted) return;
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final device = widget.reservation.device;

    return Scaffold(
      appBar: AppBar(title: const Text('Avaliar aparelho')),
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(device.name, style: AppText.title2),
            Text(
              'Alugado a ${widget.reservation.otherPartyName} · '
              '${widget.reservation.periodLabel}',
              style: AppText.caption,
            ),
            const SizedBox(height: 24),
            const Text('Como correu?', style: AppText.label),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var value = 1; value <= 5; value++)
                  IconButton(
                    iconSize: 40,
                    tooltip: '$value ${value == 1 ? 'estrela' : 'estrelas'}',
                    onPressed: () => setState(() {
                      stars = value;
                      showStarsError = false;
                    }),
                    icon: Icon(
                      value <= stars ? Icons.star : Icons.star_border,
                      color: AppColors.warning,
                    ),
                  ),
              ],
            ),
            Text(
              stars == 0 ? 'Toque numa estrela' : labels[stars],
              textAlign: TextAlign.center,
              style: AppText.body,
            ),
            if (showStarsError)
              const Text(
                'Escolha de 1 a 5 estrelas.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: AppColors.error),
              ),
            const SizedBox(height: 24),
            AppTextField(
              label: 'Comentário (opcional)',
              controller: commentController,
              hint: 'Ex.: estava como no anúncio, entrega a horas.',
              maxLines: 3,
              validator: (value) {
                if (value != null && value.trim().length > 255) {
                  return 'O comentário tem no máximo 255 caracteres.';
                }
                return null;
              },
            ),
            const Text(
              'A avaliação aparece no anúncio, com o seu nome.',
              style: AppText.caption,
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomActions(
        children: [
          PrimaryButton(
            label: 'Enviar avaliação',
            loading: sending,
            onPressed: submit,
          ),
        ],
      ),
    );
  }
}
