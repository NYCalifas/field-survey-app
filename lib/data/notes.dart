// Notes log: each note is its own entry with author and time.
import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

import '../domain/session.dart';
import 'db.dart';
import 'repository.dart' show IsoSerializer;

class NotesRepo {
  NotesRepo(this.db, this.session);
  final AppDatabase db;
  final AppSession session;
  static const _uuid = Uuid();

  String get _nameKey => 'profile.name.${session.userId}';

  /// Name stamped on new notes: the one set on this device, else the account's.
  Future<String?> authorName() async {
    final local = (await db.getValue(_nameKey))?.trim();
    return (local == null || local.isEmpty) ? session.displayName : local;
  }

  Future<void> setAuthorName(String name) => db.setValue(_nameKey, name.trim());

  bool canRemove(NoteEntry n) => n.authorId == session.userId;

  Stream<List<NoteEntry>> watchRoom(String surveyId, String roomId) => (db.select(db.notes)
        ..where((n) => n.surveyId.equals(surveyId) & n.roomId.equals(roomId) & n.retired.equals(false))
        ..orderBy([(n) => OrderingTerm(expression: n.createdAt), (n) => OrderingTerm(expression: const CustomExpression<int>('rowid'))]))
      .watch();

  /// Adds the same note to each room; [itemKey] null = note on the whole room.
  Future<void> add({required String surveyId, required List<String> roomIds, required String body, String? templateId, String? itemKey}) async {
    final text = body.trim();
    if (text.isEmpty || roomIds.isEmpty) return;
    final name = await authorName() ?? 'Unknown';
    final now = DateTime.now().toUtc();
    await db.transaction(() async {
      for (final roomId in roomIds) {
        final id = _uuid.v4();
        await db.into(db.notes).insert(NotesCompanion.insert(
            id: id, orgId: session.orgId, surveyId: surveyId, roomId: roomId, templateId: Value(itemKey == null ? null : templateId),
            itemKey: Value(itemKey), body: text, authorId: session.userId, authorName: name, createdAt: now,
            deviceId: Value(session.deviceId), dirty: const Value(true), updatedAt: Value(now)));
        await _queue(id);
        await _audit(id, 'note-add');
      }
    });
  }

  /// Removes one of your own notes (kept in history, hidden everywhere).
  Future<void> remove(NoteEntry n) async {
    if (!canRemove(n)) throw StateError("You can only remove your own notes");
    await db.transaction(() async {
      await (db.update(db.notes)..where((x) => x.id.equals(n.id)))
          .write(NotesCompanion(retired: const Value(true), updatedAt: Value(DateTime.now().toUtc()), dirty: const Value(true)));
      await _queue(n.id);
      await _audit(n.id, 'note-delete');
    });
  }

  Future<void> _queue(String id) async {
    final row = await (db.select(db.notes)..where((n) => n.id.equals(id))).getSingle();
    await db.into(db.outbox).insert(OutboxCompanion.insert(entity: 'notes', entityId: id, op: 'upsert', payloadJson: jsonEncode(row.toJson(serializer: const IsoSerializer()))));
  }

  Future<void> _audit(String id, String action) => db.into(db.auditEvents).insert(AuditEventsCompanion.insert(
      id: _uuid.v4(), orgId: session.orgId, userId: session.userId, deviceId: session.deviceId, entity: 'notes', entityId: id, action: action, at: DateTime.now().toUtc()));
}

/// "Harvey Urbieta · Dec 4, 2026 1:15 PM" in the device's time zone.
String noteStamp(NoteEntry n) => '${n.authorName} · ${DateFormat('MMM d, y h:mm a').format(n.createdAt.toLocal())}';

/// One line per note for exports: "[2026-12-04 13:15 Harvey Urbieta] text".
String noteLine(NoteEntry n) => '[${DateFormat('yyyy-MM-dd HH:mm').format(n.createdAt.toLocal())} ${n.authorName}] ${n.body}';
