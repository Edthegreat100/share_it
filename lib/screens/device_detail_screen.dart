import 'package:flutter/material.dart';
import 'package:share_it/app_scope.dart';
import 'package:share_it/controllers/reservation_controller.dart';
import 'package:share_it/data/api_client.dart';
import 'package:share_it/models/device_listing.dart';
import 'package:share_it/models/device_review.dart';
import 'package:share_it/models/reservation.dart';
import 'package:share_it/screens/publish_device_screen.dart';
import 'package:share_it/screens/reservation_request_screen.dart';
import 'package:share_it/theme/app_colors.dart';
import 'package:share_it/theme/app_text.dart';
import 'package:share_it/widgets/app_buttons.dart';
import 'package:share_it/widgets/availability_calendar.dart';
import 'package:share_it/widgets/device_card.dart';
import 'package:share_it/widgets/favorite_actions.dart';
import 'package:share_it/widgets/info_tile.dart';
import 'package:share_it/widgets/messages.dart';
import 'package:share_it/widgets/owner_info.dart';
import 'package:share_it/widgets/price_bar.dart';

class DeviceDetailScreen extends StatefulWidget {
  final DeviceListing device;
  final ReservationController reservations;

  const DeviceDetailScreen({
    super.key,
    required this.device,
    required this.reservations,
  });

  @override
  State<DeviceDetailScreen> createState() => _DeviceDetailScreenState();
}

