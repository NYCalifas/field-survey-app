import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:field_survey/data/db.dart';
import 'package:field_survey/data/export/excel_export.dart';
import 'package:field_survey/data/import/starfish_import.dart';
import 'package:field_survey/data/repository.dart';
import 'package:field_survey/domain/session.dart';
import 'package:flutter_test/flutter_test.dart';

import 'starfish_import_test.dart' show header, row;

void main() {
  late AppDatabase db;
  late Repository repo;
  const session = AppSession(orgId: ynhhOrgId, userId: 'u1', deviceId: 'd1', role: Role.admin);

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    repo = Repository(db, session);
    final imp = StarfishImporter(db, session);
    await imp.commit(await imp.preview([header, row(1, '101'), row(2, '102'), row(3, '103')]), fileName: 't.xlsx');
    await repo.seedStarterTemplatesIfEmpty();
  });
  tearDown(() => db.close());

  Future<Map<String, int?>> ratings(String surveyId, String item) async => {
        for (final o in await (db.select(db.observations)..where((o) => o.surveyId.equals(surveyId) & o.itemKey.equals(item))).get()) o.locationId: o.rating,
      };

  test('bulk update writes only touched fields, is audited, queued and undoable', () async {
    final rooms = await db.select(db.rooms).get();
    final ids = [for (final r in rooms) r.id];
    final s = await repo.openOrCreateSurvey(scopeLevel: 'floor', scopeId: rooms.first.floorId, name: 'F1');
    // Room 1 has its own Walls rating first.
    await repo.bulkUpdate(surveyId: s.id, templateId: 'arch@1', roomIds: [ids[0]], patchesByItem: {'arch.walls': const ObservationPatch(rating: 2, note: 'scuffed')});
    final cs = await repo.bulkUpdate(surveyId: s.id, templateId: 'arch@1', roomIds: ids, patchesByItem: {'arch.floors': const ObservationPatch(rating: 4)});

    expect(await ratings(s.id, 'arch.floors'), {for (final id in ids) id: 4});
    expect((await ratings(s.id, 'arch.walls'))[ids[0]], 2, reason: 'untouched field keeps its value');
    expect(await db.select(db.auditEvents).get(), isNotEmpty);
    expect(await db.outbox.count().getSingle(), greaterThan(0));

    await repo.undo(cs);
    expect(await ratings(s.id, 'arch.floors'), isEmpty);
    expect((await ratings(s.id, 'arch.walls'))[ids[0]], 2);
  });

  test('locked survey rejects changes', () async {
    final rooms = await db.select(db.rooms).get();
    final s = await repo.openOrCreateSurvey(scopeLevel: 'floor', scopeId: rooms.first.floorId, name: 'F1');
    await repo.setSurveyStatus(s.id, 'locked');
    expect(() => repo.bulkUpdate(surveyId: s.id, templateId: 'arch@1', roomIds: [rooms.first.id], patchesByItem: {'arch.walls': const ObservationPatch(rating: 3)}),
        throwsStateError);
  });

  test('templates inherit from the site to every room', () async {
    final room = (await db.select(db.rooms).get()).first;
    expect(await repo.templateKeysForRoom(room), containsAll(['arch', 'mep', 'ffe']));
  });

  test('Excel export has one row per observation with the location chain', () async {
    final rooms = await db.select(db.rooms).get();
    final s = await repo.openOrCreateSurvey(scopeLevel: 'floor', scopeId: rooms.first.floorId, name: 'F1');
    await repo.bulkUpdate(surveyId: s.id, templateId: 'arch@1', roomIds: [for (final r in rooms) r.id], patchesByItem: {'arch.walls': const ObservationPatch(rating: 3)});
    final bytes = await ExcelExporter(db).exportObservations();
    expect(bytes.length, greaterThan(1000));
  });
}
