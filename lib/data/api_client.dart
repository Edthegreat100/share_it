import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:share_it/data/api_config.dart';
import 'package:share_it/data/session.dart';
import 'package:share_it/models/device_listing.dart';
import 'package:share_it/models/device_photo.dart';
import 'package:share_it/models/device_review.dart';
import 'package:share_it/models/picked_photo.dart';
import 'package:share_it/models/reservation.dart';
import 'package:share_it/models/user_profile.dart';

class ApiException implements Exception {
  final String message;

  ApiException(this.message);
}

class ApiClient {
  final Session session;

  ApiClient(this.session);

  Map<String, String> get _headers => {
    'Content-Type': 'application/json',
    if (session.token != null) 'Authorization': 'Bearer ${session.token}',
  };

  Future<dynamic> _send(String method, String path, [Object? body]) async {
    final uri = Uri.parse('$apiBaseUrl$path');
    try {
      final http.Response response;
      if (method == 'POST') {
        response = await http
            .post(uri, headers: _headers, body: jsonEncode(body ?? {}))
            .timeout(const Duration(seconds: 30));
      } else if (method == 'PATCH') {
        response = await http
            .patch(uri, headers: _headers, body: jsonEncode(body ?? {}))
            .timeout(const Duration(seconds: 12));
      } else if (method == 'DELETE') {
        response = await http
            .delete(uri, headers: _headers)
            .timeout(const Duration(seconds: 12));
      } else {
        response = await http
            .get(uri, headers: _headers)
            .timeout(const Duration(seconds: 12));
      }
      final decoded = response.body.isEmpty ? null : jsonDecode(response.body);
      if (response.statusCode >= 400) {
        final message = decoded is Map && decoded['erro'] is String
            ? decoded['erro'] as String
            : 'O servidor recusou o pedido.';
        throw ApiException(message);
      }
      return decoded;
    } on ApiException {
      rethrow;
    } on TimeoutException {
      throw ApiException('O servidor demorou demasiado a responder.');
    } catch (_) {
      throw ApiException(
        'Não foi possível ligar ao servidor Node.js em $apiBaseUrl.',
      );
    }
  }

  Future<void> login(String email, String password) async {
    final json = await _send('POST', '/api/auth/login', {
      'email': email,
      'palavraPasse': password,
    });
    _storeSession(json as Map<String, dynamic>);
  }

  Future<void> register(String name, String email, String password) async {
    final json = await _send('POST', '/api/auth/registo', {
      'nome': name,
      'email': email,
      'palavraPasse': password,
    });
    _storeSession(json as Map<String, dynamic>);
  }

  void _storeSession(Map<String, dynamic> json) {
    session.setLoggedIn(
      userFromJson(json['utilizador'] as Map<String, dynamic>),
      json['token'] as String,
    );
  }

  Future<void> deleteAccount() => _send('DELETE', '/api/auth/conta');

  /// Pede um código para repor a palavra-passe (o envio do email é simulado).
  Future<void> requestPasswordReset(String email) =>
      _send('POST', '/api/auth/recuperar', {'email': email});

  Future<void> resetPassword(String email, String code, String password) {
    return _send('POST', '/api/auth/repor', {
      'email': email,
      'codigo': code,
      'palavraPasse': password,
    });
  }

  /// PATCH /api/auth/eu: altera o nome e a zona e devolve o perfil novo.
  Future<UserProfile> updateProfile(String name, String area) async {
    final json = await _send('PATCH', '/api/auth/eu', {
      'nome': name,
      'localizacao': area,
    });
    return userFromJson(json as Map<String, dynamic>);
  }

  Future<List<String>> fetchCategories() async {
    final list = await _send('GET', '/api/categorias') as List;
    return list.map((item) => item as String).toList();
  }

  Future<List<DeviceListing>> fetchDevices() async {
    final list = await _send('GET', '/api/dispositivos') as List;
    return list
        .map((item) => deviceFromJson(item as Map<String, dynamic>))
        .toList();
  }

  Map<String, dynamic> _deviceBody({
    required String brand,
    required String name,
    required String category,
    required String condition,
    required String description,
    required int pricePerDay,
    required String area,
  }) {
    return {
      'marca': brand,
      'modelo': name,
      'categoria': category,
      'estado': condition,
      'descricao': description,
      'precoDia': pricePerDay,
      'localizacao': area,
    };
  }

  /// Publica o aparelho e devolve o id criado.
  Future<String> createDevice({
    required String brand,
    required String name,
    required String category,
    required String condition,
    required String description,
    required int pricePerDay,
    required String area,
  }) async {
    final json = await _send(
      'POST',
      '/api/dispositivos',
      _deviceBody(
        brand: brand,
        name: name,
        category: category,
        condition: condition,
        description: description,
        pricePerDay: pricePerDay,
        area: area,
      ),
    );
    return '${(json as Map<String, dynamic>)['id']}';
  }

  Future<void> updateDevice(
    String id, {
    required String brand,
    required String name,
    required String category,
    required String condition,
    required String description,
    required int pricePerDay,
    required String area,
  }) {
    return _send(
      'PATCH',
      '/api/dispositivos/$id',
      _deviceBody(
        brand: brand,
        name: name,
        category: category,
        condition: condition,
        description: description,
        pricePerDay: pricePerDay,
        area: area,
      ),
    );
  }

