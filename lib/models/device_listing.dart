import 'package:share_it/models/device_photo.dart';

class DeviceListing {
  final String id;
  final String name;
  final String brand;
  final String model;
  final String category;
  final String ownerId;
  final String ownerName;
  final int pricePerDay;
  final double distanceKm;

  final String area;
  final String condition;
  final String description;
  final bool verifiedOwner;
  /// Média das avaliações deste aparelho (tabela rating) e quantas são.
  final double rating;
  final int ratingCount;
  final List<DevicePhoto> photos;

  final List<int> busyDays;

  const DeviceListing({
    required this.id,
    required this.name,
    this.brand = '',
    this.model = '',
    required this.category,
    required this.ownerId,
    required this.ownerName,
    required this.pricePerDay,
    required this.distanceKm,
    required this.area,
    required this.condition,
    required this.description,
    this.verifiedOwner = false,
    this.rating = 0,
    this.ratingCount = 0,
    this.photos = const [],
    this.busyDays = const [],
  });

  String get priceLabel => '$pricePerDay € / dia';

  /// Caminho da fotografia principal, ou null se não houver.
  String? get mainPhotoUrl => photos.isEmpty ? null : photos.first.url;

  String get ratingLabel => ratingCount == 0
      ? 'Ainda sem avaliações'
      : '${rating.toStringAsFixed(1).replaceAll('.', ',')} ★ '
            '($ratingCount ${ratingCount == 1 ? 'avaliação' : 'avaliações'})';

  String get distanceLabel =>
      '${distanceKm.toStringAsFixed(1).replaceAll('.', ',')} km';

  int totalPrice(int days) => pricePerDay * days;

  bool isFree(int day) => !busyDays.contains(day);

  bool isRangeFree(int first, int last) {
    for (var day = first; day <= last; day++) {
      if (!isFree(day)) return false;
    }
    return true;
  }

  bool matches(String query) {
    final text = query.trim().toLowerCase();
    return text.isEmpty ||
        name.toLowerCase().contains(text) ||
        ownerName.toLowerCase().contains(text);
  }
}
