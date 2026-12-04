import 'package:drift/native.dart';
import 'package:field_survey/data/db.dart';
import 'package:field_survey/data/import/starfish_import.dart';
import 'package:field_survey/data/repository.dart';
import 'package:field_survey/domain/session.dart';
import 'package:flutter_test/flutter_test.dart';

import 'starfish_import_test.dart' show header, row;

/// Two surveyors start the same floor while offline. Once synced, their work
/// must land in one survey and one row per room and item, not duplicates.
void main() {
  Future<(AppDatabase, Repository)> device(String user, String dev) async {
    final db = AppDatabase(NativeDatabase.memory());
    final s = AppSession(orgId: ynhhOrgId, userId: user, deviceId: dev, role: Role.facilitiesManager);
    final imp = StarfishImporter(db, s);
    await imp.commit(await imp.preview([header, row(1, '101'), row(2, '102')]), fileName: 't.xlsx');
    final repo = Repository(db, s);
    await repo.seedStarterTemplatesIfEmpty();
    return (db, repo);
  }

  test('offline devices share survey and observation ids; history is queued for sync', () async {
    final (dbA, a) = await device('alice', 'ipad-1');
    final (dbB, b) = await device('bob', 'laptop-2');
    addTearDown(dbA.close);
    addTearDown(dbB.close);
    final floorA = (await dbA.select(dbA.rooms).get()).first.floorId;
    final floorB = (await dbB.select(dbB.rooms).get()).first.floorId;
    expect(floorA, floorB, reason: 'imported base data has stable ids');

    final sa = await a.openOrCreateSurvey(scopeLevel: 'floor', scopeId: floorA, name: 'F1');
    final sb = await b.openOrCreateSurvey(scopeLevel: 'floor', scopeId: floorB, name: 'F1');
    expect(sa.id, sb.id);

    final room = (await dbA.select(dbA.rooms).get()).first.id;
    await a.bulkUpdate(surveyId: sa.id, templateId: 'arch@1', roomIds: [room], patchesByItem: {'arch.walls': const ObservationPatch(rating: 4)});
    await b.bulkUpdate(surveyId: sb.id, templateId: 'arch@1', roomIds: [room], patchesByItem: {'arch.walls': const ObservationPatch(rating: 2)});
    final oa = await dbA.select(dbA.observations).getSingle();
    final ob = await dbB.select(dbB.observations).getSingle();
    expect(oa.id, ob.id, reason: 'same row, so the server keeps one value (last synced wins)');

    final queued = await (dbA.select(dbA.outbox)..where((o) => o.entity.equals('audit_events'))).get();
    expect(queued, isNotEmpty, reason: 'change history goes to the server too');

    // A new round after approval gets a new id.
    await a.setSurveyStatus(sa.id, 'approved');
    final next = await a.openOrCreateSurvey(scopeLevel: 'floor', scopeId: floorA, name: 'F1 round 2');
    expect(next.id, isNot(sa.id));
  });
}
