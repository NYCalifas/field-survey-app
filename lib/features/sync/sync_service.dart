// Offline-first sync. Every local write lands in the outbox; this service
// drains it in the background whenever a connection exists, then pulls
// changes made by others. It never blocks the UI and never shows pop-ups.
import 'dart:async';
import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:drift/drift.dart';

import '../../data/db.dart';
import '../../data/photos.dart' show photoFile;
import '../../data/repository.dart' show IsoSerializer;
import 'backend.dart';

class SyncState {
  const SyncState({required this.online, required this.pending, this.lastSynced, this.syncing = false, this.error});
  final bool online;
  final int pending;
  final DateTime? lastSynced;
  final bool syncing;
  final String? error; // only set for failures that need the user (e.g. expired sign-in)
}

class SyncService {
  SyncService(this.db, this.backend, {Connectivity? connectivity}) : _connectivity = connectivity ?? Connectivity();
  final AppDatabase db;
  final Backend backend;
  final Connectivity _connectivity;

  final _state = StreamController<SyncState>.broadcast();
  SyncState _current = const SyncState(online: false, pending: 0);
  SyncState get current => _current;
  Stream<SyncState> get states async* {
    yield _current;
    yield* _state.stream;
  }

  StreamSubscription? _connSub, _outboxSub;
  Timer? _timer;
  bool _running = false;
  int _backoffSeconds = 5;

  static const pullTables = ['sites', 'buildings', 'floors', 'units', 'rooms', 'rating_scales', 'templates',
      'template_categories', 'template_items', 'parameter_assignments', 'surveys', 'observations', 'floor_plans',
      'survey_projects', 'project_locations', 'project_components', 'project_plans', 'project_members', 'custom_roles', 'role_permissions', 'photos', 'notes'];

  Future<void> start() async {
    final last = await db.getValue('lastSynced');
    _emit(lastSynced: last == null ? null : DateTime.tryParse(last));
    _outboxSub = db.outbox.count().watchSingle().listen((n) {
      _emit(pending: n);
      if (n > 0) _schedule(const Duration(seconds: 2));
    });
    _connSub = _connectivity.onConnectivityChanged.listen((r) {
      final online = r.any((x) => x != ConnectivityResult.none);
      _emit(online: online && backend.configured);
      if (online) _schedule(const Duration(milliseconds: 500));
    });
    final initial = await _connectivity.checkConnectivity();
    _emit(online: backend.configured && initial.any((x) => x != ConnectivityResult.none));
    _schedule(const Duration(seconds: 1));
  }

  void _schedule(Duration d) {
    _timer?.cancel();
    _timer = Timer(d, syncNow);
  }

  /// Push then pull. Safe to call any time; concurrent calls are ignored.
  Future<void> syncNow() async {
    if (_running || !backend.configured || !_current.online) return;
    _running = true;
    _emit(syncing: true);
    try {
      if (!await backend.signedIn()) {
        _emit(error: 'Sign in again to sync. Your work is saved on this device.');
        return;
      }
      await _push();
      await _pull();
      final now = DateTime.now();
      await db.setValue('lastSynced', now.toIso8601String());
      _backoffSeconds = 5;
      _emit(lastSynced: now, error: null, clearError: true);
    } catch (e) {
      // Quiet retry with backoff; the pending count stays visible.
      _backoffSeconds = (_backoffSeconds * 2).clamp(5, 300);
      _schedule(Duration(seconds: _backoffSeconds));
    } finally {
      _running = false;
      _emit(syncing: false);
    }
  }

  /// Uploads photo files still waiting on this device, then queues their
  /// rows so other devices learn the file is on the server.
  Future<void> _uploadPhotos() async {
    final pending = await (db.select(db.photos)..where((p) => p.uploaded.equals(false) & p.localPath.isNotValue(''))).get();
    for (final p in pending) {
      final f = photoFile(p);
      if (f == null || !await f.exists()) continue;
      await backend.uploadPhoto(p.remotePath, await f.readAsBytes());
      await (db.update(db.photos)..where((x) => x.id.equals(p.id))).write(const PhotosCompanion(uploaded: Value(true)));
      final row = await (db.select(db.photos)..where((x) => x.id.equals(p.id))).getSingle();
      await db.into(db.outbox).insert(OutboxCompanion.insert(
          entity: 'photos', entityId: p.id, op: 'upsert', payloadJson: jsonEncode(row.toJson(serializer: const IsoSerializer()))));
    }
  }

