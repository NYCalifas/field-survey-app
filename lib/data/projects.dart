// Survey projects: scope (locations, plans, components, team) and the
// rules that turn that scope into the rooms and items a surveyor sees.
import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../domain/session.dart';
import 'db.dart';

const _uuid = Uuid();

/// Editable draft of a project, saved in one transaction.
class ProjectDraft {
  ProjectDraft({
    this.id,
    required this.name,
    this.description,
    this.status = 'draft',
    this.startDate,
    this.dueDate,
    Map<(String, String), bool>? locations,
    Map<String, Set<String>?>? components,
    Set<String>? requiredTemplates,
    Map<String, Set<String>>? visibility,
    Set<String>? planIds,
    List<(String email, String role)>? members,
  })  : locations = locations ?? {},
        components = components ?? {},
        requiredTemplates = requiredTemplates ?? {},
        visibility = visibility ?? {},
        planIds = planIds ?? {},
        members = members ?? [];

  String? id;
  String name;
  String? description;
  String status;
  DateTime? startDate, dueDate;

  /// (level, targetId) -> include (true) or exclude (false).
  final Map<(String, String), bool> locations;

  /// templateKey -> null for the whole template, or the chosen item keys.
  final Map<String, Set<String>?> components;
  final Set<String> requiredTemplates;

  /// templateKey -> role codes that see it. Missing = every role.
  final Map<String, Set<String>> visibility;
  final Set<String> planIds;
  final List<(String, String)> members;
}

/// Resolved scope of a project, used by every survey screen.
class ProjectScope {
  ProjectScope(this.project, this.roomIds, this.floorIds, this.components, [this.visibility = const {}]);
  final SurveyProject project;
  final Set<String> roomIds;
  final Set<String> floorIds;
  final Map<String, Set<String>?> components; // templateKey -> items (null = all)
  final Map<String, Set<String>> visibility; // templateKey -> role codes (missing = all)

  bool includesTemplate(String key) => components.containsKey(key);

  /// Whether a role sees a component in this project. Admins see everything.
  bool visibleTo(String templateKey, Role role) {
    if (!components.containsKey(templateKey)) return false;
    if (role == Role.admin) return true;
    final v = visibility[templateKey];
    return v == null || v.contains(role.code);
  }
  bool includesItem(String templateKey, String itemKey) {
    if (!components.containsKey(templateKey)) return false;
    final items = components[templateKey];
    return items == null || items.contains(itemKey);
  }
}

class ProjectService {
  ProjectService(this.db, this.session);
  final AppDatabase db;
  final AppSession session;

  bool get canSetUp => Permissions.can(session.role, 'project.setup');

  Stream<List<SurveyProject>> watchProjects() => (db.select(db.surveyProjects)
        ..where((p) => p.retired.equals(false))
        ..orderBy([(p) => OrderingTerm(expression: p.status), (p) => OrderingTerm(expression: p.name)]))
      .watch();

  Future<ProjectDraft> loadDraft(String id) async {
    final p = await (db.select(db.surveyProjects)..where((x) => x.id.equals(id))).getSingle();
    final locs = await (db.select(db.projectLocations)..where((x) => x.projectId.equals(id) & x.retired.equals(false))).get();
    final comps = await (db.select(db.projectComponents)..where((x) => x.projectId.equals(id) & x.retired.equals(false))).get();
    final plans = await (db.select(db.projectPlans)..where((x) => x.projectId.equals(id) & x.retired.equals(false))).get();
    final members = await (db.select(db.projectMembers)..where((x) => x.projectId.equals(id) & x.retired.equals(false))).get();
    final components = <String, Set<String>?>{};
    for (final c in comps) {
      if (c.itemKey == null) {
        components[c.templateKey] = null;
      } else if (!components.containsKey(c.templateKey) || components[c.templateKey] != null) {
        (components[c.templateKey] ??= <String>{}).add(c.itemKey!);
      }
    }
    return ProjectDraft(
      id: p.id, name: p.name, description: p.description, status: p.status, startDate: p.startDate, dueDate: p.dueDate,
      locations: {for (final l in locs) (l.level, l.targetId): l.include},
      components: components,
      requiredTemplates: {for (final c in comps) if (c.requiredFlag) c.templateKey},
      visibility: {
        for (final c in comps)
          if (c.visibleRoles != null) c.templateKey: c.visibleRoles!.split(',').where((x) => x.isNotEmpty).toSet(),
      },
      planIds: {for (final x in plans) x.floorPlanId},
      members: [for (final m in members) (m.email, m.projectRole)],
    );
  }

