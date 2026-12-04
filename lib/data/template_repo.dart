// Template builder storage. Any assessment type can be configured as data.
// A published version is never edited: changing it creates the next
// version as a draft, and surveys keep the ratings recorded on older ones.
import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../domain/rating_scale.dart';
import '../domain/session.dart';
import 'db.dart';

class ItemDraft {
  ItemDraft({this.itemKey, required this.name, this.code, this.help, this.noteAtOrBelow = 2, this.weight = 1});
  String? itemKey; // stable across versions; generated for new items
  String name;
  String? code;
  String? help;
  int noteAtOrBelow;
  double weight; // relative weight in the room's overall rating
}

class CategoryDraft {
  CategoryDraft({required this.name, List<ItemDraft>? items}) : items = items ?? [];
  String name;
  final List<ItemDraft> items;
}

class TemplateDraft {
  TemplateDraft({this.templateKey, required this.name, required this.discipline, this.optionalPack = false, List<CategoryDraft>? categories})
      : categories = categories ?? [];
  String? templateKey;
  String name;
  String discipline;
  bool optionalPack;
  final List<CategoryDraft> categories;
}

class TemplateSummary {
  TemplateSummary(this.latest, this.publishedVersion);
  final Template latest;
  final int? publishedVersion;
  bool get hasDraft => !latest.published;
  bool get archived => latest.retired;
}

/// Where a template is used. A template that was never used can be deleted;
/// one with ratings or in a project can only be archived, so history and
/// reports stay intact.
class TemplateUsage {
  const TemplateUsage(this.observations, this.projects);
  final int observations;
  final int projects;
  bool get unused => observations == 0 && projects == 0;
}

class TemplateRepo {
  TemplateRepo(this.db, this.session);
  final AppDatabase db;
  final AppSession session;
  static const _uuid = Uuid();

  bool get canEdit => Permissions.can(session.role, 'templates.edit');

  Stream<List<TemplateSummary>> watchAll() => db.select(db.templates).watch().map((all) {
        final byKey = <String, List<Template>>{};
        for (final t in all) {
          (byKey[t.templateKey] ??= []).add(t);
        }
        return [
          for (final list in byKey.values)
            TemplateSummary(
              list.reduce((a, b) => a.version >= b.version ? a : b),
              list.where((t) => t.published).map((t) => t.version).fold<int?>(null, (m, v) => m == null || v > m ? v : m),
            ),
        ]..sort((a, b) => a.latest.name.compareTo(b.latest.name));
      });

  Future<TemplateDraft> load(String templateId) async {
    final t = await (db.select(db.templates)..where((x) => x.id.equals(templateId))).getSingle();
    final cats = await (db.select(db.templateCategories)..where((c) => c.templateId.equals(templateId))..orderBy([(c) => OrderingTerm(expression: c.sortOrder)])).get();
    final d = TemplateDraft(templateKey: t.templateKey, name: t.name, discipline: t.discipline, optionalPack: t.optionalPack);
    for (final c in cats) {
      final items = await (db.select(db.templateItems)..where((i) => i.categoryId.equals(c.id))..orderBy([(i) => OrderingTerm(expression: i.sortOrder)])).get();
      d.categories.add(CategoryDraft(name: c.name, items: [
        for (final i in items) ItemDraft(itemKey: i.itemKey, name: i.name, code: i.uniformat, help: i.helpText, noteAtOrBelow: i.noteRequiredAtOrBelow, weight: i.weight),
      ]));
    }
    return d;
  }

