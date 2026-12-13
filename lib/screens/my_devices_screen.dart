import 'package:flutter/material.dart';
import 'package:share_it/app_scope.dart';
import 'package:share_it/controllers/device_controller.dart';
import 'package:share_it/controllers/draft_controller.dart';
import 'package:share_it/controllers/reservation_controller.dart';
import 'package:share_it/data/api_client.dart';
import 'package:share_it/models/device_listing.dart';
import 'package:share_it/screens/device_detail_screen.dart';
import 'package:share_it/screens/drafts_screen.dart';
import 'package:share_it/screens/publish_device_screen.dart';
import 'package:share_it/theme/app_colors.dart';
import 'package:share_it/widgets/app_buttons.dart';
import 'package:share_it/widgets/device_card.dart';
import 'package:share_it/widgets/empty_message.dart';
import 'package:share_it/widgets/messages.dart';
import 'package:share_it/widgets/status_chip.dart';

class MyDevicesScreen extends StatefulWidget {
  final DeviceController devices;
  final ReservationController reservations;

  const MyDevicesScreen({
    super.key,
    required this.devices,
    required this.reservations,
  });

  @override
  State<MyDevicesScreen> createState() => _MyDevicesScreenState();
}

class _MyDevicesScreenState extends State<MyDevicesScreen> {
  DraftController? drafts;

  @override
  void initState() {
    super.initState();
    widget.devices.addListener(refresh);
    widget.reservations.addListener(refresh);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (drafts == null) {
      final controller = AppScope.of(context).drafts;
      controller.addListener(refresh);
      drafts = controller;
    }
  }

  void refresh() => setState(() {});

  @override
  void dispose() {
    widget.devices.removeListener(refresh);
    widget.reservations.removeListener(refresh);
    drafts?.removeListener(refresh);
    super.dispose();
  }

  Future<void> reload() async {
    try {
      await AppScope.of(context).auth.refresh();
    } on ApiException catch (error) {
      if (!mounted) return;
      showError(context, error.message);
    }
  }

  void openDrafts() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const DraftsScreen()),
    );
  }

  Future<void> addDevice() async {
    final name = await Navigator.push<String>(
      context,
      MaterialPageRoute<String>(
        builder: (context) => PublishDeviceScreen(devices: widget.devices),
      ),
    );
    if (!mounted) return;
    if (name != null) showSuccess(context, '«$name» foi publicado.');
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

  @override
  Widget build(BuildContext context) {
    final myDevices = widget.devices.myDevices;
    final draftCount = drafts?.count ?? 0;

    return Column(
      children: [
        Expanded(
          child: myDevices.isEmpty
              ? const EmptyMessage(
                  icon: Icons.desktop_windows_outlined,
                  title: 'Ainda não publicou nenhum aparelho.',
                  message: 'Toque em «Adicionar aparelho» para começar.',
                )
              : RefreshIndicator(
                onRefresh: reload,
                child: ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(16),
                  itemCount: myDevices.length,
                  itemBuilder: (context, index) {
                    final device = myDevices[index];
                    final reserved = widget.reservations.isReserved(device.id);
                    return DeviceCard(
                      device: device,
                      badge: reserved
                          ? const StatusChip(
                              label: 'Reservado',
                              icon: Icons.schedule,
                              color: AppColors.warning,
                              background: AppColors.warningLight,
                            )
                          : const StatusChip(
                              label: 'Disponível',
                              icon: Icons.check,
                              color: AppColors.success,
                              background: AppColors.successLight,
                            ),
                      onTap: () => openDevice(device),
                    );
                  },
                ),
              ),
        ),
        BottomActions(
          children: [
            if (draftCount > 0) ...[
              SecondaryButton(
                label: draftCount == 1 ? '1 rascunho' : '$draftCount rascunhos',
                onPressed: openDrafts,
              ),
              const SizedBox(height: 8),
            ],
            PrimaryButton(label: 'Adicionar aparelho', onPressed: addDevice),
          ],
        ),
      ],
    );
  }
}
