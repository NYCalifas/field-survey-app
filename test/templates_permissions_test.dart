import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:field_survey/data/db.dart';
import 'package:field_survey/data/permissions_repo.dart';
import 'package:field_survey/data/projects.dart';
import 'package:field_survey/data/repository.dart';
import 'package:field_survey/data/template_repo.dart';
import 'package:field_survey/domain/session.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  const admin = AppSession(orgId: ynhhOrgId, userId: 'admin', deviceId: 'd', role: Role.admin);
  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() async {
    Permissions.current = {for (final e in Permissions.defaults.entries) e.key: {...e.value}};
    await db.close();
  });

  test('any assessment type can be built, published and versioned', () async {
    final repo = TemplateRepo(db, admin);
    final id = await repo.saveDraft(TemplateDraft(name: 'Signage and wayfinding', discipline: 'Signage', categories: [
      CategoryDraft(name: 'Signs', items: [ItemDraft(name: 'Room ID sign', code: 'SG-01'), ItemDraft(name: 'Directional sign')]),
    ]));
    expect(id, 'signage-and-wayfinding@1');
    expect(await Repository(db, admin).publishedTemplates(), isEmpty, reason: 'drafts are not offered to surveyors');
    await repo.publish(id);
    expect((await Repository(db, admin).publishedTemplates()).single.discipline, 'Signage');

    // Editing a published version makes v2 as a draft and keeps item keys stable.
    final d = await repo.load(id);
    d.categories.single.items.add(ItemDraft(name: 'Evacuation map'));
    final v2 = await repo.saveDraft(d);
    expect(v2, 'signage-and-wayfinding@2');
    final v1Items = (await repo.load(id)).categories.single.items.map((i) => i.itemKey).toList();
    final v2Items = (await repo.load(v2)).categories.single.items.map((i) => i.itemKey).toList();
    expect(v2Items.take(2), v1Items);
    expect(v1Items, hasLength(2), reason: 'published version unchanged');
  });

  test('admin can change role permissions; admin cannot be locked out', () async {
    final perms = PermissionsRepo(db, admin);
    final sub = perms.watch().listen((_) {});
    expect(Permissions.can(Role.spaceManagementSpecialist, 'project.setup'), isFalse);
    await perms.set(Role.spaceManagementSpecialist, 'project.setup', true);
    await perms.set(Role.admin, 'roles.manage', false);
    await pumpEventQueue();
    expect(Permissions.can(Role.spaceManagementSpecialist, 'project.setup'), isTrue);
    expect(Permissions.can(Role.admin, 'roles.manage'), isTrue);
    expect(() => PermissionsRepo(db, const AppSession(orgId: ynhhOrgId, userId: 'p', deviceId: 'd', role: Role.spaceManagementSpecialist)).set(Role.consultant, 'export', true),
        throwsStateError);
    await sub.cancel();
  });

  test('component visibility per role, set only by roles allowed to', () async {
    final svc = ProjectService(db, admin);
    final id = await svc.save(ProjectDraft(name: 'P', components: {'arch': null, 'ffe': null}, visibility: {'ffe': {'space_mgmt_specialist'}}));
    final scope = await svc.resolve(id);
    expect(scope.visibleTo('ffe', Role.spaceManagementSpecialist), isTrue);
    expect(scope.visibleTo('ffe', Role.consultant), isFalse);
    expect(scope.visibleTo('ffe', Role.admin), isTrue);
    expect(scope.visibleTo('arch', Role.consultant), isTrue);

    // A facilities manager can set up projects but not visibility (by default): their change is ignored.
    final fm = ProjectService(db, const AppSession(orgId: ynhhOrgId, userId: 'fm', deviceId: 'd', role: Role.facilitiesManager));
    final d = await fm.loadDraft(id)..visibility.remove('ffe');
    await fm.save(d);
    expect((await svc.resolve(id)).visibleTo('ffe', Role.consultant), isFalse);
    expect(await db.select(db.surveyProjects).get(), hasLength(1));
    expect(await (db.select(db.projectComponents)..where((c) => c.retired.equals(false))).get(), hasLength(2));
  });

  test('unused templates can be deleted; used ones only archived', () async {
    final repo = TemplateRepo(db, admin);
    final r = Repository(db, admin);
    final id = await repo.saveDraft(TemplateDraft(name: 'Scratch', discipline: 'Test', categories: [CategoryDraft(name: 'C', items: [ItemDraft(name: 'A')])]));
    await repo.publish(id);
    expect((await repo.usage('scratch')).unused, isTrue);
    await repo.deleteUnused('scratch');
    expect(await db.select(db.templates).get(), isEmpty);
    expect(await (db.select(db.outbox)..where((o) => o.op.equals('delete') & o.entity.equals('templates'))).get(), hasLength(1));

    final id2 = await repo.saveDraft(TemplateDraft(name: 'Used', discipline: 'Test', categories: [CategoryDraft(name: 'C', items: [ItemDraft(name: 'A')])]));
    await repo.publish(id2);
    final s = await r.openOrCreateSurvey(scopeLevel: 'floor', scopeId: 'f1', name: 'F');
    await r.bulkUpdate(surveyId: s.id, templateId: id2, roomIds: ['room1'], patchesByItem: {'used.a': const ObservationPatch(rating: 3)});
    expect((await repo.usage('used')).observations, 1);
    expect(() => repo.deleteUnused('used'), throwsStateError);
    await repo.setArchived('used', true);
    expect((await r.publishedTemplates()).map((t) => t.templateKey), isNot(contains('used')));
    expect((await r.publishedTemplates(includeArchived: true)).map((t) => t.templateKey), contains('used'));
    await repo.setArchived('used', false);
    expect((await r.publishedTemplates()).map((t) => t.templateKey), contains('used'));
  });

  test('admin can add a custom role based on an existing one', () async {
    final perms = PermissionsRepo(db, admin);
    final roles = <List<Role>>[];
    final sub1 = perms.watchRoles().listen(roles.add);
    final sub2 = perms.watch().listen((_) {});
    await perms.createRole(label: 'Infection preventionist', basedOn: Role.spaceManagementSpecialist, description: 'ICRA rounds');
    await pumpEventQueue();
    final ip = Role.fromCode('infection_preventionist')!;
    expect(ip.label, 'Infection preventionist');
    expect(Role.values, contains(ip));
    expect(Permissions.can(ip, 'export'), isTrue, reason: 'copied from Space management specialist');
    expect(Permissions.can(ip, 'project.setup'), isFalse);
    await perms.set(ip, 'project.setup', true);
    await pumpEventQueue();
    expect(Permissions.can(ip, 'project.setup'), isTrue);
    expect(() => perms.createRole(label: 'infection preventionist', basedOn: Role.consultant), throwsArgumentError);
    expect(() => perms.setArchived(Role.consultant, true), throwsStateError, reason: 'built-in roles stay');

    await perms.setArchived(ip, true);
    await pumpEventQueue();
    expect(Role.values, isNot(contains(ip)));
    expect(Role.fromCode('infection_preventionist')?.archived, isTrue, reason: 'old records still resolve the name');
    expect(await (db.select(db.outbox)..where((o) => o.entity.equals('custom_roles'))).get(), isNotEmpty);
    await sub1.cancel();
    await sub2.cancel();
    Role.custom = const [];
  });
}
