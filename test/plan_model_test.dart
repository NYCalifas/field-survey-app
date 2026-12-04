import 'dart:ui';

import 'package:field_survey/features/floor_plan/plan_model.dart';
import 'package:field_survey/features/floor_plan/plan_selection.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final plan = FloorPlanData.fromJson({
    'format': 'fsplan/1',
    'source': 'dxf-tags',
    'width': 1000,
    'height': 500,
    'layers': {'wall': 'M0 0L100 0 100 100M200 200L300 300'},
    'rooms': [
      {'sourceRoomId': 1, 'number': '101', 'anchor': [50, 50], 'outline': null},
      {'sourceRoomId': 2, 'number': '102', 'anchor': [400, 50], 'outline': null},
      // IFC-style room with an outline: hit anywhere inside the polygon.
      {'sourceRoomId': 3, 'number': '103', 'anchor': [700, 100], 'outline': [[600, 0], [800, 0], [800, 200], [600, 200]]},
    ],
  });

  test('parses layers and rooms', () {
    expect(plan.rooms, hasLength(3));
    expect(plan.layers['wall']!.getBounds(), const Rect.fromLTRB(0, 0, 300, 300));
  });

  test('tag rooms hit near the anchor; outline rooms hit inside the polygon', () {
    expect(hitRoom(plan, const Offset(55, 52), 10)?.sourceRoomId, 1);
    expect(hitRoom(plan, const Offset(80, 80), 10), isNull);
    expect(hitRoom(plan, const Offset(790, 190), 10)?.sourceRoomId, 3);
  });

  test('lasso adds rooms whose center is inside', () {
    final sel = PlanSelection();
    final n = sel.addLasso(const [Offset(0, 0), Offset(500, 0), Offset(500, 100), Offset(0, 100)], plan.rooms);
    expect(n, 2);
    expect(sel.ids, {1, 2});
    sel.toggle(1);
    expect(sel.ids, {2});
  });
}
