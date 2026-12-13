import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:share_it/app_scope.dart';
import 'package:share_it/data/location_service.dart';
import 'package:share_it/data/zone_coordinates.dart';
import 'package:share_it/models/device_listing.dart';
import 'package:share_it/theme/app_colors.dart';
import 'package:share_it/theme/app_text.dart';
import 'package:share_it/widgets/app_buttons.dart';
import 'package:share_it/widgets/device_card.dart';
import 'package:share_it/widgets/messages.dart';

class DeviceMap extends StatefulWidget {
  final List<DeviceListing> devices;
  final void Function(DeviceListing device) onOpen;

  const DeviceMap({super.key, required this.devices, required this.onOpen});

  @override
  State<DeviceMap> createState() => _DeviceMapState();
}

class _DeviceMapState extends State<DeviceMap> {
  int selected = 0;
  final mapController = MapController();
  LatLng? myPosition;

  /// Centra o mapa na posição do telemóvel (GPS).
  Future<void> goToMyLocation() async {
    try {
      final point = await AppScope.of(context).location.locate();
      if (!mounted) return;
      setState(() => myPosition = point);
      mapController.move(point, 14);
    } on LocationException catch (error) {
      if (!mounted) return;
      showError(context, error.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final devices = widget.devices;
    if (selected >= devices.length) selected = 0;
    final chosen = devices[selected];
    final verified = chosen.verifiedOwner ? ' · Perfil verificado' : '';

    final points = <LatLng>[];
    final markers = <Marker>[];
    for (var i = 0; i < devices.length; i++) {
      final point = coordinatesFor(devices[i]);
      points.add(point);
      markers.add(
        Marker(
          point: point,
          width: 88,
          height: 44,
          child: ElevatedButton(
            onPressed: () => setState(() => selected = i),
            style: ElevatedButton.styleFrom(
              backgroundColor: i == selected ? AppColors.primaryDark : null,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              minimumSize: const Size(0, 36),
            ),
            child: Text('${devices[i].pricePerDay} €'),
          ),
        ),
      );
    }

    final me = myPosition;
    if (me != null) {
      markers.add(
        Marker(
          point: me,
          width: 28,
          height: 28,
          child: const Icon(Icons.my_location, color: AppColors.primary, size: 28),
        ),
      );
    }

    return Stack(
      children: [
        FlutterMap(
          key: ValueKey(devices.map((d) => d.id).join(',')),
          mapController: mapController,
          options: MapOptions(
            initialCenter: lisbonCenter,
            initialZoom: 12,
            initialCameraFit: CameraFit.coordinates(
              coordinates: points,
              padding: const EdgeInsets.fromLTRB(48, 48, 48, 220),
              maxZoom: 15,
            ),
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.example.share_it',
            ),
            MarkerLayer(markers: markers),
            const SimpleAttributionWidget(
              source: Text('OpenStreetMap contributors'),
              alignment: Alignment.topRight,
            ),
          ],
        ),
        Positioned(
          left: 12,
          top: 12,
          child: FloatingActionButton.small(
            heroTag: 'minha-localizacao',
            tooltip: 'A minha localização',
            backgroundColor: Colors.white,
            foregroundColor: AppColors.primary,
            onPressed: goToMyLocation,
            child: const Icon(Icons.my_location),
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    DeviceThumbnail(
                      category: chosen.category,
                      size: 64,
                      photo: chosen.mainPhotoUrl,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(chosen.name, style: AppText.title3),
                          Text(
                            '${chosen.category} · ${chosen.ownerName}$verified',
                            style: AppText.caption,
                          ),
                          Text('Zona: ${chosen.area}', style: AppText.caption),
                          const SizedBox(height: 4),
                          PriceRow(device: chosen),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                PrimaryButton(
                  label: 'Ver detalhes',
                  onPressed: () => widget.onOpen(chosen),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
