import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_it/models/reservation.dart';
import 'package:share_it/theme/app_colors.dart';
import 'package:share_it/theme/app_text.dart';
import 'package:share_it/widgets/app_buttons.dart';

class ShowCodeScreen extends StatelessWidget {
  final Reservation reservation;
  final bool isReturn;

  const ShowCodeScreen({
    super.key,
    required this.reservation,
    required this.isReturn,
  });

  @override
  Widget build(BuildContext context) {
    final r = reservation;
    final manual = r.manualCode(returning: isReturn);

    return Scaffold(
      appBar: AppBar(title: Text(isReturn ? 'Devolução' : 'Levantamento')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Mostre este código ao proprietário',
            textAlign: TextAlign.center,
            style: AppText.title3,
          ),
          Text(
            'Reserva n.º ${r.id} · ${r.device.name}',
            textAlign: TextAlign.center,
            style: AppText.body,
          ),
          const SizedBox(height: 24),
          Center(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppColors.disabled, width: 2),
              ),
              // O QR Code guarda o código da reserva (token gerado pelo servidor).
              child: QrImageView(
                data: manual,
                version: QrVersions.auto,
                size: 220,
                backgroundColor: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Válido só para esta reserva',
            textAlign: TextAlign.center,
            style: AppText.caption,
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.disabled,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                const Icon(Icons.info_outline, color: AppColors.primary),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Não consegue ler o código?\nCódigo manual: $manual',
                    style: AppText.body,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomActions(
        children: [
          SecondaryButton(
            label: 'Voltar',
            onPressed: () => Navigator.pop(context),
          ),
          const SizedBox(height: 8),

          PrimaryButton(
            label: isReturn
                ? 'Aguardar confirmação da devolução'
                : 'Aguardar confirmação do proprietário',
          ),
        ],
      ),
    );
  }
}
