import 'package:flutter/foundation.dart';
import 'package:share_it/data/preferences_store.dart';

/// Preferências do utilizador guardadas com shared_preferences:
/// o email lembrado no login e o interruptor das notificações.
class SettingsController extends ChangeNotifier {
  final PreferencesStore _store;

  String? _rememberedEmail;
  bool _notifications = true;

  SettingsController({required PreferencesStore store}) : _store = store;

  String? get rememberedEmail => _rememberedEmail;
  bool get notifications => _notifications;

  /// Lido no arranque da app (initState do ShareItApp).
  Future<void> load() async {
    try {
      _rememberedEmail = await _store.rememberedEmail();
      _notifications = await _store.notifications();
    } catch (_) {
      // Sem armazenamento (ex.: testes): ficam os valores por defeito.
    }
    notifyListeners();
  }

  Future<void> rememberEmail(String? email) async {
    _rememberedEmail = email;
    notifyListeners();
    try {
      await _store.saveRememberedEmail(email);
    } catch (_) {}
  }

  Future<void> changeNotifications(bool value) async {
    _notifications = value;
    notifyListeners();
    try {
      await _store.saveNotifications(value);
    } catch (_) {}
  }

  /// Apaga as preferências guardadas e volta aos valores por defeito.
  Future<void> clear() async {
    await _store.clear();
    _rememberedEmail = null;
    _notifications = true;
    notifyListeners();
  }
}
