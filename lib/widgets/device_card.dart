import 'package:flutter/material.dart';
import 'package:share_it/data/api_client.dart' show photoUrl;
import 'package:share_it/models/device_listing.dart';
import 'package:share_it/theme/app_colors.dart';
import 'package:share_it/theme/app_text.dart';

IconData iconForCategory(String category) {
  final name = category.toLowerCase();
  if (name.contains('fotograf')) return Icons.photo_camera_outlined;
  if (name.contains('udio')) return Icons.headphones_outlined;
  if (name.contains('gaming')) return Icons.sports_esports_outlined;
  if (name.contains('inform')) return Icons.laptop_outlined;
  if (name.contains('coluna')) return Icons.speaker_outlined;
  if (name.contains('câm') || name.contains('camara')) {
    return Icons.photo_camera_outlined;
  }
  if (name.contains('projetor')) return Icons.videocam_outlined;
  if (name.contains('consol')) return Icons.sports_esports_outlined;
  if (name.contains('tv')) return Icons.tv_outlined;
  if (name.contains('tablet')) return Icons.tablet_android_outlined;
  if (name.contains('smartphone') || name.contains('telem')) {
    return Icons.smartphone_outlined;
  }
  if (name.contains('port')) return Icons.laptop_outlined;
  if (name.contains('drone')) return Icons.flight_outlined;
  return Icons.devices_other_outlined;
}

/// Fotografia de um aparelho vinda do servidor. Se não houver fotografia,
/// ou se não carregar, mostra o ícone da categoria.
class DevicePhotoView extends StatelessWidget {
  final String category;
  final String? url;
  final double iconSize;

  const DevicePhotoView({
    super.key,
    required this.category,
    this.url,
    this.iconSize = 28,
  });

  @override
  Widget build(BuildContext context) {
    final icon = Center(
      child: Icon(
        iconForCategory(category),
        size: iconSize,
        color: AppColors.neutral,
      ),
    );
    final path = url;
    if (path == null) return icon;
    return Image.network(
      photoUrl(path),
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => icon,
    );
  }
}

class DeviceThumbnail extends StatelessWidget {
  final String category;
  final double size;
  final String? photo;

  const DeviceThumbnail({
    super.key,
    required this.category,
    this.size = 56,
    this.photo,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(8),
      ),
      child: DevicePhotoView(
        category: category,
        url: photo,
        iconSize: size / 2,
      ),
    );
  }
}

class DistanceChip extends StatelessWidget {
  final String label;

  const DistanceChip({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 12, color: AppColors.text),
      ),
    );
  }
}

class PriceRow extends StatelessWidget {
  final DeviceListing device;

  const PriceRow({super.key, required this.device});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(device.priceLabel, style: AppText.price),
        const SizedBox(width: 8),
        if (device.distanceKm > 0) DistanceChip(label: device.distanceLabel),
      ],
    );
  }
}

/// Botão de coração para juntar ou tirar dos favoritos.
class FavoriteButton extends StatelessWidget {
  final bool favorite;
  final VoidCallback onPressed;

  const FavoriteButton({
    super.key,
    required this.favorite,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: favorite ? 'Tirar dos favoritos' : 'Guardar nos favoritos',
      onPressed: onPressed,
      icon: Icon(
        favorite ? Icons.favorite : Icons.favorite_border,
        color: favorite ? AppColors.error : AppColors.neutral,
      ),
    );
  }
}

class DeviceCard extends StatelessWidget {
  final DeviceListing device;
  final VoidCallback? onTap;

  final Widget? badge;

  /// Quando há onFavorite, aparece o coração em vez da seta.
  final bool favorite;
  final VoidCallback? onFavorite;

  const DeviceCard({
    super.key,
    required this.device,
    this.onTap,
    this.badge,
    this.favorite = false,
    this.onFavorite,
  });

  @override
  Widget build(BuildContext context) {
    final verified = device.verifiedOwner ? ' · Perfil verificado' : '';
    final extra = badge;
    final toggleFavorite = onFavorite;

    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: DeviceThumbnail(
          category: device.category,
          photo: device.mainPhotoUrl,
        ),
        title: Text(device.name, style: AppText.title3),
        subtitle: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${device.category} · ${device.ownerName}$verified'),
            const SizedBox(height: 4),
            PriceRow(device: device),
            if (extra != null) const SizedBox(height: 8),
            if (extra != null) extra,
          ],
        ),
        trailing: toggleFavorite == null
            ? const Icon(Icons.chevron_right)
            : FavoriteButton(favorite: favorite, onPressed: toggleFavorite),
        onTap: onTap,
      ),
    );
  }
}
