import 'dart:convert';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:drift/native.dart';
import 'package:field_survey/app.dart';
import 'package:field_survey/data/db.dart';
import 'package:field_survey/data/import/starfish_import.dart';
import 'package:field_survey/domain/session.dart';
import 'package:field_survey/features/sync/backend.dart';
import 'package:field_survey/features/sync/sync_service.dart';
import 'package:field_survey/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'starfish_import_test.dart' show header, row;

void main() {
  testWidgets('select rooms on the plan and bulk-apply a rating', (tester) async {
    tester.view.physicalSize = const Size(1366, 1024);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    const session = AppSession(orgId: ynhhOrgId, userId: 'u1', deviceId: 'd1', role: Role.admin);
    final db = AppDatabase(NativeDatabase.memory());
    late String floorId;
    await tester.runAsync(() async {
      final imp = StarfishImporter(db, session);
      await imp.commit(await imp.preview([header, row(1, '101'), row(2, '102'), row(3, '103', suite: null)]), fileName: 't.xlsx');
      floorId = (await db.select(db.floors).get()).single.id;
      await db.into(db.floorPlans).insert(FloorPlansCompanion.insert(
            id: 'p1', orgId: ynhhOrgId, name: 'plan', floorIdsJson: jsonEncode([floorId]), version: 1, source: 'dxf-tags',
            planJson: jsonEncode({
              'format': 'fsplan/1', 'source': 'dxf-tags', 'width': 1000, 'height': 600,
              'layers': {'wall': 'M0 0L1000 0 1000 600 0 600 0 0M500 0L500 600'},
              'rooms': [
                {'sourceRoomId': 1, 'number': '101', 'anchor': [250, 300], 'outline': null},
                {'sourceRoomId': 2, 'number': '102', 'anchor': [750, 300], 'outline': null},
                {'sourceRoomId': 3, 'number': '103', 'anchor': [750, 500], 'outline': [[600, 420], [900, 420], [900, 580], [600, 580]]},
              ],
            })));
    });
    final sync = SyncService(db, NoBackend());

    await tester.pumpWidget(ProviderScope(
      overrides: [dbProvider.overrideWithValue(db), sessionProvider.overrideWithValue(session), syncServiceProvider.overrideWithValue(sync)],
      child: const FieldSurveyApp(home: HomeShell()),
    ));
    Future<void> settle([int n = 8]) async {
      for (var i = 0; i < n; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 40)));
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    await settle();

    // Switch the sidebar to Locations, open the building, then the floor.
    await tester.tap(find.text('Locations'));
    await settle(3);
    await tester.tap(find.text('Building B1'));
    await settle();
    await tester.tap(find.text('1ST FLOOR'));
    await settle(15);
    expect(find.text('No rooms selected'), findsOneWidget);
    expect(find.text('SITE'), findsOneWidget, reason: 'top bar names the site, building and floor');
    expect(find.text('FLOOR'), findsOneWidget);

    // Select every room of type OFFICE, set Walls = 4, apply.
    await tester.tap(find.text('Select all of Room Type'));
    await settle(4);
    await tester.tap(find.text('OFFICE (3)'));
    await settle(6);
    expect(find.text('3 rooms selected'), findsOneWidget);
    expect(find.text('Not rated'), findsWidgets);

    // "Walls" appears as a color-by chip and as the item row; the row comes last.
    final walls = find.ancestor(of: find.text('Walls').last, matching: find.byType(Column)).first;
    await tester.tap(find.descendant(of: walls, matching: find.text('Good')));
    await tester.pump();
    expect(find.textContaining('Will set Good on 3 rooms'), findsOneWidget);
    await tester.tap(find.textContaining('Apply 1 change to 3 rooms'));
    await settle(10);
    final obs = await tester.runAsync(() => db.select(db.observations).get());
    expect(obs, hasLength(3));
    expect(obs!.every((o) => o.rating == 4 && o.itemKey == 'arch.walls'), isTrue);
    expect(find.text('Undo'), findsOneWidget);

    // A bulk note goes into each room's log; with no account name it asks once.
    final noteField = find.byWidgetPredicate((w) => w is CupertinoTextField && w.placeholder == 'Saved with your name and time; earlier notes stay');
    await tester.dragUntilVisible(noteField, find.byType(ListView).last, const Offset(0, -200));
    await tester.pump();
    await tester.enterText(noteField, 'Ceiling stained');
    await tester.pump();
    await tester.tap(find.textContaining('Apply 1 change to 3 rooms'));
    await settle(4);
    expect(find.text('Your name'), findsOneWidget);
    await tester.enterText(find.byWidgetPredicate((w) => w is CupertinoTextField && w.placeholder == 'First and last name'), 'Harvey U');
    await tester.tap(find.text('Save'));
    await settle(8);
    final notes = await tester.runAsync(() => db.select(db.notes).get());
    expect(notes, hasLength(3));
    expect(notes!.every((n) => n.body == 'Ceiling stained' && n.authorName == 'Harvey U' && n.itemKey == null), isTrue);
    tester.state<ScrollableState>(find.descendant(of: find.byType(ListView).last, matching: find.byType(Scrollable)).first).position.jumpTo(0);
    await settle(2);

    // Color the plan by one condition, then back to the weighted overall.
    expect(find.text('Color: Architectural, weighted overall'), findsOneWidget);
    await tester.tap(find.text('Color plan by this').first);
    await tester.pump();
    expect(find.text('Color: Walls only'), findsOneWidget);
    await tester.tap(find.text('Overall (weighted)'));
    await tester.pump();
    expect(find.text('Color: Architectural, weighted overall'), findsOneWidget);

    // The selection method is remembered for this user on this device.
    await tester.tap(find.text('Lasso'));
    await settle(2);
    expect(await tester.runAsync(() => db.getValue('ui.selectMode.u1')), 'lasso');

    await tester.pumpWidget(const SizedBox());
    await settle(2);
    await tester.runAsync(() => db.close());
  }, timeout: const Timeout(Duration(minutes: 2)));
}
