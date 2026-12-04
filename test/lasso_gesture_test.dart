import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:field_survey/features/floor_plan/floor_plan_view.dart';
import 'package:field_survey/features/floor_plan/plan_model.dart';
import 'package:field_survey/features/floor_plan/plan_selection.dart';
import 'package:flutter_test/flutter_test.dart';

/// Lasso mode: one finger draws, a pinch zooms and never starts a lasso.
void main() {
  final plan = FloorPlanData.fromJson({
    'format': 'fsplan/1', 'source': 'dxf-tags', 'width': 800, 'height': 600,
    'layers': {'wall': 'M0 0L800 0 800 600 0 600 0 0'},
    'rooms': [
      {'sourceRoomId': 1, 'number': '101', 'anchor': [200, 200], 'outline': null},
    ],
  });

  Future<(List<List<Offset>>, GlobalKey<FloorPlanViewState>)> pump(WidgetTester t) async {
    t.view.physicalSize = const Size(800, 600);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    final lassos = <List<Offset>>[];
    final key = GlobalKey<FloorPlanViewState>();
    await t.pumpWidget(CupertinoApp(
      home: FloorPlanView(
        key: key, plan: plan, activeRoomIds: const {1}, status: (_) => null, selected: const {}, mode: SelectMode.lasso,
        onTapRoom: (_) {}, onLasso: lassos.add,
      ),
    ));
    await t.pump();
    return (lassos, key);
  }

  testWidgets('one finger drag draws a lasso', (t) async {
    final (lassos, _) = await pump(t);
    final g = await t.startGesture(const Offset(100, 100));
    await t.pump(const Duration(milliseconds: 150));
    for (final p in const [Offset(300, 100), Offset(300, 300), Offset(100, 300)]) {
      await g.moveTo(p, timeStamp: const Duration(milliseconds: 300));
      await t.pump(const Duration(milliseconds: 20));
    }
    await g.up();
    await t.pump();
    expect(lassos, hasLength(1));
  });

  testWidgets('pinch zooms and does not start a lasso', (t) async {
    final (lassos, key) = await pump(t);
    final before = key.currentState!.scaleForTest;
    final a = await t.startGesture(const Offset(300, 300), pointer: 1);
    await a.moveBy(const Offset(-4, 0)); // first finger wobbles before the second lands
    final b = await t.startGesture(const Offset(500, 300), pointer: 2);
    await t.pump();
    for (var i = 0; i < 10; i++) {
      await a.moveBy(const Offset(-15, 0));
      await b.moveBy(const Offset(15, 0));
      await t.pump(const Duration(milliseconds: 16));
    }
    await a.up();
    await b.up();
    await t.pumpAndSettle();
    expect(lassos, isEmpty);
    expect(key.currentState!.scaleForTest, greaterThan(before));
  });

  testWidgets('a lasso can start outside the drawing', (t) async {
    final (lassos, key) = await pump(t);
    key.currentState!.zoomBy(0.2); // zoom far out: the drawing is a small patch mid-screen
    await t.pump();
    final g = await t.startGesture(const Offset(5, 5)); // empty background, outside the plan
    await t.pump(const Duration(milliseconds: 150));
    for (final p in const [Offset(795, 5), Offset(795, 595), Offset(5, 595), Offset(5, 10)]) {
      await g.moveTo(p, timeStamp: const Duration(milliseconds: 400));
      await t.pump(const Duration(milliseconds: 20));
    }
    await g.up();
    await t.pump();
    expect(lassos, hasLength(1));
    final first = lassos.single.first;
    expect(first.dx < 0 || first.dy < 0, isTrue, reason: 'the lasso began off the drawing, in plan coordinates');
  });
}