  Future<void> deleteDevice(String id) =>
      _send('DELETE', '/api/dispositivos/$id');

  /// Envia uma fotografia em base64 (JSON).
  Future<void> uploadPhoto(String deviceId, PickedPhoto photo) {
    return _send('POST', '/api/dispositivos/$deviceId/fotografias', {
      'imagem': base64Encode(photo.bytes),
      'extensao': photo.extension,
    });
  }

  Future<void> deletePhoto(String deviceId, String photoId) =>
      _send('DELETE', '/api/dispositivos/$deviceId/fotografias/$photoId');

  Future<List<DeviceReview>> fetchReviews(String deviceId) async {
    final list = await _send('GET', '/api/dispositivos/$deviceId/avaliacoes') as List;
    return list.map((item) {
      final json = item as Map<String, dynamic>;
      return DeviceReview(
        stars: (json['nota'] as num).toInt(),
        comment: json['comentario'] as String? ?? '',
        date: json['data'] as String,
        author: json['autor'] as String,
      );
    }).toList();
  }

  Future<void> rateReservation(String id, int stars, String comment) {
    return _send('POST', '/api/reservas/$id/avaliacao', {
      'nota': stars,
      'comentario': comment,
    });
  }

  Future<List<Reservation>> fetchReservations() async {
    final list = await _send('GET', '/api/reservas') as List;
    return list
        .map((item) => reservationFromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<void> requestReservation(String deviceId, int startDay, int days) {
    return _send('POST', '/api/reservas', {
      'dispositivoId': int.parse(deviceId),
      'inicioDia': startDay,
      'dias': days,
    });
  }

  Future<void> cancelReservation(String id) =>
      _send('POST', '/api/reservas/$id/cancelar');

  Future<void> acceptReservation(String id) =>
      _send('POST', '/api/reservas/$id/aceitar');

  Future<void> declineReservation(String id) =>
      _send('POST', '/api/reservas/$id/recusar');

  Future<void> confirmPickup(String id, String code, String condition) {
    return _send('POST', '/api/reservas/$id/levantamento', {
      'codigo': code,
      'estado': condition,
    });
  }

  Future<void> confirmReturn(String id, String code, String condition) {
    return _send('POST', '/api/reservas/$id/devolucao', {
      'codigo': code,
      'estado': condition,
    });
  }
}

UserProfile userFromJson(Map<String, dynamic> json) {
  final area = json['localizacao'];
  return UserProfile(
    id: '${json['id']}',
    name: json['nome'] as String,
    email: json['email'] as String,
    area: area is String && area.isNotEmpty ? area : 'Sem zona definida',
    memberSince: '',
    rating: (json['avaliacao'] as num?)?.toDouble() ?? 0,
    reviewCount: (json['avaliacoes'] as num?)?.toInt() ?? 0,
  );
}

DeviceListing deviceFromJson(Map<String, dynamic> json) {
  final busy = json['diasOcupados'];
  final area = json['zona'];
  final description = json['descricao'];
  final photos = json['fotografias'];
  return DeviceListing(
    id: '${json['id']}',
    name: json['nome'] as String,
    brand: (json['marca'] as String?) ?? '',
    model: (json['modelo'] as String?) ?? (json['nome'] as String),
    category: json['categoria'] as String,
    ownerId: '${json['donoId']}',
    ownerName: json['donoNome'] as String,
    pricePerDay: (json['precoDia'] as num).round(),
    distanceKm: (json['distanciaKm'] as num).toDouble(),
    area: area is String && area.isNotEmpty ? area : 'Sem zona',
    condition: (json['estado'] as String?) ?? '',
    description: description is String && description.isNotEmpty
        ? description
        : 'Sem descrição.',
    verifiedOwner: json['donoVerificado'] == true,
    rating: (json['avaliacao'] as num?)?.toDouble() ?? 0,
    ratingCount: (json['avaliacoes'] as num?)?.toInt() ?? 0,
    photos: photos is List
        ? photos
              .map(
                (item) => DevicePhoto(
                  id: '${item['id']}',
                  url: item['url'] as String,
                ),
              )
              .toList()
        : const [],
    busyDays: busy is List
        ? busy.map((day) => (day as num).toInt()).toList()
        : const [],
  );
}

Reservation reservationFromJson(Map<String, dynamic> json) {
  return Reservation(
    id: '${json['id']}',
    device: deviceFromJson(json['dispositivo'] as Map<String, dynamic>),
    isRenter: json['souArrendatario'] == true,
    otherPartyName: json['outraPessoa'] as String,
    startDay: (json['inicioDia'] as num).toInt(),
    days: (json['dias'] as num).toInt(),
    status: json['estado'] as String,
    code: json['codigo'] as String,
    returnCode: json['codigoDevolucao'] as String?,
    pickupCondition: json['estadoLevantamento'] as String?,
    returnCondition: json['estadoDevolucao'] as String?,
    alreadyRated: json['jaAvaliei'] == true,
    canRate: json['podeAvaliar'] == true,
  );
}

/// Endereço completo de uma fotografia guardada no servidor.
String photoUrl(String path) => path.startsWith('http') ? path : '$apiBaseUrl$path';
