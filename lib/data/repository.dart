// All writes go through here so that every change is: written locally,
// marked dirty, queued in the outbox, and recorded in the audit trail.
import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../domain/rating_scale.dart';
import '../domain/session.dart';
import '../domain/starter_templates.dart';
import 'db.dart';
import 'import/starfish_import.dart' show stableId;

const _uuid = Uuid();

/// Same survey id on every device for the same scope, project and round.
String surveyIdFor(String orgId, {required String scopeLevel, required String scopeId, String? projectId, int round = 0}) =>
    stableId(orgId, 'survey', '${projectId ?? '-'}/$scopeLevel/$scopeId/$round');

/// Same observation id on every device for the same survey, room, template and item,
/// so concurrent offline edits update one row instead of creating duplicates.
String observationIdFor(String orgId, String surveyId, String roomId, String templateId, String itemKey) =>
    stableId(orgId, 'obs', '$surveyId/$roomId/$templateId/$itemKey');

/// A field value to write during a (bulk) update. Null fields are untouched.
class ObservationPatch {
  const ObservationPatch({this.rating, this.priority, this.note, this.appendNote = false, this.clearRating = false});
  final int? rating;
  final String? priority;
  final String? note;
  final bool appendNote;
  final bool clearRating;
  bool get isEmpty => rating == null && priority == null && (note == null || note!.isEmpty) && !clearRating;
}

/// One undoable change: the observation rows as they were before.
class ChangeSet {
  ChangeSet(this.label, this.before, this.createdIds);
  final String label;
  final List<Observation> before;
  final List<String> createdIds;
}

class Repository {
  Repository(this.db, this.session);
  final AppDatabase db;
  final AppSession session;

  // ---------- templates ----------

  Future<void> seedStarterTemplatesIfEmpty() async {
    final any = await (db.select(db.templates)..limit(1)).getSingleOrNull();
    if (any != null) return;
    const scale = ConditionScale.standard;
    await db.transaction(() async {
      await db.into(db.ratingScales).insert(RatingScalesCompanion.insert(
          id: scale.id, orgId: session.orgId, name: scale.name, valuesJson: jsonEncode(scale.toJson())));
      for (final t in starterTemplates) {
        final tid = '${t.key}@1';
        await db.into(db.templates).insert(TemplatesCompanion.insert(
            id: tid, orgId: session.orgId, templateKey: t.key, version: 1, name: t.name,
            discipline: t.discipline, scaleId: scale.id, published: const Value(true), optionalPack: Value(t.optionalPack)));
        var ci = 0;
        for (final c in t.categories) {
          final cid = '$tid/c$ci';
          await db.into(db.templateCategories).insert(TemplateCategoriesCompanion.insert(id: cid, orgId: session.orgId, templateId: tid, name: c.name, sortOrder: ci++));
          var ii = 0;
          for (final it in c.items) {
            await db.into(db.templateItems).insert(TemplateItemsCompanion.insert(
                id: '$tid/${it.key}', orgId: session.orgId, categoryId: cid, itemKey: it.key, name: it.name,
                uniformat: Value(it.uniformat), helpText: Value(it.help), sortOrder: ii++));
          }
        }
        // Default: every starter template applies to all rooms (assigned at site level, inherited).
        final sites = await db.select(db.sites).get();
        for (final s in sites) {
          await db.into(db.parameterAssignments).insert(ParameterAssignmentsCompanion.insert(
              id: _uuid.v4(), orgId: session.orgId, level: 'site', targetId: s.id, templateKey: t.key));
        }
      }
    });
  }

  /// Latest published version of each template. Archived templates are left
  /// out unless [includeArchived] (projects that already use one keep it).
  Future<List<Template>> publishedTemplates({bool includeOptional = false, bool includeArchived = false, String subjectType = 'room'}) async {
    final all = await (db.select(db.templates)
          ..where((t) => t.published.equals(true) & t.subjectType.equals(subjectType) & (includeArchived ? const Constant(true) : t.retired.equals(false)))
          ..orderBy([(t) => OrderingTerm(expression: t.name)]))
        .get();
    // Latest published version per key.
    final latest = <String, Template>{};
    for (final t in all) {
      if (t.optionalPack && !includeOptional) continue;
      final cur = latest[t.templateKey];
      if (cur == null || t.version > cur.version) latest[t.templateKey] = t;
    }
    return latest.values.toList();
  }

  Future<List<(TemplateCategory, List<TemplateItem>)>> templateItems(String templateId) async {
    final cats = await (db.select(db.templateCategories)..where((c) => c.templateId.equals(templateId))..orderBy([(c) => OrderingTerm(expression: c.sortOrder)])).get();
    final out = <(TemplateCategory, List<TemplateItem>)>[];
    for (final c in cats) {
      final items = await (db.select(db.templateItems)..where((i) => i.categoryId.equals(c.id))..orderBy([(i) => OrderingTerm(expression: i.sortOrder)])).get();
      out.add((c, items));
    }
    return out;
  }

