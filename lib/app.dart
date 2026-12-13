import 'package:flutter/material.dart';
import 'package:share_it/app_scope.dart';
import 'package:share_it/controllers/auth_controller.dart';
import 'package:share_it/controllers/device_controller.dart';
import 'package:share_it/controllers/draft_controller.dart';
import 'package:share_it/controllers/favorites_controller.dart';
import 'package:share_it/controllers/location_controller.dart';
import 'package:share_it/controllers/reservation_controller.dart';
import 'package:share_it/controllers/settings_controller.dart';
import 'package:share_it/data/api_client.dart';
import 'package:share_it/data/local_database.dart';
import 'package:share_it/data/location_service.dart';
import 'package:share_it/data/preferences_store.dart';
import 'package:share_it/data/session.dart';
import 'package:share_it/screens/login_screen.dart';
import 'package:share_it/screens/main_shell.dart';
import 'package:share_it/screens/register_screen.dart';
import 'package:share_it/screens/welcome_screen.dart';
import 'package:share_it/theme/app_theme.dart';

class ShareItApp extends StatefulWidget {
  const ShareItApp({super.key});

  @override
  State<ShareItApp> createState() => _ShareItAppState();
}

class _ShareItAppState extends State<ShareItApp> {
  final session = Session();
  final prefs = PreferencesStore();
  final localDb = LocalDatabase();
  late final ApiClient api = ApiClient(session);
  late final DeviceController devices = DeviceController(
    api: api,
    session: session,
    prefs: prefs,
  );
  late final ReservationController reservations = ReservationController(
    api: api,
  );
  late final FavoritesController favorites = FavoritesController(
    database: localDb,
    session: session,
  );
  late final DraftController drafts = DraftController(
    database: localDb,
    session: session,
  );
  late final SettingsController settings = SettingsController(store: prefs);
  late final LocationController location = LocationController(
    service: LocationService(),
  );
  late final AuthController auth = AuthController(
    api: api,
    session: session,
    devices: devices,
    reservations: reservations,
    favorites: favorites,
    drafts: drafts,
  );

  @override
  void initState() {
    super.initState();
    // Leitura no arranque: o que ficou guardado da última vez.
    settings.load();
    devices.loadSavedFilters();
  }

  @override
  void dispose() {
    auth.dispose();
    devices.dispose();
    reservations.dispose();
    favorites.dispose();
    drafts.dispose();
    settings.dispose();
    location.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScope(
      auth: auth,
      devices: devices,
      reservations: reservations,
      favorites: favorites,
      drafts: drafts,
      settings: settings,
      location: location,
      child: MaterialApp(
        title: 'Share IT',
        debugShowCheckedModeBanner: false,
        theme: buildAppTheme(),
        initialRoute: '/',
        routes: {
          '/': (context) => const WelcomeScreen(),
          '/login': (context) => const LoginScreen(),
          '/registo': (context) => const RegisterScreen(),
          '/inicio': (context) =>
              MainShell(devices: devices, reservations: reservations),
        },
      ),
    );
  }
}
