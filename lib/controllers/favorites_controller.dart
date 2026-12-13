import 'package:flutter/foundation.dart';
import 'package:share_it/data/local_database.dart';
import 'package:share_it/data/session.dart';
import 'package:share_it/models/device_listing.dart';
import 'package:share_it/models/favorite_device.dart';

/// Favoritos guardados no SQLite do telemóvel.
/// Depois de cada escrita volta a ler a lista (Aula 08: escrever, reler, avisar).
class FavoritesController extends ChangeNotifier {
  final LocalDatabase _db;
  final Session _session;
  final List<FavoriteDevice> _favorites = [];

  FavoritesController({required LocalDatabase database, required Session session})
    : _db = database,
      _session = session;

  bool get supported => localDatabaseSupported;

  List<FavoriteDevice> get favorites => List.unmodifiable(_favorites);

  int get count => _favorites.length;

  bool isFavorite(String deviceId) =>
      _favorites.any((favorite) => favorite.deviceId == deviceId);

  String get _userId {
    final user = _session.user;
    if (user == null) throw LocalDataException('Inicie sessão primeiro.');
    return user.id;
  }

  Future<void> load() async {
    final user = _session.user;
    if (!supported || user == null) return;
    final list = await _db.listFavorites(user.id);
    _favorites
      ..clear()
      ..addAll(list);
    notifyListeners();
  }

  /// Junta ou tira dos favoritos. Devolve true se ficou nos favoritos.
  Future<bool> toggle(DeviceListing device) async {
    final userId = _userId;
    if (isFavorite(device.id)) {
      await _db.deleteFavorite(userId, device.id);
    } else {
      await _db.insertFavorite(FavoriteDevice.fromDevice(userId, device));
    }
    await load();
    return isFavorite(device.id);
  }

  Future<void> remove(String deviceId) async {
    await _db.deleteFavorite(_userId, deviceId);
    await load();
  }

  /// Apaga os favoritos desta conta guardados no telemóvel.
  Future<void> clearAll() async {
    if (!supported) return;
    await _db.deleteFavoritesOf(_userId);
    await load();
  }

  /// Ao terminar sessão a lista em memória fica vazia (o SQLite mantém-se).
  void reset() {
    _favorites.clear();
    notifyListeners();
  }
}
