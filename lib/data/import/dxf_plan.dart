// Converts a Revit sheet exported as DXF into a floor plan (fsplan/1), on the
// device, so admins can pick the .dxf file directly. Same rules as
// tools/dxf_to_plan.py: linework is grouped by layer into wall/door/glaz/
// stair/fixt/detl; rooms are placed at their room tags (text on layer
// A-AREA-IDEN matching a Starfish Room Number) and have no outline until the
// IFC export is available. Pure Dart, so it can run in a background isolate.
import 'dart:convert';
import 'dart:math' as math;

/// A room already imported from Starfish, for matching room tags.
typedef DxfRoomRef = ({int sourceRoomId, String number, String name, String floorId});

class DxfPlanResult {
  DxfPlanResult({required this.json, required this.floorIds, required this.placed, required this.unplaced, required this.tagsFound});
  /// fsplan/1 JSON, or null when no room tag matched.
  final String? json;
  /// Floors the sheet covers (e.g. the 1st floor of each pavilion).
  final List<String> floorIds;
  final int placed;
  final List<DxfRoomRef> unplaced;
  final int tagsFound;
}

String? _category(String layer) {
  final l = layer.toUpperCase();
  if (l.contains('AREA-IDEN')) return null;
  if (l.endsWith('-WALL') || l.contains('COLS')) return 'wall';
  if (l.contains('DOOR')) return 'door';
  if (l.contains('GLAZ')) return 'glaz';
  if (l.contains('STRS')) return 'stair';
  if (l.contains('SANR') || l.contains('CASE')) return 'fixt';
  if (l.contains('PATT') || l.contains('ANNO')) return null;
  return 'detl';
}

class _Ent {
  _Ent(this.type);
  final String type;
  final codes = <int>[];
  final values = <String>[];
  List<_Ent>? vertices; // POLYLINE
  String get layer => str(8) ?? '0';
  String? str(int code) {
    final i = codes.indexOf(code);
    return i < 0 ? null : values[i];
  }

  double num(int code, [double d = 0]) => double.tryParse(str(code)?.trim() ?? '') ?? d;
  int integer(int code, [int d = 0]) => int.tryParse(str(code)?.trim() ?? '') ?? d;
}

class _Block {
  _Block(this.baseX, this.baseY);
  final double baseX, baseY;
  final entities = <_Ent>[];
}

typedef _Pt = (double, double);
typedef _Xf = _Pt Function(_Pt);

