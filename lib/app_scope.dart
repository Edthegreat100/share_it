import 'package:flutter/widgets.dart';
import 'package:share_it/controllers/auth_controller.dart';
import 'package:share_it/controllers/device_controller.dart';
import 'package:share_it/controllers/draft_controller.dart';
import 'package:share_it/controllers/favorites_controller.dart';
import 'package:share_it/controllers/location_controller.dart';
import 'package:share_it/controllers/reservation_controller.dart';
import 'package:share_it/controllers/settings_controller.dart';

/// Dá acesso aos controladores a partir de qualquer ecrã.
/// Os ecrãs só falam com os controladores (MVC); nunca com a API nem com o SQLite.
class AppScope extends InheritedWidget {
  final AuthController auth;
  final DeviceController devices;
  final ReservationController reservations;
  final FavoritesController favorites;
  final DraftController drafts;
  final SettingsController settings;
  final LocationController location;

  const AppScope({
    super.key,
    required this.auth,
    required this.devices,
    required this.reservations,
    required this.favorites,
    required this.drafts,
    required this.settings,
    required this.location,
    required super.child,
  });

  static AppScope of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'AppScope em falta');
    return scope!;
  }

  @override
  bool updateShouldNotify(AppScope oldWidget) => false;
}