  /// Templates that apply to a room: assignments on the room, its unit, floor,
  /// building, site or room type. Lower levels inherit unless turned off.
  Future<Set<String>> templateKeysForRoom(Room room) async {
    final floor = await (db.select(db.floors)..where((f) => f.id.equals(room.floorId))).getSingle();
    final building = await (db.select(db.buildings)..where((b) => b.id.equals(floor.buildingId))).getSingle();
    final chain = <(String, String)>[
      ('site', building.siteId), ('building', building.id), ('floor', floor.id),
      if (room.unitId != null) ('unit', room.unitId!),
      ('room', room.id),
      if (room.roomType != null) ('roomType', room.roomType!),
    ];
    final all = await db.select(db.parameterAssignments).get();
    final keys = <String>{};
    for (final (level, id) in chain) {
      for (final a in all.where((a) => a.level == level && a.targetId == id && !a.retired)) {
        if (a.inherit || level == 'room' || level == 'roomType') keys.add(a.templateKey);
      }
    }
    return keys;
  }

  // ---------- rating scale ----------

  /// The org's rating scale (first one; the pilot has one shared scale).
  Stream<ConditionScale> watchScale() => (db.select(db.ratingScales)..limit(1)).watchSingleOrNull().map(
      (r) => r == null ? ConditionScale.standard : ConditionScale.fromStored(r.id, r.name, r.valuesJson));

  /// Admin: change rating colors. Synced to every device and audited.
  Future<void> updateScaleColors(Map<int, int> colorsByValue) async {
    final row = await (db.select(db.ratingScales)..limit(1)).getSingleOrNull();
    if (row == null) {
      throw StateError('No rating scale yet');
    }
    final next = ConditionScale.fromStored(row.id, row.name, row.valuesJson).withColors(colorsByValue);
    await db.transaction(() async {
      await (db.update(db.ratingScales)..where((r) => r.id.equals(row.id))).write(RatingScalesCompanion(
          valuesJson: Value(jsonEncode(next.toJson())), dirty: const Value(true), updatedAt: Value(DateTime.now().toUtc()), deviceId: Value(session.deviceId)));
      final after = await (db.select(db.ratingScales)..where((r) => r.id.equals(row.id))).getSingle();
      await _queue('rating_scales', row.id, after);
      await _audit('rating_scales', row.id, 'update', row, after);
    });
  }

  // ---------- surveys ----------

  Future<Survey> openOrCreateSurvey({required String scopeLevel, required String scopeId, required String name, String? projectId}) async {
    final existing = await (db.select(db.surveys)
          ..where((s) =>
              s.scopeLevel.equals(scopeLevel) &
              s.scopeId.equals(scopeId) &
              s.status.isIn(['draft']) &
              (projectId == null ? s.projectId.isNull() : s.projectId.equals(projectId)))
          ..limit(1))
        .getSingleOrNull();
    if (existing != null) return existing;
    // Deterministic id: two devices that start the same floor offline land in
    // the same survey once they sync. Approved/locked rounds bump the round number.
    final closed = await (db.select(db.surveys)
          ..where((s) =>
              s.scopeLevel.equals(scopeLevel) & s.scopeId.equals(scopeId) & s.status.isNotIn(['draft']) &
              (projectId == null ? s.projectId.isNull() : s.projectId.equals(projectId))))
        .get();
    final id = surveyIdFor(session.orgId, scopeLevel: scopeLevel, scopeId: scopeId, projectId: projectId, round: closed.length);
    final row = SurveysCompanion.insert(
        id: id, orgId: session.orgId, scopeLevel: scopeLevel, scopeId: scopeId, name: name, projectId: Value(projectId),
        surveyorId: session.userId, surveyDate: DateTime.now(), dirty: const Value(true), deviceId: Value(session.deviceId));
    await db.transaction(() async {
      await db.into(db.surveys).insert(row);
      await _queue('surveys', id, await (db.select(db.surveys)..where((s) => s.id.equals(id))).getSingle());
    });
    return (db.select(db.surveys)..where((s) => s.id.equals(id))).getSingle();
  }

  Stream<List<Observation>> watchObservations(String surveyId) =>
      (db.select(db.observations)..where((o) => o.surveyId.equals(surveyId))).watch();