  /// Creates or replaces a project and its scope. Child rows are retired and
  /// rewritten so sync and the audit trail see every change.
  Future<String> save(ProjectDraft d) async {
    if (!canSetUp) throw StateError('Your role cannot set up projects');
    if (d.name.trim().isEmpty) throw ArgumentError('Project name is required');
    final id = d.id ?? _uuid.v4();
    final now = DateTime.now().toUtc();
    final org = session.orgId;
    SyncColumnsCompanion stamp() => SyncColumnsCompanion(org, now, session.deviceId);
    await db.transaction(() async {
      final existing = await (db.select(db.surveyProjects)..where((p) => p.id.equals(id))).getSingleOrNull();
      final canSetVisibility = Permissions.can(session.role, 'project.componentVisibility');
      final previous = existing == null ? const <String, Set<String>>{} : (await loadDraft(id)).visibility;
      await db.into(db.surveyProjects).insertOnConflictUpdate(SurveyProjectsCompanion(
            id: Value(id), orgId: Value(org), name: Value(d.name.trim()), description: Value(d.description), status: Value(d.status),
            startDate: Value(d.startDate), dueDate: Value(d.dueDate), createdBy: Value(existing?.createdBy ?? session.userId),
            copiedFrom: Value(existing?.copiedFrom), updatedAt: Value(now), deviceId: Value(session.deviceId), dirty: const Value(true)));
      for (final TableInfo t in [db.projectLocations, db.projectComponents, db.projectPlans, db.projectMembers]) {
        await db.customUpdate('UPDATE ${t.actualTableName} SET retired = 1, dirty = 1, updated_at = ? WHERE project_id = ? AND retired = 0',
            variables: [Variable(now), Variable(id)], updates: {t});
      }
      final s = stamp();
      for (final e in d.locations.entries) {
        await db.into(db.projectLocations).insert(ProjectLocationsCompanion.insert(
            id: _uuid.v4(), orgId: s.org, projectId: id, level: e.key.$1, targetId: e.key.$2, include: Value(e.value), dirty: const Value(true), deviceId: Value(s.device)));
      }
      for (final e in d.components.entries) {
        final req = Value(d.requiredTemplates.contains(e.key));
        // Only roles allowed to configure visibility can change it; others keep what was there.
        final vis = canSetVisibility ? d.visibility[e.key] : previous[e.key];
        final visible = Value(vis == null ? null : (vis.toList()..sort()).join(','));
        if (e.value == null) {
          await db.into(db.projectComponents).insert(ProjectComponentsCompanion.insert(
              id: _uuid.v4(), orgId: org, projectId: id, templateKey: e.key, requiredFlag: req, visibleRoles: visible, dirty: const Value(true)));
        } else {
          for (final item in e.value!) {
            await db.into(db.projectComponents).insert(ProjectComponentsCompanion.insert(
                id: _uuid.v4(), orgId: org, projectId: id, templateKey: e.key, itemKey: Value(item), requiredFlag: req, visibleRoles: visible, dirty: const Value(true)));
          }
        }
      }
      for (final pid in d.planIds) {
        await db.into(db.projectPlans).insert(ProjectPlansCompanion.insert(id: _uuid.v4(), orgId: org, projectId: id, floorPlanId: pid, dirty: const Value(true)));
      }
      for (final (email, role) in d.members) {
        await db.into(db.projectMembers).insert(ProjectMembersCompanion.insert(
            id: _uuid.v4(), orgId: org, projectId: id, email: email.trim().toLowerCase(), projectRole: role, dirty: const Value(true)));
      }
      // Queue everything for sync, and audit the project as one change.
      final p = await (db.select(db.surveyProjects)..where((x) => x.id.equals(id))).getSingle();
      await _queue('survey_projects', id, p);
      for (final r in await (db.select(db.projectLocations)..where((x) => x.projectId.equals(id))).get()) {
        await _queue('project_locations', r.id, r);
      }
      for (final r in await (db.select(db.projectComponents)..where((x) => x.projectId.equals(id))).get()) {
        await _queue('project_components', r.id, r);
      }
      for (final r in await (db.select(db.projectPlans)..where((x) => x.projectId.equals(id))).get()) {
        await _queue('project_plans', r.id, r);
      }
      for (final r in await (db.select(db.projectMembers)..where((x) => x.projectId.equals(id))).get()) {
        await _queue('project_members', r.id, r);
      }
      await db.into(db.auditEvents).insert(AuditEventsCompanion.insert(
          id: _uuid.v4(), orgId: org, userId: session.userId, deviceId: session.deviceId, entity: 'survey_projects', entityId: id,
          action: existing == null ? 'insert' : 'update', afterJson: Value(jsonEncode(p.toJson())), at: now));
    });
    return id;
  }

