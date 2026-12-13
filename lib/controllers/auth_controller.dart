import 'package:flutter/foundation.dart';
import 'package:share_it/controllers/device_controller.dart';
import 'package:share_it/controllers/draft_controller.dart';
import 'package:share_it/controllers/favorites_controller.dart';
import 'package:share_it/controllers/reservation_controller.dart';
import 'package:share_it/data/api_client.dart';
import 'package:share_it/data/session.dart';
import 'package:share_it/models/user_profile.dart';

/// Sessão do utilizador: entrar, criar conta, editar o perfil, sair e apagar
/// a conta. Os ecrãs usam este controlador em vez de chamarem a API.
class AuthController extends ChangeNotifier {
  final ApiClient _api;
  final Session _session;
  final DeviceController _devices;
  final ReservationController _reservations;
  final FavoritesController _favorites;
  final DraftController _drafts;

  AuthController({
    required ApiClient api,
    required Session session,
    required DeviceController devices,
    required ReservationController reservations,
    required FavoritesController favorites,
    required DraftController drafts,
  }) : _api = api,
       _session = session,
       _devices = devices,
       _reservations = reservations,
       _favorites = favorites,
       _drafts = drafts;

  UserProfile? get user => _session.user;

  bool get isLoggedIn => _session.user != null;

  Future<void> login(String email, String password) async {
    await _api.login(email, password);
    await _loadUserData();
  }

  Future<void> register(String name, String email, String password) async {
    await _api.register(name, email, password);
    await _loadUserData();
  }

  /// Pede o código para repor a palavra-passe.
  Future<void> requestPasswordReset(String email) =>
      _api.requestPasswordReset(email);

  Future<void> resetPassword(String email, String code, String password) =>
      _api.resetPassword(email, code, password);

  /// Volta a pedir ao servidor os aparelhos e as reservas (puxar para atualizar).
  Future<void> refresh() async {
    await _devices.load();
    await _reservations.load();
  }

  Future<void> updateProfile(String name, String area) async {
    final updated = await _api.updateProfile(name, area);
    _session.updateUser(updated);
    // A zona mudou: as distâncias do catálogo também.
    await _devices.load();
    notifyListeners();
  }

  void logout() {
    _session.clear();
    _favorites.reset();
    _drafts.reset();
    notifyListeners();
  }

  Future<void> deleteAccount() async {
    await _api.deleteAccount();
    logout();
  }

  /// Depois de entrar, carrega os dados do servidor e os do telemóvel.
  Future<void> _loadUserData() async {
    await refresh();
    try {
      await _favorites.load();
      await _drafts.load();
    } catch (_) {
      // Se o SQLite falhar, a app continua a funcionar sem favoritos.
    }
    notifyListeners();
  }
}
