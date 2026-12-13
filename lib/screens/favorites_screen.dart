import 'package:flutter/material.dart';
import 'package:share_it/app_scope.dart';
import 'package:share_it/controllers/favorites_controller.dart';
import 'package:share_it/models/favorite_device.dart';
import 'package:share_it/screens/device_detail_screen.dart';
import 'package:share_it/widgets/empty_message.dart';
import 'package:share_it/widgets/grid_card.dart';
import 'package:share_it/widgets/messages.dart';

/// Favoritos guardados no telemóvel, numa grelha (GridView.builder).
class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  FavoritesController? favorites;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (favorites == null) {
      final controller = AppScope.of(context).favorites;
      controller.addListener(refresh);
      favorites = controller;
    }
  }

  void refresh() => setState(() {});

  @override
  void dispose() {
    favorites?.removeListener(refresh);
    super.dispose();
  }

  Future<void> openFavorite(FavoriteDevice favorite) async {
    final scope = AppScope.of(context);
    final device = scope.devices.byId(favorite.deviceId);
    if (device == null) {
      final ok = await confirmAction(
        context,
        title: 'Anúncio indisponível',
        message:
            '«${favorite.name}» já não está publicado. '
            'Quer tirá-lo dos favoritos?',
        confirmLabel: 'Tirar dos favoritos',
      );
      if (ok) await remove(favorite);
      return;
    }
    final message = await Navigator.push<String>(
      context,
      MaterialPageRoute<String>(
        builder: (context) => DeviceDetailScreen(
          device: device,
          reservations: scope.reservations,
        ),
      ),
    );
    if (!mounted) return;
    if (message != null) showSuccess(context, message);
  }

  Future<void> remove(FavoriteDevice favorite) async {
    await favorites?.remove(favorite.deviceId);
    if (!mounted) return;
    showInfo(context, '«${favorite.name}» saiu dos favoritos.');
  }

  @override
  Widget build(BuildContext context) {
    final controller = favorites;
    final list = controller?.favorites ?? const <FavoriteDevice>[];

    Widget body;
    if (controller != null && !controller.supported) {
      body = const EmptyMessage(
        icon: Icons.phone_android,
        title: 'Só na app do telemóvel',
        message: 'Os favoritos ficam guardados no SQLite do telemóvel.',
      );
    } else if (list.isEmpty) {
      body = const EmptyMessage(
        icon: Icons.favorite_border,
        title: 'Ainda não tem favoritos.',
        message: 'No Explorar, toque no coração de um aparelho para o guardar aqui.',
      );
    } else {
      body = GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: list.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.75,
        ),
        itemBuilder: (context, index) {
          final favorite = list[index];
          return GridCard(
            category: favorite.category,
            title: favorite.name,
            subtitle: favorite.area,
            priceLabel: favorite.priceLabel,
            favorite: true,
            onFavorite: () => remove(favorite),
            onTap: () => openFavorite(favorite),
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Favoritos')),
      body: body,
    );
  }
}
