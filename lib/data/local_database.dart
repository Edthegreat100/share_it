import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path/path.dart';
import 'package:share_it/models/device_draft.dart';
import 'package:share_it/models/favorite_device.dart';
import 'package:sqflite/sqflite.dart';

/// O sqflite funciona em Android, iOS e macOS (não na web nem no Windows).
bool get localDatabaseSupported =>
    !kIsWeb && (Platform.isAndroid || Platform.isIOS || Platform.isMacOS);

class LocalDataException implements Exception {
  final String message;

  LocalDataException(this.message);
}

/// Base de dados SQLite no telemóvel (Aula 08): favoritos e rascunhos.
/// Cada linha guarda o id do utilizador, para cada conta ver só os seus.
class LocalDatabase {
  Database? _db;

  Future<Database> get database async {
    if (!localDatabaseSupported) {
      throw LocalDataException(
        'Os favoritos e os rascunhos só funcionam na app do telemóvel.',
      );
    }
    final open = _db;
    if (open != null) return open;
    final created = await _open();
    _db = created;
    return created;
  }

  Future<Database> _open() async {
    final caminho = join(await getDatabasesPath(), 'share_it.db');
    return openDatabase(
      caminho,
      version: 1,
      onCreate: (db, versao) async {
        await db.execute('''
          CREATE TABLE favoritos(
            utilizador_id TEXT NOT NULL,
            dispositivo_id TEXT NOT NULL,
            nome TEXT NOT NULL,
            categoria TEXT NOT NULL,
            preco_dia INTEGER NOT NULL,
            zona TEXT NOT NULL,
            guardado_em TEXT NOT NULL,
            PRIMARY KEY (utilizador_id, dispositivo_id)
          )
        ''');
        await db.execute('''
          CREATE TABLE rascunhos(
            id INTEGER PRIMARY KEY,
            utilizador_id TEXT NOT NULL,
            marca TEXT NOT NULL DEFAULT '',
            modelo TEXT NOT NULL DEFAULT '',
            categoria TEXT,
            estado TEXT,
            descricao TEXT NOT NULL DEFAULT '',
            preco_dia TEXT NOT NULL DEFAULT '',
            zona TEXT,
            atualizado_em TEXT NOT NULL
          )
        ''');
      },
    );
  }

  // ---------- Favoritos ----------

  Future<List<FavoriteDevice>> listFavorites(String userId) async {
    final db = await database;
    final linhas = await db.query(
      'favoritos',
      where: 'utilizador_id = ?',
      whereArgs: [userId],
      orderBy: 'guardado_em DESC',
    );
    return linhas.map(FavoriteDevice.fromMap).toList();
  }

  Future<void> insertFavorite(FavoriteDevice favorite) async {
    final db = await database;
    await db.insert(
      'favoritos',
      favorite.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<int> deleteFavorite(String userId, String deviceId) async {
    final db = await database;
    return db.delete(
      'favoritos',
      where: 'utilizador_id = ? AND dispositivo_id = ?',
      whereArgs: [userId, deviceId],
    );
  }

  // ---------- Rascunhos (CRUD completo) ----------

  /// Create: devolve o id gerado pelo SQLite.
  Future<int> insertDraft(DeviceDraft draft) async {
    final db = await database;
    return db.insert('rascunhos', draft.toMap());
  }

  /// Read
  Future<List<DeviceDraft>> listDrafts(String userId) async {
    final db = await database;
    final linhas = await db.query(
      'rascunhos',
      where: 'utilizador_id = ?',
      whereArgs: [userId],
      orderBy: 'atualizado_em DESC',
    );
    return linhas.map(DeviceDraft.fromMap).toList();
  }

  /// Update: o where garante que só muda este rascunho.
  Future<int> updateDraft(int id, DeviceDraft draft) async {
    final db = await database;
    return db.update(
      'rascunhos',
      draft.toMap(),
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// Delete
  Future<int> deleteDraft(int id) async {
    final db = await database;
    return db.delete('rascunhos', where: 'id = ?', whereArgs: [id]);
  }

  /// Apaga todos os favoritos de uma conta neste telemóvel.
  Future<int> deleteFavoritesOf(String userId) async {
    final db = await database;
    return db.delete(
      'favoritos',
      where: 'utilizador_id = ?',
      whereArgs: [userId],
    );
  }

  /// Apaga todos os rascunhos de uma conta neste telemóvel.
  Future<int> deleteDraftsOf(String userId) async {
    final db = await database;
    return db.delete(
      'rascunhos',
      where: 'utilizador_id = ?',
      whereArgs: [userId],
    );
  }
}
