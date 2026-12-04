import 'package:drift/native.dart';
import 'package:field_survey/data/db.dart';
import 'package:field_survey/data/import/starfish_import.dart';
import 'package:field_survey/data/projects.dart';
import 'package:field_survey/domain/session.dart';
import 'package:flutter_test/flutter_test.dart';

import 'starfish_import_test.dart' show header, row;

void main() {
  late AppDatabase db;
  late ProjectService svc;
  const admin = AppSession(orgId: ynhhOrgId, userId: 'admin', deviceId: 'd', role: Role.admin);

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    svc = ProjectService(db, admin);
    final imp = StarfishImporter(db, admin);
    await imp.commit(await imp.preview([header, row(1, '101'), row(2, '102'), row(3, '103', suite: null), row(4, '201', b: 'B2')]), fileName: 't.xlsx');
  });
  tearDown(() => db.close());

  Future<String> buildingId(String code) async => (await (db.select(db.buildings)..where((b) => b.code.equals(code))).getSingle()).id;
  Future<String> roomId(int src) async => (await (db.select(db.rooms)..where((r) => r.sourceRoomId.equals(src))).getSingle()).id;

  test('picking a building includes everything below it, minus excluded rooms', () async {
    final id = await svc.save(ProjectDraft(
      name: 'B1 FCA 2027',
      locations: {('building', await buildingId('B1')): true, ('room', await roomId(2)): false},
      components: {'arch': null, 'mep': {'mep.lighting'}},
      requiredTemplates: {'arch'},
      members: [('Vendor@Example.com', 'consultant')],
    ));
    final scope = await svc.resolve(id);
    expect(scope.roomIds, {await roomId(1), await roomId(3)});
    expect(scope.floorIds, hasLength(1));
    expect(scope.includesItem('arch', 'arch.walls'), isTrue);
    expect(scope.includesItem('mep', 'mep.lighting'), isTrue);
    expect(scope.includesItem('mep', 'mep.diffusers'), isFalse);
    expect(scope.includesTemplate('ffe'), isFalse);
    final d = await svc.loadDraft(id);
    expect(d.members.single, ('vendor@example.com', 'consultant'));
  });

  test('editing replaces the scope; copy starts a draft with the same scope', () async {
    final id = await svc.save(ProjectDraft(name: 'P', locations: {('building', await buildingId('B1')): true}, components: {'arch': null}));
    final d = await svc.loadDraft(id)
      ..locations.clear()
      ..locations[('building', await buildingId('B2'))] = true
      ..status = 'active';
    await svc.save(d);
    expect((await svc.resolve(id)).roomIds, {await roomId(4)});

    final copyId = await svc.copy(id, name: 'P 2028');
    final copy = (await svc.resolve(copyId));
    expect(copy.project.status, 'draft');
    expect(copy.project.copiedFrom, id);
    expect(copy.roomIds, {await roomId(4)});
  });

  test('only roles with project.setup can save', () async {
    final planner = ProjectService(db, const AppSession(orgId: ynhhOrgId, userId: 'p', deviceId: 'd', role: Role.spaceManagementSpecialist));
    expect(() => planner.save(ProjectDraft(name: 'X')), throwsStateError);
    expect(ProjectService(db, const AppSession(orgId: ynhhOrgId, userId: 'f', deviceId: 'd', role: Role.facilitiesManager)).canSetUp, isTrue);
  });
}