  /// Saves as the draft version: overwrites an existing draft, or creates
  /// version N+1 when the latest version is published. Returns the template id.
  Future<String> saveDraft(TemplateDraft d) async {
    if (!canEdit) throw StateError('Your role cannot edit templates');
    if (d.name.trim().isEmpty) throw ArgumentError('Template name is required');
    if (d.categories.every((c) => c.items.isEmpty)) throw ArgumentError('Add at least one item');
    final key = d.templateKey ?? _slug(d.name, await _usedKeys());
    d.templateKey = key;
    final versions = await (db.select(db.templates)..where((t) => t.templateKey.equals(key))).get();
    final latest = versions.isEmpty ? null : versions.reduce((a, b) => a.version >= b.version ? a : b);
    final version = latest == null ? 1 : (latest.published ? latest.version + 1 : latest.version);
    final id = '$key@$version';
    final usedItemKeys = <String>{for (final c in d.categories) for (final i in c.items) if (i.itemKey != null) i.itemKey!};
    final scale = await (db.select(db.ratingScales)..limit(1)).getSingleOrNull();
    await db.transaction(() async {
      if (latest != null && !latest.published) await _deleteVersion(latest.id);
      if (scale == null) {
        const s = ConditionScale.standard;
        await db.into(db.ratingScales).insert(RatingScalesCompanion.insert(id: s.id, orgId: session.orgId, name: s.name, valuesJson: jsonEncode(s.toJson())));
      }
      await db.into(db.templates).insert(TemplatesCompanion.insert(
          id: id, orgId: session.orgId, templateKey: key, version: version, name: d.name.trim(), discipline: d.discipline.trim().isEmpty ? 'General' : d.discipline.trim(),
          scaleId: scale?.id ?? ConditionScale.standard.id, published: const Value(false), optionalPack: Value(d.optionalPack), dirty: const Value(true), deviceId: Value(session.deviceId)));
      for (var ci = 0; ci < d.categories.length; ci++) {
        final c = d.categories[ci];
        final cid = '$id/c$ci';
        await db.into(db.templateCategories).insert(TemplateCategoriesCompanion.insert(id: cid, orgId: session.orgId, templateId: id, name: c.name.trim(), sortOrder: ci, dirty: const Value(true)));
        for (var ii = 0; ii < c.items.length; ii++) {
          final it = c.items[ii];
          it.itemKey ??= _slug('$key.${it.name}', usedItemKeys);
          usedItemKeys.add(it.itemKey!);
          await db.into(db.templateItems).insert(TemplateItemsCompanion.insert(
              id: '$id/${it.itemKey}', orgId: session.orgId, categoryId: cid, itemKey: it.itemKey!, name: it.name.trim(),
              uniformat: Value(it.code?.trim().isEmpty ?? true ? null : it.code!.trim()), helpText: Value(it.help),
              noteRequiredAtOrBelow: Value(it.noteAtOrBelow), weight: Value(it.weight < 0 ? 0 : it.weight), sortOrder: ii, dirty: const Value(true)));
        }
      }
      await _audit(id, 'save-draft');
    });
    return id;
  }

  /// Publishes a draft version; it syncs to every device and becomes read-only.
  Future<void> publish(String templateId) async {
    if (!canEdit) throw StateError('Your role cannot edit templates');
    await db.transaction(() async {
      await (db.update(db.templates)..where((t) => t.id.equals(templateId)))
          .write(TemplatesCompanion(published: const Value(true), dirty: const Value(true), updatedAt: Value(DateTime.now().toUtc())));
      final t = await (db.select(db.templates)..where((x) => x.id.equals(templateId))).getSingle();
      await _queue('templates', t.id, t);
      for (final c in await (db.select(db.templateCategories)..where((c) => c.templateId.equals(templateId))).get()) {
        await _queue('template_categories', c.id, c);
        for (final i in await (db.select(db.templateItems)..where((i) => i.categoryId.equals(c.id))).get()) {
          await _queue('template_items', i.id, i);
        }
      }
      await _audit(templateId, 'publish');
    });
  }

  Future<TemplateUsage> usage(String templateKey) async {
    final ids = [for (final t in await (db.select(db.templates)..where((t) => t.templateKey.equals(templateKey))).get()) t.id];
    final obs = await (db.selectOnly(db.observations)..addColumns([db.observations.id.count()])..where(db.observations.templateId.isIn(ids)))
        .map((r) => r.read(db.observations.id.count()) ?? 0)
        .getSingle();
    final projects = await (db.selectOnly(db.projectComponents, distinct: true)
          ..addColumns([db.projectComponents.projectId])
          ..where(db.projectComponents.templateKey.equals(templateKey) & db.projectComponents.retired.equals(false)))
        .get();
    return TemplateUsage(obs, projects.length);
  }

