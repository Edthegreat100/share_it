import 'package:flutter/material.dart';
import 'package:share_it/theme/app_colors.dart';
import 'package:share_it/theme/app_text.dart';

String initialsOf(String name) {
  var result = '';
  for (final part in name.split(' ')) {
    if (part.isNotEmpty && result.length < 2) result += part[0];
  }
  return result.toUpperCase();
}

class InitialsAvatar extends StatelessWidget {
  final String name;
  final double radius;

  const InitialsAvatar({super.key, required this.name, this.radius = 24});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: AppColors.primary,
      child: Text(
        initialsOf(name),
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: radius * 0.7,
        ),
      ),
    );
  }
}

class VerifiedBadge extends StatelessWidget {
  final List<String> items;

  const VerifiedBadge({
    super.key,
    this.items = const [
      'Email confirmado',
      'Número de telemóvel confirmado',
      'Documento de identificação validado',
    ],
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('O que foi verificado', style: AppText.title2),
            content: Text(
              '✓ ${items.join('\n✓ ')}\n\nA verificação é feita pela Share IT e não depende das avaliações.',
              style: AppText.body,
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Fechar'),
              ),
            ],
          ),
        );
      },
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.check, size: 20, color: AppColors.success),
          SizedBox(width: 4),
          Text(
            'Perfil verificado',
            style: TextStyle(fontSize: 12, color: AppColors.success),
          ),
          SizedBox(width: 4),
          Icon(Icons.info_outline, size: 20, color: AppColors.neutral),
        ],
      ),
    );
  }
}

class OwnerInfo extends StatelessWidget {
  final String name;
  final bool verified;

  const OwnerInfo({super.key, required this.name, required this.verified});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InitialsAvatar(name: name),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: AppText.label),
              if (verified) const VerifiedBadge(),
            ],
          ),
        ),
      ],
    );
  }
}
