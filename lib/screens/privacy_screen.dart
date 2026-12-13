import 'package:flutter/material.dart';
import 'package:share_it/app_scope.dart';
import 'package:share_it/theme/app_text.dart';
import 'package:share_it/widgets/app_buttons.dart';
import 'package:share_it/widgets/info_tile.dart';
import 'package:share_it/widgets/messages.dart';

/// Explica que dados ficam no servidor e no telemóvel (RGPD)
/// e permite apagar os dados guardados neste telemóvel.
class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  Future<void> clearLocalData(BuildContext context) async {
    final scope = AppScope.of(context);
    final ok = await confirmAction(
      context,
      title: 'Apagar dados do telemóvel?',
      message:
          'Os favoritos, os rascunhos e as preferências guardados neste '
          'telemóvel são apagados. A conta e as reservas não mudam.',
      confirmLabel: 'Apagar dados',
      danger: true,
    );
    if (!ok) return;
    try {
      await scope.settings.clear();
      await scope.favorites.clearAll();
      await scope.drafts.clearAll();
    } catch (_) {
      if (!context.mounted) return;
      showError(context, 'Não foi possível apagar todos os dados.');
      return;
    }
    if (!context.mounted) return;
    showSuccess(context, 'Dados do telemóvel apagados.');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Privacidade e dados')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('No servidor', style: AppText.title2),
          const SizedBox(height: 8),
          const Card(
            child: Column(
              children: [
                InfoTile(
                  icon: Icons.person_outline,
                  label: 'Conta',
                  value: 'Nome, email e zona aproximada. A palavra-passe é guardada cifrada.',
                ),
                InfoTile(
                  icon: Icons.calendar_today_outlined,
                  label: 'Reservas',
                  value: 'Datas, preço, códigos e o estado do aparelho na entrega e na devolução.',
                ),
                InfoTile(
                  icon: Icons.location_on_outlined,
                  label: 'Localização',
                  value: 'Os outros só veem a zona aproximada, nunca a morada.',
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Text('Neste telemóvel', style: AppText.title2),
          const SizedBox(height: 8),
          const Card(
            child: Column(
              children: [
                InfoTile(
                  icon: Icons.favorite_border,
                  label: 'Favoritos e rascunhos',
                  value: 'Guardados numa base de dados SQLite no telemóvel.',
                ),
                InfoTile(
                  icon: Icons.tune,
                  label: 'Preferências',
                  value: 'Email lembrado, notificações e filtros do Explorar.',
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Para apagar a conta e todos os dados do servidor, use «Apagar conta» no Perfil.',
            style: AppText.caption,
          ),
        ],
      ),
      bottomNavigationBar: BottomActions(
        children: [
          DangerButton(
            label: 'Apagar dados deste telemóvel',
            onPressed: () => clearLocalData(context),
          ),
        ],
      ),
    );
  }
}
