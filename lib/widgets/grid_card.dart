import 'package:flutter/material.dart';
import 'package:share_it/theme/app_colors.dart';
import 'package:share_it/theme/app_text.dart';
import 'package:share_it/widgets/device_card.dart';

/// Cartão para as grelhas (GridView.builder): Explorar em grelha e Favoritos.
/// O mesmo widget serve para qualquer aparelho, recebendo os dados no construtor.
class GridCard extends StatelessWidget {
  final String category;
  final String title;
  final String subtitle;
  final String priceLabel;
  final String? photo;
  final bool favorite;
  final VoidCallback? onFavorite;
  final VoidCallback? onTap;

  const GridCard({
    super.key,
    required this.category,
    required this.title,
    required this.subtitle,
    required this.priceLabel,
    this.photo,
    this.favorite = false,
    this.onFavorite,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final toggleFavorite = onFavorite;

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      height: double.infinity,
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: DevicePhotoView(
                        category: category,
                        url: photo,
                        iconSize: 40,
                      ),
                    ),
                    if (toggleFavorite != null)
                      Positioned(
                        top: 0,
                        right: 0,
                        child: FavoriteButton(
                          favorite: favorite,
                          onPressed: toggleFavorite,
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppText.title3,
              ),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppText.caption,
              ),
              const SizedBox(height: 4),
              Text(priceLabel, style: AppText.price),
            ],
          ),
        ),
      ),
    );
  }
}