  /// Archive (or restore) every version: hidden from new projects and the
  /// template picker; existing ratings, reports and projects keep it.
  Future<void> setArchived(String templateKey, bool archived) async {
    if (!canEdit) throw StateError('Your role cannot edit templates');
    await db.transaction(() async {
      final versions = await (db.select(db.templates)..where((t) => t.templateKey.equals(templateKey))).get();
      for (final v in versions) {
        await (db.update(db.templates)..where((t) => t.id.equals(v.id)))
            .write(TemplatesCompanion(retired: Value(archived), dirty: const Value(true), updatedAt: Value(DateTime.now().toUtc())));
        if (v.published) await _queue('templates', v.id, await (db.select(db.templates)..where((t) => t.id.equals(v.id))).getSingle());
      }
      await _audit(templateKey, archived ? 'archive' : 'restore');
    });
  }

  /// Permanently deletes a template that was never used (no ratings, no projects).
  Future<void> deleteUnused(String templateKey) async {
    if (!canEdit) throw StateError('Your role cannot edit templates');
    if (!(await usage(templateKey)).unused) throw StateError('This template has been used. Archive it instead.');
    await db.transaction(() async {
      final versions = await (db.select(db.templates)..where((t) => t.templateKey.equals(templateKey))).get();
      for (final v in versions) {
        final cats = await (db.select(db.templateCategories)..where((c) => c.templateId.equals(v.id))).get();
        for (final c in cats) {
          for (final i in await (db.select(db.templateItems)..where((i) => i.categoryId.equals(c.id))).get()) {
            if (v.published) await _queueDelete('template_items', i.id);
          }
          if (v.published) await _queueDelete('template_categories', c.id);
        }
        if (v.published) await _queueDelete('templates', v.id);
        for (final c in cats) {
          await (db.delete(db.templateItems)..where((i) => i.categoryId.equals(c.id))).go();
        }
        await (db.delete(db.templateCategories)..where((c) => c.templateId.equals(v.id))).go();
        await (db.delete(db.templates)..where((t) => t.id.equals(v.id))).go();
      }
      for (final a in await (db.select(db.parameterAssignments)..where((a) => a.templateKey.equals(templateKey))).get()) {
        await _queueDelete('parameter_assignments', a.id);
      }
      await (db.delete(db.parameterAssignments)..where((a) => a.templateKey.equals(templateKey))).go();
      await _audit(templateKey, 'delete');
    });
  }

  Future<void> _queueDelete(String entity, String id) =>
      db.into(db.outbox).insert(OutboxCompanion.insert(entity: entity, entityId: id, op: 'delete', payloadJson: '{}'));

  Future<void> discardDraft(String templateId) => db.transaction(() async {
        await _deleteVersion(templateId);
        await _audit(templateId, 'discard-draft');
      });

  Future<void> _deleteVersion(String templateId) async {
    final cats = await (db.select(db.templateCategories)..where((c) => c.templateId.equals(templateId))).get();
    for (final c in cats) {
      await (db.delete(db.templateItems)..where((i) => i.categoryId.equals(c.id))).go();
    }
    await (db.delete(db.templateCategories)..where((c) => c.templateId.equals(templateId))).go();
    await (db.delete(db.templates)..where((t) => t.id.equals(templateId) & t.published.equals(false))).go();
  }

  Future<Set<String>> _usedKeys() async => {for (final t in await db.select(db.templates).get()) t.templateKey};

  static String _slug(String s, Set<String> used) {
    var base = s.toLowerCase().replaceAll(RegExp(r'[^a-z0-9.]+'), '-').replaceAll(RegExp(r'^-+|-+$'), '');
    if (base.isEmpty) base = 'template';
    var k = base;
    for (var n = 2; used.contains(k); n++) {
      k = '$base-$n';
    }
    return k;
  }

  Future<void> _queue(String entity, String id, DataClass row) => db.into(db.outbox).insert(OutboxCompanion.insert(
      entity: entity, entityId: id, op: 'upsert',
      payloadJson: jsonEncode(row.toJson(serializer: const _Iso()))));

  Future<void> _audit(String id, String action) => db.into(db.auditEvents).insert(AuditEventsCompanion.insert(
      id: _uuid.v4(), orgId: session.orgId, userId: session.userId, deviceId: session.deviceId,
      entity: 'templates', entityId: id, action: action, at: DateTime.now().toUtc()));
}

class _Iso extends ValueSerializer {
  const _Iso();
  @override
  T fromJson<T>(dynamic json) => const ValueSerializer.defaults().fromJson<T>(json);
  @override
  dynamic toJson<T>(T value) => value is DateTime ? value.toUtc().toIso8601String() : const ValueSerializer.defaults().toJson<T>(value);
}