  /// Sets values on many locations at once. Only fields present in the patch
  /// are written; untouched fields keep their existing values.
  /// Returns a ChangeSet that [undo] can reverse.
  Future<ChangeSet> bulkUpdate({
    required String surveyId,
    required String templateId,
    required List<String> roomIds,
    required Map<String, ObservationPatch> patchesByItem,
    String label = 'Bulk update',
  }) async {
    final survey = await (db.select(db.surveys)..where((s) => s.id.equals(surveyId))).getSingle();
    if (survey.status == 'locked' || survey.status == 'approved') {
      throw StateError('Survey is ${survey.status} and cannot be changed');
    }
    final before = <Observation>[];
    final created = <String>[];
    final now = DateTime.now().toUtc();
    await db.transaction(() async {
      for (final roomId in roomIds) {
        for (final e in patchesByItem.entries) {
          final patch = e.value;
          if (patch.isEmpty) continue;
          final cur = await (db.select(db.observations)
                ..where((o) => o.surveyId.equals(surveyId) & o.locationId.equals(roomId) & o.templateId.equals(templateId) & o.itemKey.equals(e.key)))
              .getSingleOrNull();
          if (cur != null) before.add(cur);
          final id = cur?.id ?? observationIdFor(session.orgId, surveyId, roomId, templateId, e.key);
          if (cur == null) created.add(id);
          String? note = cur?.note;
          if (patch.note != null && patch.note!.isNotEmpty) {
            note = patch.appendNote && (note?.isNotEmpty ?? false) ? '$note\n${patch.note}' : patch.note;
          }
          final row = ObservationsCompanion(
            id: Value(id), orgId: Value(session.orgId), surveyId: Value(surveyId),
            locationLevel: const Value('room'), locationId: Value(roomId), templateId: Value(templateId), itemKey: Value(e.key),
            rating: patch.clearRating ? const Value(null) : Value(patch.rating ?? cur?.rating),
            priority: Value(patch.priority ?? cur?.priority),
            note: Value(note),
            quantity: Value(cur?.quantity), action: Value(cur?.action), cost: Value(cur?.cost),
            updatedAt: Value(now), deviceId: Value(session.deviceId), dirty: const Value(true),
          );
          await db.into(db.observations).insertOnConflictUpdate(row);
          final after = await (db.select(db.observations)..where((o) => o.id.equals(id))).getSingle();
          await _queue('observations', id, after);
          await _audit('observations', id, roomIds.length > 1 ? 'bulk-update' : 'update', cur, after);
        }
      }
    });
    return ChangeSet(label, before, created);
  }

  Future<void> undo(ChangeSet cs) async {
    await db.transaction(() async {
      final now = DateTime.now().toUtc();
      for (final o in cs.before) {
        final restored = o.copyWith(updatedAt: now, dirty: true, deviceId: Value(session.deviceId));
        await db.into(db.observations).insertOnConflictUpdate(restored);
        await _queue('observations', o.id, restored);
        await _audit('observations', o.id, 'undo', null, restored);
      }
      for (final id in cs.createdIds) {
        await (db.delete(db.observations)..where((o) => o.id.equals(id))).go();
        await db.into(db.outbox).insert(OutboxCompanion.insert(entity: 'observations', entityId: id, op: 'delete', payloadJson: jsonEncode({'id': id})));
        await _audit('observations', id, 'undo', null, null);
      }
    });
  }

  Future<void> setSurveyStatus(String surveyId, String status) async {
    await (db.update(db.surveys)..where((s) => s.id.equals(surveyId)))
        .write(SurveysCompanion(status: Value(status), dirty: const Value(true), updatedAt: Value(DateTime.now().toUtc())));
    final s = await (db.select(db.surveys)..where((s) => s.id.equals(surveyId))).getSingle();
    await _queue('surveys', surveyId, s);
    await _audit('surveys', surveyId, 'status:$status', null, s);
  }

  // ---------- plumbing ----------

  Future<void> _queue(String entity, String id, DataClass row) => db.into(db.outbox).insert(
      OutboxCompanion.insert(entity: entity, entityId: id, op: 'upsert', payloadJson: jsonEncode(row.toJson(serializer: const IsoSerializer()))));

  /// Appends to the change history and queues it for the server, so the
  /// history of a shared survey includes every surveyor's edits.
  Future<void> _audit(String entity, String id, String action, DataClass? before, DataClass? after) async {
    final auditId = _uuid.v4();
    await db.into(db.auditEvents).insert(AuditEventsCompanion.insert(
          id: auditId, orgId: session.orgId, userId: session.userId, deviceId: session.deviceId,
          entity: entity, entityId: id, action: action,
          beforeJson: Value(before == null ? null : jsonEncode(before.toJson())),
          afterJson: Value(after == null ? null : jsonEncode(after.toJson())),
          at: DateTime.now().toUtc(),
        ));
    final row = await (db.select(db.auditEvents)..where((a) => a.id.equals(auditId))).getSingle();
    await _queue('audit_events', auditId, row);
  }
}

/// Serialises DateTimes as ISO-8601 for the backend.
class IsoSerializer extends ValueSerializer {
  const IsoSerializer();
  @override
  T fromJson<T>(dynamic json) => const ValueSerializer.defaults().fromJson<T>(json);
  @override
  dynamic toJson<T>(T value) => value is DateTime ? value.toUtc().toIso8601String() : const ValueSerializer.defaults().toJson<T>(value);
}
