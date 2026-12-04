import 'package:field_survey/data/import/dxf_plan.dart';
import 'package:field_survey/features/floor_plan/plan_model.dart';
import 'package:flutter_test/flutter_test.dart';

/// Builds a small ASCII DXF from (code, value) pairs.
String dxf(List<(int, Object)> pairs) => '${pairs.map((p) => '  ${p.$1}\n${p.$2}').join('\n')}\n';

void main() {
  final sheet = dxf([
    (0, 'SECTION'), (2, 'BLOCKS'),
    (0, 'BLOCK'), (8, '0'), (2, 'DoorBlk'), (10, 0), (20, 0),
    (0, 'LINE'), (8, '0'), (10, 0), (20, 0), (11, 10), (21, 0),
    (0, 'ENDBLK'),
    (0, 'ENDSEC'),
    (0, 'SECTION'), (2, 'ENTITIES'),
    (0, 'LWPOLYLINE'), (8, 'A-WALL'), (90, 4), (70, 1), (10, 0), (20, 0), (10, 1000), (20, 0), (10, 1000), (20, 500), (10, 0), (20, 500),
    // Same door twice: once normal, once mirrored (extrusion 0,0,-1), as Revit exports it.
    (0, 'INSERT'), (8, 'A-DOOR'), (2, 'DoorBlk'), (10, 100), (20, 100),
    (0, 'INSERT'), (8, 'A-DOOR'), (2, 'DoorBlk'), (10, -300), (20, 100), (210, 0), (220, 0), (230, -1),
    (0, 'ARC'), (8, 'A-DOOR'), (10, 500), (20, 250), (40, 20), (50, 0), (51, 90),
    (0, 'TEXT'), (8, 'A-AREA-IDEN'), (10, 200), (20, 300), (40, 8), (1, '101'),
    (0, 'TEXT'), (8, 'A-AREA-IDEN'), (10, 700), (20, 300), (40, 8), (1, '102'),
    (0, 'TEXT'), (8, 'A-AREA-IDEN'), (10, 700), (20, 100), (40, 8), (1, 'ZZZ'),
    (0, 'ENDSEC'),
    (0, 'EOF'),
  ]);

  test('DXF sheet becomes a plan: linework by layer, rooms at their tags on the best floor', () {
    final rooms = [
      (sourceRoomId: 1, number: '101', name: 'Office', floorId: 'f1'),
      (sourceRoomId: 2, number: '102', name: 'Office', floorId: 'f1'),
      (sourceRoomId: 3, number: '103', name: 'Storage', floorId: 'f1'),
      (sourceRoomId: 9, number: '101', name: 'Other floor', floorId: 'f2'),
    ];
    final res = convertDxfToPlan(sheet, rooms);
    expect(res.floorIds, ['f1'], reason: 'one stray match on f2 is not enough to include it');
    expect(res.placed, 2);
    expect(res.unplaced.map((r) => r.number), ['103']);
    expect(res.tagsFound, 3);

    final plan = FloorPlanData.decode(res.json!);
    expect(plan.layers.keys, containsAll(['wall', 'door']));
    expect(plan.size.width, 1000, reason: 'the mirrored door lands at x 290..300, inside the walls');
    expect(plan.size.height, 500);
    final r101 = plan.rooms.firstWhere((r) => r.number == '101');
    expect(r101.anchor.dy, 500 - 304, reason: 'y is flipped so the plan reads top-down');
  });

  test('a sheet covering two buildings attaches to both floors', () {
    final two = dxf([
      (0, 'SECTION'), (2, 'ENTITIES'),
      (0, 'LINE'), (8, 'A-WALL'), (10, 0), (20, 0), (11, 1000), (21, 500),
      for (final (i, n) in ['N-1', 'N-2', 'N-3', 'S-1', 'S-2', 'S-3'].indexed) ...[
        (0, 'TEXT'), (8, 'A-AREA-IDEN'), (10, 100 + i * 100), (20, 200), (40, 8), (1, n),
      ],
      (0, 'ENDSEC'), (0, 'EOF'),
    ]);
    final res = convertDxfToPlan(two, [
      for (final (i, n) in ['N-1', 'N-2', 'N-3'].indexed) (sourceRoomId: 10 + i, number: n, name: '', floorId: 'north-1'),
      for (final (i, n) in ['S-1', 'S-2', 'S-3', 'S-4'].indexed) (sourceRoomId: 20 + i, number: n, name: '', floorId: 'south-1'),
    ]);
    expect(res.floorIds.toSet(), {'north-1', 'south-1'});
    expect(res.placed, 6);
    expect(res.unplaced.map((r) => r.number), ['S-4']);
  });

  test('no matching tags gives no plan', () {
    final res = convertDxfToPlan(sheet, [(sourceRoomId: 5, number: '999', name: '', floorId: 'f1')]);
    expect(res.json, isNull);
    expect(res.tagsFound, 3);
  });
}
