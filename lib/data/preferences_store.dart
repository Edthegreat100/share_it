import 'package:shared_preferences/shared_preferences.dart';

/// Preferências simples guardadas no telemóvel com shared_preferences
/// (pares chave/valor, Aula 08). Não guarda a palavra-passe nem o token.
class PreferencesStore {
  SharedPreferencesAsync? _instance;

  // Criado só quando é preciso (nos testes não existe armazenamento).
  SharedPreferencesAsync get _prefs => _instance ??= SharedPreferencesAsync();

  static const _rememberedEmail = 'emailLembrado';
  static const _notifications = 'receberNotificacoes';
  static const _category = 'filtroCategoria';
  static const _distance = 'filtroDistancia';
  static const _viewMode = 'vistaExplorar';

  Future<String?> rememberedEmail() async =>
      _prefs.getString(_rememberedEmail);

  Future<void> saveRememberedEmail(String? email) async {
    if (email == null || email.isEmpty) {
      await _prefs.remove(_rememberedEmail);
    } else {
      await _prefs.setString(_rememberedEmail, email);
    }
  }

  Future<bool> notifications() async =>
      await _prefs.getBool(_notifications) ?? true;

  Future<void> saveNotifications(bool value) async =>
      _prefs.setBool(_notifications, value);

  Future<String?> category() async => _prefs.getString(_category);

  Future<String?> distance() async => _prefs.getString(_distance);

  Future<String?> viewMode() async => _prefs.getString(_viewMode);

  Future<void> saveCategory(String value) async =>
      _prefs.setString(_category, value);

  Future<void> saveDistance(String value) async =>
      _prefs.setString(_distance, value);

  Future<void> saveViewMode(String value) async =>
      _prefs.setString(_viewMode, value);

  /// Apaga todas as preferências desta app.
  Future<void> clear() async => _prefs.clear();
}
