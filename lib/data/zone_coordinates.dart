import 'package:latlong2/latlong.dart';
import 'package:share_it/models/device_listing.dart';

const _zones = {
  'campo de ourique': LatLng(38.7180, -9.1660),
  'campo grande': LatLng(38.7600, -9.1570),
  'avenidas novas': LatLng(38.7370, -9.1480),
  'alvalade': LatLng(38.7530, -9.1440),
  'areeiro': LatLng(38.7420, -9.1340),
  'benfica': LatLng(38.7510, -9.2000),
  'lumiar': LatLng(38.7720, -9.1600),
  'olivais': LatLng(38.7700, -9.1150),
  'odivelas': LatLng(38.7930, -9.1830),
  'loures': LatLng(38.8309, -9.1685),
  'amadora': LatLng(38.7538, -9.2308),
  'almada': LatLng(38.6790, -9.1569),
  'seixal': LatLng(38.6400, -9.1000),
  'barreiro': LatLng(38.6630, -9.0720),
  'oeiras': LatLng(38.6970, -9.3017),
  'cascais': LatLng(38.6979, -9.4215),
  'sintra': LatLng(38.8029, -9.3817),
  'setubal': LatLng(38.5244, -8.8882),
  'porto': LatLng(41.1579, -8.6291),
  'coimbra': LatLng(40.2033, -8.4103),
  'braga': LatLng(41.5454, -8.4265),
  'faro': LatLng(37.0194, -7.9304),
  'lisboa': LatLng(38.7223, -9.1393),
};

const lisbonCenter = LatLng(38.7223, -9.1393);

String _fold(String text) {
  const accents = {
    'á': 'a', 'à': 'a', 'ã': 'a', 'â': 'a',
    'é': 'e', 'ê': 'e', 'í': 'i',
    'ó': 'o', 'ô': 'o', 'õ': 'o', 'ú': 'u', 'ç': 'c',
  };
  var result = text.toLowerCase();
  accents.forEach((from, to) => result = result.replaceAll(from, to));
  return result;
}

LatLng coordinatesFor(DeviceListing device) {
  final area = _fold(device.area);
  var base = lisbonCenter;
  for (final zone in _zones.keys) {
    if (area.contains(zone)) {
      base = _zones[zone]!;
      break;
    }
  }

  final seed = device.id.hashCode.abs();
  final dLat = ((seed % 11) - 5) * 0.0012;
  final dLng = (((seed ~/ 11) % 11) - 5) * 0.0015;
  return LatLng(base.latitude + dLat, base.longitude + dLng);
}

/// Coordenadas de uma zona pelo nome (ex.: "Benfica"), ou null se não for conhecida.
LatLng? coordinatesForArea(String area) {
  final folded = _fold(area);
  for (final zone in _zones.keys) {
    if (folded.contains(zone)) return _zones[zone];
  }
  return null;
}

/// A zona da lista que fica mais perto do ponto (ex.: posição do GPS).
String? nearestArea(LatLng point, List<String> areas) {
  const distance = Distance();
  String? best;
  var bestMeters = double.infinity;
  for (final area in areas) {
    final coords = coordinatesForArea(area);
    if (coords == null) continue;
    final meters = distance.as(LengthUnit.Meter, point, coords);
    if (meters < bestMeters) {
      bestMeters = meters;
      best = area;
    }
  }
  return best;
}
