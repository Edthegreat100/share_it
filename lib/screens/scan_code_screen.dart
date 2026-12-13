import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:share_it/controllers/reservation_controller.dart';
import 'package:share_it/data/api_client.dart';
import 'package:share_it/data/options.dart';
import 'package:share_it/theme/app_colors.dart';
import 'package:share_it/theme/app_text.dart';
import 'package:share_it/widgets/app_buttons.dart';
import 'package:share_it/widgets/app_fields.dart';
import 'package:share_it/widgets/messages.dart';

class ScanCodeScreen extends StatefulWidget {
  final String reservationId;
  final bool isReturn;
  final ReservationController reservations;

  const ScanCodeScreen({
    super.key,
    required this.reservationId,
    required this.isReturn,
    required this.reservations,
  });

  @override
  State<ScanCodeScreen> createState() => _ScanCodeScreenState();
}

/// A leitura com a câmara funciona em Android, iOS, macOS e na web.
bool get cameraScanSupported =>
    kIsWeb || Platform.isAndroid || Platform.isIOS || Platform.isMacOS;

class _ScanCodeScreenState extends State<ScanCodeScreen> {
  final scanner = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates,
    formats: const [BarcodeFormat.qrCode],
  );
  String? scanError;
  final codeFormKey = GlobalKey<FormState>();
  final conditionFormKey = GlobalKey<FormState>();
  final codeController = TextEditingController();
  final notesController = TextEditingController();
  bool codeOk = false;
  String? condition;

  @override
  void dispose() {
    scanner.dispose();
    codeController.dispose();
    notesController.dispose();
    super.dispose();
  }

  String get moment => widget.isReturn ? 'devolução' : 'entrega';

  /// A câmara leu um QR Code: confirma se é o código desta reserva.
  void onDetect(BarcodeCapture capture) {
    if (codeOk) return;
    for (final barcode in capture.barcodes) {
      final value = barcode.rawValue;
      if (value == null) continue;
      final valid = widget.reservations.isValidCode(
        widget.reservationId,
        value,
        returning: widget.isReturn,
      );
      if (valid) {
        scanner.stop();
        setState(() {
          codeOk = true;
          scanError = null;
        });
      } else {
        setState(() => scanError = 'Este QR Code não é desta reserva.');
      }
      return;
    }
  }

  void validateCode() {
    if (codeFormKey.currentState!.validate()) {
      setState(() => codeOk = true);
    }
  }

  Future<void> confirm() async {
    if (!conditionFormKey.currentState!.validate()) return;
    final chosen = condition ?? '';
    final ok = await confirmAction(
      context,
      title: 'Confirmar $moment?',
      message:
          'O estado "$chosen" fica registado na reserva e não pode ser alterado depois.',
      confirmLabel: 'Confirmar $moment',
    );
    if (!ok || !mounted) return;
    final notes = notesController.text.trim();
    final recorded = notes.isEmpty ? chosen : '$chosen. $notes';
    try {
      if (widget.isReturn) {
        await widget.reservations.confirmReturn(widget.reservationId, recorded);
      } else {
        await widget.reservations.confirmPickup(widget.reservationId, recorded);
      }
    } on ApiException catch (error) {
      if (!mounted) return;
      showError(context, error.message);
      return;
    }
    if (!mounted) return;
    showSuccess(context, 'Estado registado na reserva.');
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Confirmar $moment')),
      body: codeOk ? buildConditionStep() : buildCodeStep(),
      bottomNavigationBar: BottomActions(
        children: [
          codeOk
              ? PrimaryButton(label: 'Confirmar $moment', onPressed: confirm)
              : PrimaryButton(label: 'Validar código', onPressed: validateCode),
        ],
      ),
    );
  }

  Widget buildCodeStep() {
    return Form(
      key: codeFormKey,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Passo 1 de 2 · Ler o código', style: AppText.title2),
          const SizedBox(height: 8),
          const Text(
            'A câmara só é usada para ler o código da reserva.',
            style: AppText.caption,
          ),
          const SizedBox(height: 16),
          Container(
            height: 240,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: AppColors.text,
              borderRadius: BorderRadius.circular(16),
            ),
            child: cameraScanSupported
                ? MobileScanner(controller: scanner, onDetect: onDetect)
                : const Center(
                    child: Text(
                      'A câmara não está disponível aqui.\nEscreva o código em baixo.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
          ),
          const SizedBox(height: 8),
          Text(
            scanError ?? 'Aponte a câmara para o QR Code do arrendatário.',
            style: scanError == null
                ? AppText.caption
                : const TextStyle(fontSize: 12, color: AppColors.error),
          ),
          const SizedBox(height: 24),
          const Text('Não consegue ler o código?', style: AppText.title3),
          const SizedBox(height: 8),
          AppTextField(
            label: 'Código manual',
            controller: codeController,
            hint: 'Ex.: SHR-1234',
            helper: 'É o código que aparece por baixo do QR Code.',
            validator: (value) {
              if (value == null ||
                  !widget.reservations.isValidCode(
                    widget.reservationId,
                    value,
                    returning: widget.isReturn,
                  )) {
                return 'Código inválido. Confirme com o arrendatário.';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }

  Widget buildConditionStep() {
    return Form(
      key: conditionFormKey,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.successLight,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.success, width: 2),
            ),
            child: const Row(
              children: [
                Icon(Icons.check, color: AppColors.success),
                SizedBox(width: 8),
                Text('Código válido', style: AppText.body),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text('Passo 2 de 2 · Registar o estado', style: AppText.title2),
          const SizedBox(height: 16),
          AppDropdown(
            label: 'Estado do aparelho',
            hint: 'Escolha uma opção',
            options: handoverConditions,
            onChanged: (value) {
              setState(() => condition = value);
            },
            validator: (value) =>
                value == null ? 'Escolha o estado do aparelho.' : null,
          ),
          AppTextField(
            label: 'Notas (opcional)',
            controller: notesController,
            hint: 'Acessórios entregues, riscos, etc.',
            maxLines: 3,
          ),
        ],
      ),
    );
  }
}
