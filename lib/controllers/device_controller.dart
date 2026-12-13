import 'package:flutter/foundation.dart';
import 'package:share_it/data/api_client.dart';
import 'package:share_it/data/options.dart';
import 'package:share_it/data/preferences_store.dart';
import 'package:share_it/data/session.dart';
import 'package:share_it/models/device_listing.dart';
import 'package:share_it/models/device_review.dart';
import 'package:share_it/models/picked_photo.dart';

class DeviceController extends ChangeNotifier {
  final ApiClient _api;
  final Session _session;
  final PreferencesStore _prefs;
  final List<DeviceListing> _devices = [];
  List<String> _categories = [];

  String _category = allCategories;
  String _distance = anyDistance;
  String _query = '';
  String _viewMode = viewList;

  DeviceController({
    required ApiClient api,
    required Session session,
    required PreferencesStore prefs,
  }) : _api = api,
       _session = session,
       _prefs = prefs;

  String get category => _category;
  String get distance => _distance;
  String get query => _query;
  String get viewMode => _viewMode;
  List<String> get categories => List.unmodifiable(_categories);
  List<String> get categoryValues => [allCategories, ..._categories];

  double? get _maxKm {
    if (_distance == 'Até 1 km') return 1;
    if (_distance == 'Até 2 km') return 2;
    if (_distance == 'Até 5 km') return 5;
    return null;
  }

  List<DeviceListing> get filteredDevices {
    final maxKm = _maxKm;
    final me = _session.user?.id;
    return _devices.where((d) {
      final notMine = d.ownerId != me;
      final okCategory = _category == allCategories || d.category == _category;
      final okDistance = maxKm == null || d.distanceKm <= maxKm;
      return notMine && okCategory && okDistance && d.matches(_query);
    }).toList();
  }

  List<DeviceListing> get myDevices =>
      _devices.where((d) => d.ownerId == _session.user?.id).toList();

  /// O aparelho com este id, ou null se já não estiver no catálogo.
  DeviceListing? byId(String id) {
    for (final device in _devices) {
      if (device.id == id) return device;
    }
    return null;
  }

  int suggestedPrice(String category) {
    var sum = 0;
    var count = 0;
    for (final d in _devices) {
      if (d.category == category) {
        sum += d.pricePerDay;
        count++;
      }
    }
    if (count == 0) return 10;
    return (sum / count).round();
  }

  /// Lê os filtros guardados da última vez (shared_preferences).
  Future<void> loadSavedFilters() async {
    try {
      final category = await _prefs.category();
      final distance = await _prefs.distance();
      final view = await _prefs.viewMode();
      if (category != null) _category = category;
      if (distance != null && distanceOptions.contains(distance)) {
        _distance = distance;
      }
      if (view != null && viewModes.contains(view)) _viewMode = view;
    } catch (_) {
      // Sem armazenamento: ficam os filtros por defeito.
    }
    notifyListeners();
  }

  Future<void> load() async {
    final listed = await _api.fetchDevices();
    final categories = await _api.fetchCategories();
    _devices
      ..clear()
      ..addAll(listed);
    _categories = categories;
    if (_category != allCategories && !_categories.contains(_category)) {
      _category = allCategories;
    }
    notifyListeners();
  }

  void selectCategory(String category) {
    _category = category;
    notifyListeners();
    _quietly(_prefs.saveCategory(category));
  }

  void selectDistance(String distance) {
    _distance = distance;
    notifyListeners();
    _quietly(_prefs.saveDistance(distance));
  }

  void search(String query) {
    _query = query;
    notifyListeners();
  }

  void changeViewMode(String mode) {
    _viewMode = mode;
    notifyListeners();
    _quietly(_prefs.saveViewMode(mode));
  }

  /// Guarda a preferência sem bloquear o ecrã; se falhar, não faz mal.
  Future<void> _quietly(Future<void> write) async {
    try {
      await write;
    } catch (_) {}
  }

  /// Envia as fotografias uma a uma. Devolve quantas falharam
  /// (o anúncio fica publicado na mesma).
  Future<int> _uploadPhotos(String deviceId, List<PickedPhoto> photos) async {
    var failed = 0;
    for (final photo in photos) {
      try {
        await _api.uploadPhoto(deviceId, photo);
      } on ApiException {
        failed++;
      }
    }
    return failed;
  }

  /// Publica o aparelho e as fotografias. Devolve quantas fotografias falharam.
  Future<int> publish({
    required String brand,
    required String name,
    required String category,
    required int pricePerDay,
    required String area,
    required String condition,
    required String description,
    List<PickedPhoto> photos = const [],
  }) async {
    final id = await _api.createDevice(
      brand: brand,
      name: name,
      category: category,
      condition: condition,
      description: description,
      pricePerDay: pricePerDay,
      area: area,
    );
    final failed = await _uploadPhotos(id, photos);
    await load();
    return failed;
  }

  /// Guarda as alterações do anúncio, apaga as fotografias retiradas e
  /// envia as novas. Devolve quantas fotografias novas falharam.
  Future<int> update(
    String id, {
    required String brand,
    required String name,
    required String category,
    required int pricePerDay,
    required String area,
    required String condition,
    required String description,
    List<PickedPhoto> newPhotos = const [],
    List<String> removedPhotoIds = const [],
  }) async {
    await _api.updateDevice(
      id,
      brand: brand,
      name: name,
      category: category,
      condition: condition,
      description: description,
      pricePerDay: pricePerDay,
      area: area,
    );
    for (final photoId in removedPhotoIds) {
      await _api.deletePhoto(id, photoId);
    }
    final failed = await _uploadPhotos(id, newPhotos);
    await load();
    return failed;
  }

  /// Opiniões de quem já alugou este aparelho.
  Future<List<DeviceReview>> reviews(String deviceId) =>
      _api.fetchReviews(deviceId);

  Future<void> delete(String id) async {
    await _api.deleteDevice(id);
    await load();
  }
}
