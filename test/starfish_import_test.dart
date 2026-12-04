import 'package:drift/native.dart';
import 'package:field_survey/data/db.dart';
import 'package:field_survey/data/import/starfish_import.dart';
import 'package:field_survey/domain/session.dart';
import 'package:flutter_test/flutter_test.dart';

const header = ['Site Code', 'Site Name', 'Building Address 1', 'Building Code', 'Building Name', 'Building Type', 'Floor Code', 'Floor',
  'Room Number', 'Room Name', 'Room Status', 'Room Type', 'Suite Name', 'Sub-Building Id', 'Zone', 'Room Suite/Unit Type of Care', 'Room NSF', 'Room ID'];

List<Object?> row(int id, String number, {String? suite = 'Suite A', String b = 'B1', String floor = '01', String name = 'OFFICE'}) =>
    ['S', 'Site', '1 Main St', b, 'Building $b', 'Hospital', floor, '1ST FLOOR', number, name, 'N/A', 'OFFICE', suite, 1, 'Z', null, 120.5, id];

void main() {
  late AppDatabase db;
  const session = AppSession(orgId: ynhhOrgId, userId: 'u1', deviceId: 'd1', role: Role.admin);
  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  test('builds the tree from a flat file; blank suite is allowed', () async {
    final imp = StarfishImporter(db, session);
    final p = await imp.preview([header, row(1, '101'), row(2, '102'), row(3, 'CORR', suite: null), row(4, '201', b: 'B2')]);
    expect(p.missingColumns, isEmpty);
    expect(p.roomsAdded, hasLength(4));
    expect(p.sites, hasLength(1));
    expect(p.buildings, hasLength(2));
    expect(p.floors, hasLength(2));
    expect(p.units, hasLength(2)); // Suite A in B1 and in B2 are different units
    expect(p.roomsWithoutUnit, 1);
    await imp.commit(p, fileName: 'a.xlsx');
    expect(await db.select(db.rooms).get(), hasLength(4));
  });

  test('rejects duplicates and missing keys with row numbers', () async {
    final p = await StarfishImporter(db, session).preview([header, row(1, '101'), row(1, '101-dup'), row(0, '103')..[17] = null]);
    expect(p.roomsAdded, hasLength(1));
    expect(p.rejected.map((r) => r.rowNumber), [3, 4]);
  });

  test('re-import updates in place by Room ID and retires missing rooms', () async {
    final imp = StarfishImporter(db, session);
    await imp.commit(await imp.preview([header, row(1, '101'), row(2, '102')]), fileName: 'v1.xlsx');
    final p = await imp.preview([header, row(1, '101', name: 'CONFERENCE')]);
    expect(p.roomsAdded, isEmpty);
    expect(p.roomsChanged.single.fields.keys, ['Room Name']);
    expect(p.roomsRetired.single.sourceRoomId, 2);
    await imp.commit(p, fileName: 'v2.xlsx');
    final rooms = {for (final r in await db.select(db.rooms).get()) r.sourceRoomId: r};
    expect(rooms[1]!.name, 'CONFERENCE');
    expect(rooms[2]!.retired, isTrue);
    expect(await db.select(db.importBatches).get(), hasLength(2));
  });

  test('reports missing required columns', () async {
    final p = await StarfishImporter(db, session).preview([header.where((h) => h != 'Room ID').toList(), row(1, '101')]);
    expect(p.missingColumns, ['Room ID']);
    expect(p.canCommit, isFalse);
  });
}
