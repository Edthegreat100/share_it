import 'package:flutter/foundation.dart';
import 'package:latlong2/latlong.dart';
import 'package:share_it/data/location_service.dart';
import 'package:share_it/data/zone_coordinates.dart';

/// Localização do utilizador: a última posição lida e a zona mais próxima.
/// O servidor continua a usar só a zona aproximada (RGPD): o GPS não é enviado.
class LocationController extends ChangeNotifier {
  final LocationService _service;
  LatLng? _position;
  bool _loading = false;

  LocationController({required LocationService service}) : _service = service;

  LatLng? get position => _position;
  bool get loading => _loading;

  /// Lê a posição atual. Lança LocationException se não for possível.
  Future<LatLng> locate() async {
    _loading = true;
    notifyListeners();
    try {
      final point = await _service.currentPosition();
      _position = point;
      return point;
    } catch (error) {
      if (error is LocationException) rethrow;
      throw LocationException('Não foi possível obter a localização.');
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  /// A zona da lista mais perto da posição atual.
  Future<String?> nearestAreaFrom(List<String> areas) async {
    final point = await locate();
    return nearestArea(point, areas);
  }
}
