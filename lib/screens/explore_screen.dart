import 'package:flutter/material.dart';
import 'package:share_it/app_scope.dart';
import 'package:share_it/controllers/device_controller.dart';
import 'package:share_it/controllers/favorites_controller.dart';
import 'package:share_it/controllers/reservation_controller.dart';
import 'package:share_it/data/api_client.dart';
import 'package:share_it/data/options.dart';
import 'package:share_it/models/device_listing.dart';
import 'package:share_it/screens/device_detail_screen.dart';
import 'package:share_it/theme/app_text.dart';
import 'package:share_it/widgets/device_card.dart';
import 'package:share_it/widgets/device_map.dart';
import 'package:share_it/widgets/dropdown_items.dart';
import 'package:share_it/widgets/empty_message.dart';
import 'package:share_it/widgets/favorite_actions.dart';
import 'package:share_it/widgets/filter_chips.dart';
import 'package:share_it/widgets/grid_card.dart';
import 'package:share_it/widgets/messages.dart';
import 'package:share_it/widgets/tab_button.dart';

class ExploreScreen extends StatefulWidget {
  final DeviceController devices;
  final ReservationController reservations;

  const ExploreScreen({
    super.key,
    required this.devices,
    required this.reservations,
  });

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final searchController = TextEditingController();
  FavoritesController? favorites;

  @override
  void initState() {
    super.initState();
    searchController.text = widget.devices.query;
    widget.devices.addListener(refresh);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // O controlador dos favoritos vem do AppScope (só disponível aqui).
    if (favorites == null) {
      final scopeFavorites = AppScope.of(context).favorites;
      scopeFavorites.addListener(refresh);
      favorites = scopeFavorites;
    }
  }

  void refresh() => setState(() {});

  @override
  void dispose() {
    widget.devices.removeListener(refresh);
    favorites?.removeListener(refresh);
    searchController.dispose();
    super.dispose();
  }

  /// Puxar para baixo: volta a pedir os aparelhos ao servidor.
  Future<void> reload() async {
    try {
      await AppScope.of(context).auth.refresh();
    } on ApiException catch (error) {
      if (!mounted) return;
      showError(context, error.message);
    }
  }

  Future<void> openDevice(DeviceListing device) async {
    final message = await Navigator.push<String>(
      context,
      MaterialPageRoute<String>(
        builder: (context) => DeviceDetailScreen(
          device: device,
          reservations: widget.reservations,
        ),
      ),
    );
    if (!mounted) return;
    if (message != null) showSuccess(context, message);
  }

  bool isFavorite(DeviceListing device) =>
      favorites?.isFavorite(device.id) ?? false;

  @override
  Widget build(BuildContext context) {
    final devices = widget.devices;
    final results = devices.filteredDevices;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: TextField(
            controller: searchController,
            onChanged: devices.search,
            decoration: const InputDecoration(
              hintText: 'Pesquisar aparelhos',
              prefixIcon: Icon(Icons.search),
            ),
          ),
        ),
        FilterChips(
          values: devices.categoryValues,
          labels: devices.categoryValues,
          selected: devices.category,
          onSelected: devices.selectCategory,
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: DropdownButtonFormField<String>(
            initialValue: devices.distance,
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.near_me_outlined),
            ),
            items: dropdownItems(distanceOptions),
            onChanged: (value) {
              if (value != null) devices.selectDistance(value);
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  results.length == 1
                      ? '1 aparelho'
                      : '${results.length} aparelhos',
                  style: AppText.caption,
                ),
              ),
              for (final mode in viewModes) ...[
                const SizedBox(width: 8),
                TabButton(
                  label: mode,
                  selected: devices.viewMode == mode,
                  onPressed: () => devices.changeViewMode(mode),
                ),
              ],
            ],
          ),
        ),
        Expanded(child: buildResults(results)),
      ],
    );
  }

  Widget buildResults(List<DeviceListing> results) {
    if (results.isEmpty) {
      // Dentro de uma ListView para também se poder puxar para atualizar.
      return RefreshIndicator(
        onRefresh: reload,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: const [
            SizedBox(height: 48),
            EmptyMessage(
              icon: Icons.search_off,
              title: 'Nenhum aparelho encontrado',
              message:
                  'Experimente outra categoria, distância ou pesquisa. '
                  'Puxe para baixo para atualizar.',
            ),
          ],
        ),
      );
    }

    final mode = widget.devices.viewMode;
    if (mode == viewMap) {
      return DeviceMap(devices: results, onOpen: openDevice);
    }

    if (mode == viewGrid) {
      return RefreshIndicator(
        onRefresh: reload,
        child: GridView.builder(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          itemCount: results.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.75,
          ),
          itemBuilder: (context, index) {
            final device = results[index];
            return GridCard(
              category: device.category,
              title: device.name,
              subtitle: '${device.distanceLabel} · ${device.ownerName}',
              priceLabel: device.priceLabel,
              photo: device.mainPhotoUrl,
              favorite: isFavorite(device),
              onFavorite: () => toggleFavorite(context, device),
              onTap: () => openDevice(device),
            );
          },
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: reload,
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: results.length,
        itemBuilder: (context, index) {
          final device = results[index];
          return DeviceCard(
            device: device,
            favorite: isFavorite(device),
            onFavorite: () => toggleFavorite(context, device),
            onTap: () => openDevice(device),
          );
        },
      ),
    );
  }
}
