import 'package:share_it/models/device_listing.dart';

/// Um aparelho guardado nos favoritos do telemóvel (tabela `favoritos`).
/// Guarda uma cópia dos dados principais para a lista abrir sem servidor.
class FavoriteDevice {
  final String userId;
  final String deviceId;
  final String name;
  final String category;
  final int pricePerDay;
  final String area;
  final DateTime savedAt;

  const FavoriteDevice({
    required this.userId,
    required this.deviceId,
    required this.name,
    required this.category,
    required this.pricePerDay,
    required this.area,
    required this.savedAt,
  });

  factory FavoriteDevice.fromDevice(String userId, DeviceListing device) {
    return FavoriteDevice(
      userId: userId,
      deviceId: device.id,
      name: device.name,
      category: device.category,
      pricePerDay: device.pricePerDay,
      area: device.area,
      savedAt: DateTime.now(),
    );
  }

  /// Uma linha da tabela passa a ser um objeto FavoriteDevice.
  factory FavoriteDevice.fromMap(Map<String, Object?> mapa) {
    return FavoriteDevice(
      userId: mapa['utilizador_id'] as String,
      deviceId: mapa['dispositivo_id'] as String,
      name: mapa['nome'] as String,
      category: mapa['categoria'] as String,
      pricePerDay: mapa['preco_dia'] as int,
      area: mapa['zona'] as String,
      savedAt: DateTime.parse(mapa['guardado_em'] as String),
    );
  }

  Map<String, Object?> toMap() {
    return {
      'utilizador_id': userId,
      'dispositivo_id': deviceId,
      'nome': name,
      'categoria': category,
      'preco_dia': pricePerDay,
      'zona': area,
      'guardado_em': savedAt.toIso8601String(),
    };
  }

  String get priceLabel => '$pricePerDay € / dia';
}
