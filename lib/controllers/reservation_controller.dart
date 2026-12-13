import 'package:flutter/foundation.dart';
import 'package:share_it/data/api_client.dart';
import 'package:share_it/models/device_listing.dart';
import 'package:share_it/models/reservation.dart';

class ReservationController extends ChangeNotifier {
  final ApiClient _api;
  final List<Reservation> _reservations = [];

  ReservationController({required this._api});

  List<Reservation> get asRenter =>
      _reservations.where((r) => r.isRenter).toList();

  List<Reservation> get asOwner =>
      _reservations.where((r) => !r.isRenter).toList();

  int get pendingRequests =>
      asOwner.where((r) => r.status == statusPending).length;

  Reservation byId(String id) => _reservations.firstWhere((r) => r.id == id);

  bool isReserved(String deviceId) => _reservations.any(
    (r) =>
        r.device.id == deviceId &&
        (r.status == statusConfirmed || r.status == statusOngoing),
  );

  Future<void> load() async {
    final listed = await _api.fetchReservations();
    _reservations
      ..clear()
      ..addAll(listed);
    notifyListeners();
  }

  Future<void> request(DeviceListing device, int startDay, int days) async {
    await _api.requestReservation(device.id, startDay, days);
    await load();
  }

  Future<void> cancel(String id) =>
      _api.cancelReservation(id).then((_) => load());

  Future<void> accept(String id) =>
      _api.acceptReservation(id).then((_) => load());

  Future<void> decline(String id) =>
      _api.declineReservation(id).then((_) => load());

  bool isValidCode(String id, String typedCode, {bool returning = false}) =>
      byId(id).manualCode(returning: returning).toUpperCase() ==
      typedCode.trim().toUpperCase();

  Future<void> confirmPickup(String id, String condition) {
    final code = byId(id).manualCode(returning: false);
    return _api.confirmPickup(id, code, condition).then((_) => load());
  }

  /// Quem alugou avalia o aparelho (1 a 5 estrelas e um comentário opcional).
  Future<void> rate(String id, int stars, String comment) =>
      _api.rateReservation(id, stars, comment).then((_) => load());

  Future<void> confirmReturn(String id, String condition) {
    final code = byId(id).manualCode(returning: true);
    return _api.confirmReturn(id, code, condition).then((_) => load());
  }
}