  Future<void> _push() async {
    await _uploadPhotos();
    while (true) {
      final batch = await (db.select(db.outbox)..orderBy([(o) => OrderingTerm(expression: o.seq)])..limit(50)).get();
      if (batch.isEmpty) return;
      // Coalesce: only the latest upsert per record needs to go up.
      final latest = <String, OutboxEntry>{};
      for (final o in batch) {
        latest['${o.entity}/${o.entityId}'] = o;
      }
      final byEntity = <String, List<OutboxEntry>>{};
      for (final o in latest.values) {
        (byEntity[o.entity] ??= []).add(o);
      }
      for (final e in byEntity.entries) {
        final upserts = [for (final o in e.value.where((o) => o.op == 'upsert')) toSnake(jsonDecode(o.payloadJson) as Map<String, dynamic>)];
        final deletes = [for (final o in e.value.where((o) => o.op == 'delete')) o.entityId];
        for (final u in upserts) {
          u.remove('dirty');
          if (e.key == 'photos') u.remove('local_path'); // device-only
        }
        if (upserts.isNotEmpty) await backend.upsert(e.key, upserts);
        if (deletes.isNotEmpty) await backend.delete(e.key, deletes);
      }
      await (db.delete(db.outbox)..where((o) => o.seq.isSmallerOrEqualValue(batch.last.seq))).go();
    }
  }

  Future<void> _pull() async {
    for (final table in pullTables) {
      final since = await db.getValue('pull:$table');
      final rows = await backend.changedSince(table, since == null ? null : DateTime.parse(since));
      if (rows.isEmpty) continue;
      final info = db.allTables.firstWhere((t) => t.actualTableName == table);
      String? maxTs;
      // Rows edited here but still waiting in the outbox keep the local version;
      // the next push sends it (rule: last synced edit wins, history in audit_events).
      // Photos keep this device's local file path; the server never has it.
      final localPaths = table == 'photos' ? {for (final p in await db.select(db.photos).get()) p.id: p.localPath} : const <String, String>{};
      final dirtyIds = {
        for (final o in await (db.select(db.outbox)..where((o) => o.entity.equals(table))).get()) o.entityId,
      };
      await db.batch((b) {
        for (final r in rows) {
          final ts0 = r['updated_at'] as String?;
          if (ts0 != null && (maxTs == null || ts0.compareTo(maxTs!) > 0)) maxTs = ts0;
          if (dirtyIds.contains(r['id'])) continue;
          if (table == 'photos') r['local_path'] = localPaths[r['id']] ?? '';
          final dc = (info as TableInfo<Table, dynamic>).map(_toSqlRow(info, r));
          b.insert(info, dc as Insertable, mode: InsertMode.insertOrReplace);
        }
      });
      if (maxTs != null) await db.setValue('pull:$table', maxTs!);
    }
  }

  /// Converts a backend row (snake_case, ISO dates) to the raw SQL row Drift expects.
  Map<String, Object?> _toSqlRow(TableInfo info, Map<String, dynamic> r) {
    final out = <String, Object?>{};
    for (final c in info.$columns) {
      final v = r[c.name];
      if (c.name == 'dirty') {
        out[c.name] = 0;
      } else if (v is String && c.type == DriftSqlType.dateTime) {
        out[c.name] = DateTime.parse(v).millisecondsSinceEpoch ~/ 1000;
      } else if (v is bool) {
        out[c.name] = v ? 1 : 0;
      } else {
        out[c.name] = v;
      }
    }
    return out;
  }

  void _emit({bool? online, int? pending, DateTime? lastSynced, bool? syncing, String? error, bool clearError = false}) {
    _current = SyncState(
      online: online ?? _current.online,
      pending: pending ?? _current.pending,
      lastSynced: lastSynced ?? _current.lastSynced,
      syncing: syncing ?? _current.syncing,
      error: clearError ? null : (error ?? _current.error),
    );
    _state.add(_current);
  }

  Future<void> dispose() async {
    _timer?.cancel();
    await _connSub?.cancel();
    await _outboxSub?.cancel();
    await _state.close();
  }
}

String _snake(String s) => s.replaceAllMapped(RegExp('[A-Z]'), (m) => '_${m[0]!.toLowerCase()}');
String _camel(String s) => s.replaceAllMapped(RegExp('_([a-z])'), (m) => m[1]!.toUpperCase());
Map<String, dynamic> toSnake(Map<String, dynamic> m) => {for (final e in m.entries) _snake(e.key): e.value};
Map<String, dynamic> toCamel(Map<String, dynamic> m) => {for (final e in m.entries) _camel(e.key): e.value};
