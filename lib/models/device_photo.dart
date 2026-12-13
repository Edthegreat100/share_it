/// Uma fotografia de um aparelho guardada no servidor.
class DevicePhoto {
  final String id;

  /// Caminho no servidor, ex.: /uploads/dispositivos/7_ab12.jpg
  final String url;

  const DevicePhoto({required this.id, required this.url});
}
