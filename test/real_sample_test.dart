// Optional: runs the real Starfish export through the reader and importer.
// Set STARFISH_SAMPLE=/path/to/export.xlsx; skipped otherwise. Sample files
// stay out of the repository.
import 'dart:io';

import 'package:drift/native.dart';
import 'package:field_survey/data/db.dart';
import 'package:field_survey/data/import/starfish_import.dart';
import 'package:field_survey/data/import/xlsx_reader.dart';
import 'package:field_survey/domain/session.dart';
import 'package:field_survey/features/floor_plan/plan_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final path = Platform.environment['STARFISH_SAMPLE'];
  test('real Starfish export imports cleanly', () async {
    final db = AppDatabase(NativeDatabase.memory());
    final rows = readXlsxRows(File(path!).readAsBytesSync());
    final imp = StarfishImporter(db, const AppSession(orgId: ynhhOrgId, userId: 'u', deviceId: 'd', role: Role.admin));
    final p = await imp.preview(rows);
    // ignore: avoid_print
    print('rows ${p.totalRows} added ${p.roomsAdded.length} rejected ${p.rejected.length} buildings ${p.buildings.length} floors ${p.floors.length} units ${p.units.length} noUnit ${p.roomsWithoutUnit}');
    expect(p.missingColumns, isEmpty);
    await imp.commit(p, fileName: 'sample.xlsx');
    await db.close();
  }, skip: path == null ? 'STARFISH_SAMPLE not set' : false);

  final planPath = Platform.environment['FLOORPLAN_SAMPLE'];
  test('real floor plan file parses', () {
    final sw = Stopwatch()..start();
    final plan = FloorPlanData.decode(File(planPath!).readAsStringSync());
    // ignore: avoid_print
    print('plan rooms ${plan.rooms.length} layers ${plan.layers.keys} parsed in ${sw.elapsedMilliseconds} ms');
    expect(plan.rooms, isNotEmpty);
  }, skip: planPath == null ? 'FLOORPLAN_SAMPLE not set' : false);
}
