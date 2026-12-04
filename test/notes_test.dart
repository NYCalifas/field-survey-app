import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:excel/excel.dart';
import 'package:field_survey/data/db.dart';
import 'package:field_survey/data/export/excel_export.dart';
import 'package:field_survey/data/import/starfish_import.dart';
import 'package:field_survey/data/notes.dart';
import 'package:field_survey/data/repository.dart';
import 'package:field_survey/domain/session.dart';
import 'package:field_survey/features/survey/room_screen.dart';
import 'package:field_survey/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'starfish_import_test.dart' show header, row;

void main() {
  late AppDatabase db;
  late List<Room> rooms;
  late Survey survey;
  const harvey = AppSession(orgId: ynhhOrgId, userId: 'u1', deviceId: 'd1', role: Role.facilitiesManager, displayName: 'Harvey U');
  const dana = AppSession(orgId: ynhhOrgId, userId: 'u2', deviceId: 'd2', role: Role.consultant);

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    final imp = StarfishImporter(db, harvey);
    await imp.commit(await imp.preview([header, row(1, '101'), row(2, '102')]), fileName: 't.xlsx');
    final repo = Repository(db, harvey);
    await repo.seedStarterTemplatesIfEmpty();
    rooms = await db.select(db.rooms).get();
    survey = await repo.openOrCreateSurvey(scopeLevel: 'floor', scopeId: rooms.first.floorId, name: 'F1');
  });
  tearDown(() => db.close());

  test('notes add up with name and time; nothing is replaced', () async {
    final notes = NotesRepo(db, harvey);
    await notes.add(surveyId: survey.id, roomIds: [rooms[0].id], body: 'Scuffed', templateId: 'arch@1', itemKey: 'arch.walls');
    await notes.add(surveyId: survey.id, roomIds: [rooms[0].id], body: '  Patched since  ', templateId: 'arch@1', itemKey: 'arch.walls');
    await notes.add(surveyId: survey.id, roomIds: [rooms[0].id], body: '   ');
    final log = await notes.watchRoom(survey.id, rooms[0].id).first;
    expect([for (final n in log) n.body], ['Scuffed', 'Patched since']);
    expect(log.every((n) => n.authorName == 'Harvey U' && n.authorId == 'u1'), isTrue);
    expect(noteStamp(log.first), startsWith('Harvey U · '));
    final queued = await (db.select(db.outbox)..where((o) => o.entity.equals('notes'))).get();
    expect(queued.length, 2);
  });

  test('a bulk note goes to every selected room as a whole-room note', () async {
    await NotesRepo(db, harvey).add(surveyId: survey.id, roomIds: [rooms[0].id, rooms[1].id], body: 'Ceiling tiles stained');
    for (final r in rooms) {
      final log = await NotesRepo(db, harvey).watchRoom(survey.id, r.id).first;
      expect(log.single.itemKey, isNull);
      expect(log.single.body, 'Ceiling tiles stained');
    }
  });

  test('only the author can remove a note; a local name is asked once', () async {
    final mine = NotesRepo(db, harvey);
    await mine.add(surveyId: survey.id, roomIds: [rooms[0].id], body: 'Mine');
    final n = (await mine.watchRoom(survey.id, rooms[0].id).first).single;
    final other = NotesRepo(db, dana);
    expect(other.canRemove(n), isFalse);
    expect(() => other.remove(n), throwsStateError);
    expect(await other.authorName(), isNull, reason: 'no account name: the app asks');
    await other.setAuthorName(' Dana K ');
    expect(await other.authorName(), 'Dana K');
    await mine.remove(n);
    expect(await mine.watchRoom(survey.id, rooms[0].id).first, isEmpty);
  });

  test('old single notes carry over once as "Earlier note" entries', () async {
    await Repository(db, harvey).bulkUpdate(
        surveyId: survey.id, templateId: 'arch@1', roomIds: [rooms[0].id], patchesByItem: {'arch.walls': const ObservationPatch(rating: 2, note: 'old text')});
    await db.carryOverObservationNotes();
    await db.carryOverObservationNotes(); // safe to run twice
    final log = await NotesRepo(db, harvey).watchRoom(survey.id, rooms[0].id).first;
    expect(log.single.body, 'old text');
    expect(log.single.authorName, 'Earlier note');
    expect(log.single.itemKey, 'arch.walls');
  });

  test('export: Note column is the item log, Notes sheet has every note', () async {
    final repo = Repository(db, harvey);
    await repo.bulkUpdate(surveyId: survey.id, templateId: 'arch@1', roomIds: [rooms[0].id], patchesByItem: {'arch.walls': const ObservationPatch(rating: 2)});
    final notes = NotesRepo(db, harvey);
    await notes.add(surveyId: survey.id, roomIds: [rooms[0].id], body: 'First', templateId: 'arch@1', itemKey: 'arch.walls');
    await notes.add(surveyId: survey.id, roomIds: [rooms[0].id], body: 'Second', templateId: 'arch@1', itemKey: 'arch.walls');
    await notes.add(surveyId: survey.id, roomIds: [rooms[1].id], body: 'Whole room');
    // Whole seconds in the database: space them out so the order is known.
    final all = await db.select(db.notes).get();
    for (final n in all) {
      final i = ['First', 'Second', 'Whole room'].indexOf(n.body);
      await (db.update(db.notes)..where((x) => x.id.equals(n.id))).write(NotesCompanion(createdAt: Value(DateTime.utc(2026, 12, 4, 9, i))));
    }
    final book = Excel.decodeBytes(await ExcelExporter(db).exportObservations());
    final obs = book['Observations'];
    final noteCol = observationColumns.indexOf('Note');
    final walls = obs.rows.skip(1).firstWhere((r) => r[14]?.value.toString() == 'arch.walls' && r[6]?.value.toString() == rooms[0].number);
    final lines = walls[noteCol]!.value.toString().split('\n');
    expect(lines.length, 2);
    expect(lines[0], endsWith('Harvey U] First'));
    expect(lines[1], endsWith('Harvey U] Second'));
    final sheet = book['Notes'];
    expect(sheet.maxRows, 4);
    final bodies = [for (final r in sheet.rows.skip(1)) r[noteColumns.indexOf('Note')]!.value.toString()];
    expect(bodies, containsAll(['First', 'Second', 'Whole room']));
    final whole = sheet.rows.skip(1).firstWhere((r) => r[8]!.value.toString() == 'Whole room');
    expect(whole[7]!.value.toString(), 'Whole room');
    expect(whole[9]!.value.toString(), 'Harvey U');
  });

  testWidgets('room checklist: add an item note and see it stamped in the log', (tester) async {
    tester.view.physicalSize = const Size(1024, 1366);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: [dbProvider.overrideWithValue(db), sessionProvider.overrideWithValue(harvey)],
      child: CupertinoApp(home: RoomScreen(roomId: rooms[0].id, surveyId: survey.id)),
    ));
    Future<void> settle([int n = 6]) async {
      for (var i = 0; i < n; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 40)));
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    await settle();
    expect(find.text('Room notes'), findsOneWidget);
    final first = find.byWidgetPredicate((w) => w is CupertinoTextField && w.placeholder == 'Add a note').first;
    await tester.enterText(first, 'Hole by the door');
    await tester.pump();
    await tester.tap(find.text('Add').at(1));
    await settle();
    expect(find.text('Hole by the door'), findsOneWidget);
    expect(find.textContaining('Harvey U · '), findsOneWidget);
    final saved = await tester.runAsync(() => db.select(db.notes).get());
    expect(saved!.single.itemKey, isNotNull);
    await tester.pumpWidget(const SizedBox());
    await settle(2);
  });
}