/// Parses an ASCII DXF and builds the plan. [rooms] are the Starfish rooms
/// in the app; the floor with the most matching tags is chosen.
DxfPlanResult convertDxfToPlan(String dxf, List<DxfRoomRef> rooms) {
  final lines = const LineSplitter().convert(dxf);
  final entities = <_Ent>[];
  final blocks = <String, _Block>{};
  String? section;
  _Block? block;
  _Ent? cur;
  _Ent? poly; // open POLYLINE collecting VERTEX entities
  void finish() {
    final e = cur;
    cur = null;
    if (e == null) return;
    switch (e.type) {
      case 'SECTION' || 'ENDSEC' || 'EOF' || 'ENDBLK':
        return;
      case 'BLOCK':
        final b = _Block(e.num(10), e.num(20));
        blocks[e.str(2) ?? ''] = b;
        block = b;
        return;
      case 'VERTEX':
        poly?.vertices!.add(e);
        return;
      case 'SEQEND':
        poly = null;
        return;
    }
    if (e.type == 'POLYLINE') {
      e.vertices = [];
      poly = e;
    }
    if (section == 'ENTITIES') {
      entities.add(e);
    } else if (section == 'BLOCKS') {
      block?.entities.add(e);
    }
  }

  for (var i = 0; i + 1 < lines.length; i += 2) {
    final code = int.tryParse(lines[i].trim());
    if (code == null) continue;
    final value = lines[i + 1];
    if (code == 0) {
      // A SECTION's name arrives as its first group 2, so read it on the next 0.
      if (cur?.type == 'SECTION') section = cur!.str(2)?.trim();
      finish();
      final t = value.trim();
      if (t == 'ENDSEC') section = null;
      if (t == 'ENDBLK') block = null;
      cur = _Ent(t);
    } else {
      cur?.codes.add(code);
      cur?.values.add(value.trimRight());
    }
  }
  finish();

  // ---- linework ----
  final segs = <String, List<List<_Pt>>>{};
  void add(String c, List<_Pt> pts) {
    if (pts.length >= 2) (segs[c] ??= []).add(pts);
  }

  _Pt id(_Pt p) => p;
  void emit(_Ent e, String c, _Xf xfIn, int depth) {
    // LINE, ELLIPSE and SPLINE are in world coordinates; the rest are in the
    // entity's own coordinate system, which Revit mirrors with extrusion (0,0,-1).
    final xf = (e.type == 'LINE' || e.type == 'ELLIPSE' || e.type == 'SPLINE') ? xfIn : _ocs(e, xfIn);
    switch (e.type) {
      case 'LINE':
        add(c, [xf((e.num(10), e.num(20))), xf((e.num(11), e.num(21)))]);
      case 'LWPOLYLINE':
        final pts = <_Pt>[];
        double? x;
        for (var k = 0; k < e.codes.length; k++) {
          if (e.codes[k] == 10) x = double.tryParse(e.values[k].trim());
          if (e.codes[k] == 20 && x != null) {
            pts.add(xf((x, double.tryParse(e.values[k].trim()) ?? 0)));
            x = null;
          }
        }
        if (e.integer(70) & 1 == 1 && pts.isNotEmpty) pts.add(pts.first);
        add(c, pts);
      case 'POLYLINE':
        final pts = [for (final v in e.vertices ?? const <_Ent>[]) xf((v.num(10), v.num(20)))];
        if (e.integer(70) & 1 == 1 && pts.isNotEmpty) pts.add(pts.first);
        if (pts.length < 5000) add(c, pts);
      case 'ARC' || 'CIRCLE':
        final cx = e.num(10), cy = e.num(20), r = e.num(40);
        final a0 = e.type == 'ARC' ? e.num(50) * math.pi / 180 : 0.0;
        var a1 = e.type == 'ARC' ? e.num(51) * math.pi / 180 : 2 * math.pi;
        while (a1 <= a0) {
          a1 += 2 * math.pi;
        }
        final n = math.max(2, math.min(48, ((a1 - a0) / (7.5 * math.pi / 180)).floor() + 1));
        add(c, [for (var k = 0; k <= n; k++) xf((cx + r * math.cos(a0 + (a1 - a0) * k / n), cy + r * math.sin(a0 + (a1 - a0) * k / n)))]);
      case 'ELLIPSE':
        final cx = e.num(10), cy = e.num(20), mx = e.num(11), my = e.num(21), ratio = e.num(40, 1);
        final t0 = e.num(41), t1 = e.num(42, 2 * math.pi);
        final span = t1 > t0 ? t1 - t0 : t1 - t0 + 2 * math.pi;
        const n = 32;
        add(c, [
          for (var k = 0; k <= n; k++)
            () {
              final t = t0 + span * k / n;
              // Minor axis = major rotated 90 degrees, scaled by ratio.
              return xf((cx + mx * math.cos(t) - my * ratio * math.sin(t), cy + my * math.cos(t) + mx * ratio * math.sin(t)));
            }()
        ]);
      case 'SPLINE':
        // Control/fit points as a polyline: close enough for background linework.
        final pts = <_Pt>[];
        double? x;
        final useFit = e.codes.contains(11);
        for (var k = 0; k < e.codes.length; k++) {
          final cx = useFit ? 11 : 10, cy = useFit ? 21 : 20;
          if (e.codes[k] == cx) x = double.tryParse(e.values[k].trim());
          if (e.codes[k] == cy && x != null) {
            pts.add(xf((x, double.tryParse(e.values[k].trim()) ?? 0)));
            x = null;
          }
        }
        if (pts.length < 5000) add(c, pts);
      case 'INSERT':
        if (depth >= 2) return;
        final b = blocks[e.str(2) ?? ''];
        if (b == null) return;
        final ix = e.num(10), iy = e.num(20), sx = e.num(41, 1), sy = e.num(42, 1);
        final rot = e.num(50) * math.pi / 180, cs = math.cos(rot), sn = math.sin(rot);
        _Pt child(_Pt p) {
          final x = (p.$1 - b.baseX) * sx, y = (p.$2 - b.baseY) * sy;
          return xf((ix + x * cs - y * sn, iy + x * sn + y * cs));
        }
        for (final e2 in b.entities) {
          final c2 = e2.layer != '0' ? _category(e2.layer) : null;
          emit(e2, c2 ?? c, child, depth + 1);
        }
    }
  }

  for (final e in entities) {
    final c = _category(e.layer);
    if (c != null) emit(e, c, id, 0);
  }

  // ---- room tags ----
  final tags = <({String text, double x, double y, double h})>[];
  for (final e in entities) {
    if (e.layer != 'A-AREA-IDEN' || (e.type != 'TEXT' && e.type != 'MTEXT')) continue;
    final raw = e.type == 'TEXT'
        ? (e.str(1) ?? '')
        : [for (var k = 0; k < e.codes.length; k++) if (e.codes[k] == 3 || e.codes[k] == 1) e.values[k]].join();
    final text = e.type == 'TEXT' ? raw.trim() : _plainMText(raw);
    final mirrored = e.type == 'TEXT' && e.num(230, 1) < 0;
    tags.add((text: text, x: mirrored ? -e.num(10) : e.num(10), y: e.num(20), h: e.type == 'TEXT' ? e.num(40, 7.5) : 7.5));
  }

  // Which floors does this sheet show? One sheet often covers the same level
  // of several buildings (Starfish keeps a floor per building), so take every
  // floor with a good share of its rooms tagged, plus the best match.
  final byFloor = <String, Map<String, List<DxfRoomRef>>>{};
  for (final r in rooms) {
    ((byFloor[r.floorId] ??= {})[r.number.trim()] ??= []).add(r);
  }
  final tagTexts = {for (final t in tags) t.text};
  final score = <String, (int, int)>{};
  for (final f in byFloor.entries) {
    final total = f.value.values.fold<int>(0, (a, l) => a + l.length);
    final hits = f.value.entries.where((e) => tagTexts.contains(e.key)).fold<int>(0, (a, e) => a + e.value.length);
    if (hits > 0) score[f.key] = (hits, total);
  }
  if (score.isEmpty || segs.isEmpty) {
    return DxfPlanResult(json: null, floorIds: const [], placed: 0, unplaced: const [], tagsFound: tags.length);
  }
  final bestFloor = score.entries.reduce((a, b) => a.value.$1 >= b.value.$1 ? a : b).key;
  final floorIds = [
    for (final e in score.entries)
      if (e.key == bestFloor || (e.value.$1 >= 3 && e.value.$1 >= e.value.$2 * 0.25)) e.key
  ];

  // ---- normalise to plan units (y down, origin top-left) ----
  var x0 = double.infinity, x1 = -double.infinity, y0 = double.infinity, y1 = -double.infinity;
  for (final ss in segs.values) {
    for (final s in ss) {
      for (final p in s) {
        x0 = math.min(x0, p.$1);
        x1 = math.max(x1, p.$1);
        y0 = math.min(y0, p.$2);
        y1 = math.max(y1, p.$2);
      }
    }
  }
  (int, int) P(double x, double y) => ((x - x0).round(), (y1 - y).round());

  final layers = <String, String>{};
  for (final MapEntry(key: c, value: ss) in segs.entries) {
    final sb = StringBuffer();
    final seen = <String>{};
    for (final s in ss) {
      final q = [for (final p in s) P(p.$1, p.$2)];
      final key = q.map((p) => '${p.$1} ${p.$2}').join(' ');
      if (!seen.add(key)) continue;
      sb
        ..write('M${q.first.$1} ${q.first.$2}L')
        ..write(q.skip(1).map((p) => '${p.$1} ${p.$2}').join(' '));
    }
    layers[c] = sb.toString();
  }

  final floorRooms = <String, List<DxfRoomRef>>{};
  for (final f in floorIds) {
    for (final e in byFloor[f]!.entries) {
      (floorRooms[e.key] ??= []).addAll(e.value);
    }
  }
  final used = <int>{};
  final placedRooms = <Map<String, Object?>>[];
  for (final t in tags) {
    final cand = floorRooms[t.text]?.where((r) => !used.contains(r.sourceRoomId)).toList();
    if (cand == null || cand.isEmpty) continue;
    final r = cand.first;
    used.add(r.sourceRoomId);
    final (px, py) = P(t.x + t.text.length * t.h * 0.33, t.y + t.h * 0.5);
    placedRooms.add({'sourceRoomId': r.sourceRoomId, 'number': r.number, 'anchor': [px, py], 'outline': null});
  }
  final unplaced = [for (final list in floorRooms.values) ...list.where((r) => !used.contains(r.sourceRoomId))];
  final json = jsonEncode({
    'format': 'fsplan/1', 'source': 'dxf-tags', 'units': 'drawing',
    'width': ((x1 - x0) * 10).round() / 10, 'height': ((y1 - y0) * 10).round() / 10,
    'layers': layers, 'rooms': placedRooms,
    'unplaced': [for (final r in unplaced) {'sourceRoomId': r.sourceRoomId, 'number': r.number, 'name': r.name}],
  });
  return DxfPlanResult(json: json, floorIds: floorIds, placed: placedRooms.length, unplaced: unplaced, tagsFound: tags.length);
}

/// Maps a point from the entity's coordinate system to world coordinates.
/// Only the 2D case Revit uses is handled: extrusion (0,0,-1) mirrors X.
_Xf _ocs(_Ent e, _Xf xf) => e.num(230, 1) < 0 ? (p) => xf((-p.$1, p.$2)) : xf;

/// MTEXT without formatting codes: \P breaks, {\fArial|b0;...}, \A1; and the like.
String _plainMText(String s) => s
    .replaceAll(RegExp(r'\\[Pp]'), ' ')
    .replaceAll(RegExp(r'\\[A-Za-z][^;\\{}]*;'), '')
    .replaceAll(RegExp(r'[{}]'), '')
    .replaceAll(r'\~', ' ')
    .trim();