class _DeviceDetailScreenState extends State<DeviceDetailScreen> {
  int? firstDay;
  int? lastDay;
  int photoIndex = 0;
  Future<List<DeviceReview>>? reviews;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // As opiniões são pedidas ao servidor uma vez, quando o ecrã abre.
    reviews ??= AppScope.of(context).devices.reviews(widget.device.id);
  }

  bool get isMine =>
      widget.device.ownerId == AppScope.of(context).auth.user?.id;

  int get days {
    final first = firstDay;
    final last = lastDay;
    if (first == null || last == null) return 0;
    return last - first + 1;
  }

  void onDayPressed(int day) {
    final first = firstDay;
    if (first != null && lastDay == first && day > first) {
      if (widget.device.isRangeFree(first, day)) {
        setState(() => lastDay = day);
      } else {
        showError(
          context,
          'Há dias ocupados nesse intervalo. Escolha outras datas.',
        );
      }
      return;
    }
    setState(() {
      firstDay = day;
      lastDay = day;
    });
  }

  Future<void> requestReservation() async {
    final first = firstDay;
    if (first == null) return;
    final message = await Navigator.push<String>(
      context,
      MaterialPageRoute<String>(
        builder: (context) => ReservationRequestScreen(
          device: widget.device,
          startDay: first,
          days: days,
          reservations: widget.reservations,
        ),
      ),
    );
    if (!mounted) return;
    if (message != null) Navigator.pop(context, message);
  }

  /// O dono abre o mesmo formulário de publicar, já preenchido.
  Future<void> editDevice() async {
    final devices = AppScope.of(context).devices;
    final name = await Navigator.push<String>(
      context,
      MaterialPageRoute<String>(
        builder: (context) =>
            PublishDeviceScreen(devices: devices, editing: widget.device),
      ),
    );
    if (!mounted) return;
    // Os dados deste ecrã ficaram antigos: volta à lista com a mensagem.
    if (name != null) Navigator.pop(context, 'Anúncio «$name» atualizado.');
  }

  Future<void> removeDevice() async {
    final device = widget.device;
    final ok = await confirmAction(
      context,
      title: 'Remover anúncio?',
      message:
          '«${device.name}» deixa de aparecer no Explorar. '
          'Esta ação não pode ser desfeita.',
      confirmLabel: 'Remover anúncio',
      danger: true,
    );
    if (!ok || !mounted) return;
    try {
      await AppScope.of(context).devices.delete(device.id);
    } on ApiException catch (error) {
      if (!mounted) return;
      showError(context, error.message);
      return;
    }
    if (!mounted) return;
    Navigator.pop(context, 'Anúncio «${device.name}» removido.');
  }

  /// Fotografias do aparelho (desliza para o lado) ou o ícone da categoria.
  Widget buildGallery(DeviceListing device) {
    final photos = device.photos;
    return Container(
      height: 220,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: photos.isEmpty
          ? DevicePhotoView(category: device.category, iconSize: 72)
          : Stack(
              children: [
                PageView.builder(
                  itemCount: photos.length,
                  onPageChanged: (index) => setState(() => photoIndex = index),
                  itemBuilder: (context, index) => DevicePhotoView(
                    category: device.category,
                    url: photos[index].url,
                    iconSize: 72,
                  ),
                ),
                if (photos.length > 1)
                  Positioned(
                    right: 12,
                    bottom: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${photoIndex + 1}/${photos.length}',
                        style: AppText.caption,
                      ),
                    ),
                  ),
              ],
            ),
    );
  }

  /// Opiniões de quem já alugou (pedidas ao servidor quando o ecrã abre).
  Widget buildReviews() {
    return FutureBuilder<List<DeviceReview>>(
      future: reviews,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const SizedBox.shrink();
        }
        final list = snapshot.data ?? const <DeviceReview>[];
        if (snapshot.hasError || list.isEmpty) return const SizedBox.shrink();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Opiniões', style: AppText.title2),
            const SizedBox(height: 8),
            Card(
              child: Column(
                children: [
                  for (final review in list)
                    ListTile(
                      title: Text(
                        '${review.starsLabel}  ${review.author}',
                        style: AppText.label,
                      ),
                      subtitle: Text(
                        review.comment.isEmpty
                            ? review.dateLabel
                            : '${review.comment}\n${review.dateLabel}',
                        style: AppText.body,
                      ),
                    ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final device = widget.device;
    final first = firstDay;
    final favorites = AppScope.of(context).favorites;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalhes'),
        actions: [
          if (!isMine)
            ListenableBuilder(
              listenable: favorites,
              builder: (context, _) => FavoriteButton(
                favorite: favorites.isFavorite(device.id),
                onPressed: () => toggleFavorite(context, device),
              ),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          buildGallery(device),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: Text(device.name, style: AppText.title1)),
              Text(device.priceLabel, style: AppText.title2),
            ],
          ),
          Text(
            isMine
                ? '${device.category} · ${device.area}'
                : '${device.category} · ${device.distanceLabel}',
            style: AppText.caption,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(Icons.star_outline, size: 20, color: AppColors.warning),
              const SizedBox(width: 4),
              Text(device.ratingLabel, style: AppText.caption),
            ],
          ),
          const SizedBox(height: 12),
          OwnerInfo(name: device.ownerName, verified: device.verifiedOwner),
          const SizedBox(height: 8),
          Text(device.description, style: AppText.body),
          const SizedBox(height: 8),
          Text('Estado declarado: ${device.condition}', style: AppText.body),
          const SizedBox(height: 24),
          if (!isMine) const Text('Escolha as datas', style: AppText.title2),
          if (!isMine) const SizedBox(height: 8),
          if (!isMine)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: AvailabilityCalendar(
                  device: device,
                  firstDay: firstDay,
                  lastDay: lastDay,
                  onDayPressed: onDayPressed,
                ),
              ),
            ),
          const SizedBox(height: 16),
          buildReviews(),
          const SizedBox(height: 16),
          const Text('Regras', style: AppText.title2),
          const Card(
            child: Column(
              children: [
                InfoTile(
                  icon: Icons.qr_code_2,
                  label: 'Entrega e devolução',
                  value: 'Confirmadas com QR Code. O estado do aparelho fica registado.',
                ),
                InfoTile(
                  icon: Icons.event_busy_outlined,
                  label: 'Cancelamento',
                  value: 'Grátis até 24 h antes do levantamento.',
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: isMine
          ? BottomActions(
              children: [
                SecondaryButton(
                  label: 'Editar anúncio',
                  onPressed: editDevice,
                ),
                const SizedBox(height: 8),
                DangerButton(
                  label: 'Remover anúncio',
                  onPressed: removeDevice,
                ),
              ],
            )
          : PriceBar(
              title: days == 0
                  ? device.priceLabel
                  : '${device.totalPrice(days)} €',
              subtitle: first == null
                  ? 'Escolha as datas'
                  : '${daysText(days)} · levantamento ${dayLabel(first)}',
              buttonLabel: 'Pedir reserva',
              onPressed: days == 0 ? null : requestReservation,
              note: 'Zona aproximada do levantamento: ${device.area}',
            ),
    );
  }
}
