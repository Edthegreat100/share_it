import 'dart:typed_data';

/// Uma fotografia escolhida no telemóvel, ainda por enviar ao servidor.
class PickedPhoto {
  final Uint8List bytes;

  /// jpg, png ou webp
  final String extension;

  const PickedPhoto({required this.bytes, required this.extension});
}
