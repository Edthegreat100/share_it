import 'package:flutter/foundation.dart';
import 'package:share_it/data/local_database.dart';
import 'package:share_it/data/session.dart';
import 'package:share_it/models/device_draft.dart';

/// Rascunhos de anúncios guardados no SQLite (criar, ler, atualizar e apagar).
class DraftController extends ChangeNotifier {
  final LocalDatabase _db;
  final Session _session;
  final List<DeviceDraft> _drafts = [];

  DraftController({required LocalDatabase database, required Session session})
    : _db = database,
      _session = session;

  bool get supported => localDatabaseSupported;

  List<DeviceDraft> get drafts => List.unmodifiable(_drafts);

  int get count => _drafts.length;

  String get userId {
    final user = _session.user;
    if (user == null) throw LocalDataException('Inicie sessão primeiro.');
    return user.id;
  }

  Future<void> load() async {
    final user = _session.user;
    if (!supported || user == null) return;
    final list = await _db.listDrafts(user.id);
    _drafts
      ..clear()
      ..addAll(list);
    notifyListeners();
  }

  /// Guarda um rascunho novo (id == null) ou atualiza um existente.
  /// Devolve o id do rascunho.
  Future<int> save(DeviceDraft draft) async {
    final id = draft.id;
    final int savedId;
    if (id == null) {
      savedId = await _db.insertDraft(draft);
    } else {
      await _db.updateDraft(id, draft);
      savedId = id;
    }
    await load();
    return savedId;
  }

  Future<void> delete(int id) async {
    await _db.deleteDraft(id);
    await load();
  }

  /// Apaga os rascunhos desta conta guardados no telemóvel.
  Future<void> clearAll() async {
    if (!supported) return;
    await _db.deleteDraftsOf(userId);
    await load();
  }

  void reset() {
    _drafts.clear();
    notifyListeners();
  }
}
