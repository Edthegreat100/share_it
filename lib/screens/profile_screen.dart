import 'package:flutter/material.dart';
import 'package:share_it/app_scope.dart';
import 'package:share_it/data/api_client.dart';
import 'package:share_it/screens/edit_profile_screen.dart';
import 'package:share_it/screens/favorites_screen.dart';
import 'package:share_it/screens/help_screen.dart';
import 'package:share_it/screens/privacy_screen.dart';
import 'package:share_it/theme/app_colors.dart';
import 'package:share_it/theme/app_text.dart';
import 'package:share_it/widgets/messages.dart';
import 'package:share_it/widgets/owner_info.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Guardados para poder deixar de ouvir no dispose (aí já não se usa o context).
  List<Listenable> listened = [];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (listened.isEmpty) {
      final scope = AppScope.of(context);
      listened = [scope.auth, scope.settings, scope.favorites];
      for (final controller in listened) {
        controller.addListener(refresh);
      }
    }
  }

  void refresh() => setState(() {});

  @override
  void dispose() {
    for (final controller in listened) {
      controller.removeListener(refresh);
    }
    super.dispose();
  }

  void open(Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => page));
  }

  Future<void> editProfile() async {
    final saved = await Navigator.push<bool>(
      context,
      MaterialPageRoute<bool>(builder: (context) => const EditProfileScreen()),
    );
    if (!mounted) return;
    if (saved == true) showSuccess(context, 'Perfil atualizado.');
  }

  Future<void> logout() async {
    final ok = await confirmAction(
      context,
      title: 'Terminar sessão?',
      message: 'Vai voltar ao ecrã inicial.',
      confirmLabel: 'Terminar sessão',
    );
    if (!ok || !mounted) return;
    AppScope.of(context).auth.logout();
    Navigator.pop(context);
  }

  Future<void> deleteAccount() async {
    final ok = await confirmAction(
      context,
      title: 'Apagar conta?',
      message:
          'A conta e os seus dados são apagados de forma definitiva (RGPD). '
          'Esta ação não pode ser desfeita.',
      confirmLabel: 'Apagar conta',
      danger: true,
    );
    if (!ok || !mounted) return;
    try {
      await AppScope.of(context).auth.deleteAccount();
      if (!mounted) return;
      Navigator.pop(context);
    } on ApiException catch (error) {
      if (!mounted) return;
      showError(context, error.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final scope = AppScope.of(context);
    final user = scope.auth.user;
    if (user == null) {
      return const Center(child: Text('Sem sessão iniciada.'));
    }
    final favoritesCount = scope.favorites.count;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Center(child: InitialsAvatar(name: user.name, radius: 40)),
        const SizedBox(height: 8),
        Text(user.name, textAlign: TextAlign.center, style: AppText.title1),
        Text(user.email, textAlign: TextAlign.center, style: AppText.body),
        if (user.isVerified)
          Center(child: VerifiedBadge(items: user.verifiedItems)),
        Text(
          user.reviewCount > 0
              ? '${user.ratingLabel} · ${user.area}'
              : user.area,
          textAlign: TextAlign.center,
          style: AppText.caption,
        ),
        const SizedBox(height: 16),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.favorite_border),
                title: Text(
                  favoritesCount == 0
                      ? 'Favoritos'
                      : 'Favoritos ($favoritesCount)',
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => open(const FavoritesScreen()),
              ),
              ListTile(
                leading: const Icon(Icons.edit_outlined),
                title: const Text('Editar perfil'),
                trailing: const Icon(Icons.chevron_right),
                onTap: editProfile,
              ),
              SwitchListTile(
                secondary: const Icon(Icons.notifications_none),
                title: const Text('Receber notificações'),
                subtitle: const Text('Fica guardado neste telemóvel'),
                value: scope.settings.notifications,
                onChanged: scope.settings.changeNotifications,
              ),
            ],
          ),
        ),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.privacy_tip_outlined),
                title: const Text('Privacidade e dados'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => open(const PrivacyScreen()),
              ),
              ListTile(
                leading: const Icon(Icons.help_outline),
                title: const Text('Ajuda'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => open(const HelpScreen()),
              ),
            ],
          ),
        ),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.logout),
                title: const Text('Terminar sessão'),
                onTap: logout,
              ),
              ListTile(
                leading: const Icon(
                  Icons.delete_outline,
                  color: AppColors.error,
                ),
                title: const Text(
                  'Apagar conta',
                  style: TextStyle(color: AppColors.error),
                ),
                onTap: deleteAccount,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
