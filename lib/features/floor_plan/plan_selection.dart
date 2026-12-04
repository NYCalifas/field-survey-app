import 'dart:ui';

import 'plan_model.dart';

enum SelectMode { tap, lasso }

/// Selection logic shared by touch, mouse and keyboard.
/// Tap toggles a room; Shift/Ctrl/Cmd-click also toggles (Windows habit);
/// lasso adds every room whose center is inside the drawn polygon.
class PlanSelection {
  final Set<int> ids = {};

  void toggle(int id) => ids.contains(id) ? ids.remove(id) : ids.add(id);

  int addLasso(List<Offset> lasso, Iterable<PlanRoom> rooms) {
    if (lasso.length < 3) return 0;
    var n = 0;
    for (final r in rooms) {
      if (pointInPolygon(r.center, lasso) && ids.add(r.sourceRoomId)) n++;
    }
    return n;
  }

  void selectAll(Iterable<int> roomIds) => ids.addAll(roomIds);
  void clear() => ids.clear();
}

/// Finds the room under a point. Outlines win over tag markers; among tags,
/// the nearest anchor within [tagRadius] wins.
PlanRoom? hitRoom(FloorPlanData plan, Offset p, double tagRadius) {
  for (final r in plan.rooms) {
    if (r.hasOutline && r.hit(p, tagRadius)) return r;
  }
  PlanRoom? best;
  var bestD = double.infinity;
  for (final r in plan.rooms) {
    if (r.hasOutline) continue;
    final d = (r.anchor - p).distance;
    if (d <= tagRadius && d < bestD) {
      best = r;
      bestD = d;
    }
  }
  return best;
}
