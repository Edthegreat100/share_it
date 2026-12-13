import 'package:flutter/material.dart';
import 'package:share_it/app_scope.dart';
import 'package:share_it/data/local_database.dart';
import 'package:share_it/models/device_listing.dart';
import 'package:share_it/widgets/messages.dart';

/// Junta ou tira um aparelho dos favoritos e mostra o resultado.
/// Usado no Explorar, no detalhe e nos Favoritos (não se repete o código).
Future<void> toggleFavorite(BuildContext context, DeviceListing device) async {
  final favorites = AppScope.of(context).favorites;
  try {
    final added = await favorites.toggle(device);
    if (!context.mounted) return;
    if (added) {
      showSuccess(context, '«${device.name}» ficou nos favoritos.');
    } else {
      showInfo(context, '«${device.name}» saiu dos favoritos.');
    }
  } on LocalDataException catch (error) {
    if (!context.mounted) return;
    showError(context, error.message);
  } catch (_) {
    if (!context.mounted) return;
    showError(context, 'Não foi possível guardar no telemóvel.');
  }
}