  /// Starts next cycle's project from this one (new name, Draft, no results).
  Future<String> copy(String id, {String? name}) async {
    final d = await loadDraft(id);
    final copy = ProjectDraft(
      name: name ?? 'Copy of ${d.name}', description: d.description, status: 'draft',
      locations: Map.of(d.locations), components: Map.of(d.components), requiredTemplates: Set.of(d.requiredTemplates),
      visibility: {for (final e in d.visibility.entries) e.key: Set.of(e.value)},
      planIds: Set.of(d.planIds), members: List.of(d.members),
    );
    final newId = await save(copy);
    await (db.update(db.surveyProjects)..where((p) => p.id.equals(newId))).write(SurveyProjectsCompanion(copiedFrom: Value(id)));
    return newId;
  }

  /// Turns the stored scope into rooms, floors and components.
  Future<ProjectScope> resolve(String projectId) async {
    final project = await (db.select(db.surveyProjects)..where((p) => p.id.equals(projectId))).getSingle();
    final d = await loadDraft(projectId);
    final buildings = {for (final b in await db.select(db.buildings).get()) b.id: b};
    final floors = {for (final f in await db.select(db.floors).get()) f.id: f};
    final rooms = await (db.select(db.rooms)..where((r) => r.retired.equals(false))).get();
    final roomIds = <String>{}, floorIds = <String>{};
    for (final r in rooms) {
      final f = floors[r.floorId];
      final b = f == null ? null : buildings[f.buildingId];
      if (f == null || b == null) continue;
      final chain = [('site', b.siteId), ('building', b.id), ('floor', f.id), if (r.unitId != null) ('unit', r.unitId!), ('room', r.id)];
      final included = chain.any((k) => d.locations[k] == true);
      final excluded = chain.any((k) => d.locations[k] == false);
      if (included && !excluded) {
        roomIds.add(r.id);
        floorIds.add(f.id);
      }
    }
    return ProjectScope(project, roomIds, floorIds, d.components, d.visibility);
  }

  /// Plans that cover any floor in the project scope (offered automatically).
  Future<List<FloorPlan>> plansFor(Set<String> floorIds) async {
    final plans = await (db.select(db.floorPlans)..where((p) => p.retired.equals(false))).get();
    return plans.where((p) => (jsonDecode(p.floorIdsJson) as List).cast<String>().any(floorIds.contains)).toList();
  }

  Future<void> _queue(String entity, String id, DataClass row) => db.into(db.outbox).insert(OutboxCompanion.insert(
      entity: entity, entityId: id, op: 'upsert',
      payloadJson: jsonEncode(row.toJson(serializer: const _IsoSerializer()))));
}

class SyncColumnsCompanion {
  SyncColumnsCompanion(this.org, this.now, this.device);
  final String org;
  final DateTime now;
  final String device;
}

class _IsoSerializer extends ValueSerializer {
  const _IsoSerializer();
  @override
  T fromJson<T>(dynamic json) => const ValueSerializer.defaults().fromJson<T>(json);
  @override
  dynamic toJson<T>(T value) => value is DateTime ? value.toUtc().toIso8601String() : const ValueSerializer.defaults().toJson<T>(value);
}
