import 'package:share_it/models/device_listing.dart';

const statusPending = 'Pendente';
const statusConfirmed = 'Confirmada';
const statusOngoing = 'A decorrer';
const statusCompleted = 'Concluída';
const statusDeclined = 'Recusada';
const statusCancelled = 'Cancelada';

const _months = [
  'jan',
  'fev',
  'mar',
  'abr',
  'mai',
  'jun',
  'jul',
  'ago',
  'set',
  'out',
  'nov',
  'dez',
];

String dayLabel(int dayFromToday) {
  final date = DateTime.now().add(Duration(days: dayFromToday));
  return '${date.day} ${_months[date.month - 1]}';
}

String daysText(int days) => days == 1 ? '1 dia' : '$days dias';

class Reservation {
  final String id;
  final DeviceListing device;

  final bool isRenter;
  final String otherPartyName;

  final int startDay;
  final int days;
  final String status;

  final String code;
  final String? returnCode;
  final String? pickupCondition;
  final String? returnCondition;

  /// true se quem alugou já avaliou este aparelho.
  final bool alreadyRated;

  /// O servidor diz se este utilizador pode avaliar (quem alugou, depois de concluída).
  final bool canRate;

  const Reservation({
    required this.id,
    required this.device,
    required this.isRenter,
    required this.otherPartyName,
    required this.startDay,
    required this.days,
    required this.status,
    required this.code,
    this.returnCode,
    this.pickupCondition,
    this.returnCondition,
    this.alreadyRated = false,
    this.canRate = false,
  });

  String manualCode({required bool returning}) =>
      returning ? (returnCode ?? code) : code;

  int get totalPrice => device.totalPrice(days);

  String get otherPartyRole => isRenter ? 'Proprietário' : 'Arrendatário';

  String get periodLabel => days == 1
      ? dayLabel(startDay)
      : '${dayLabel(startDay)} a ${dayLabel(startDay + days - 1)}';

  String get nextStep {
    if (status == statusPending) {
      return isRenter
          ? 'Aguarde a resposta de $otherPartyName (até 24 h).'
          : 'Responda até 24 h depois do pedido: aceite ou recuse.';
    }
    if (status == statusConfirmed) {
      return isRenter
          ? 'No levantamento, mostre o código ao proprietário.'
          : 'Na entrega, leia o código do arrendatário e registe o estado.';
    }
    if (status == statusOngoing) {
      return isRenter
          ? 'Para devolver, mostre o código de devolução ao proprietário.'
          : 'Na devolução, leia o código e confira o estado do aparelho.';
    }
    if (status == statusCompleted) {
      return 'Reserva concluída. O estado ficou registado na entrega e na devolução.';
    }
    if (status == statusDeclined) {
      return isRenter
          ? 'O pedido foi recusado. Procure outro aparelho.'
          : 'Recusou este pedido.';
    }
    return 'Esta reserva foi cancelada.';
  }

  Reservation copyWith({
    String? status,
    String? pickupCondition,
    String? returnCondition,
  }) {
    return Reservation(
      id: id,
      device: device,
      isRenter: isRenter,
      otherPartyName: otherPartyName,
      startDay: startDay,
      days: days,
      status: status ?? this.status,
      code: code,
      returnCode: returnCode,
      pickupCondition: pickupCondition ?? this.pickupCondition,
      returnCondition: returnCondition ?? this.returnCondition,
      alreadyRated: alreadyRated,
      canRate: canRate,
    );
  }
}
