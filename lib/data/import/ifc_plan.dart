// Converts a Revit IFC export (IFC2X3 or IFC4, STEP text) into floor plans
// (fsplan/1), one per building storey that has matching Starfish rooms.
//
// Rooms are IfcSpace footprints (true outlines, so the whole room is a tap
// target and can be filled with its condition color). Each space links to its
// Starfish room by the Revit parameter `sfs_room_id` when exported, else by
// room number (IfcSpace.Name). Walls and columns become the background.
// Pure Dart, so it can run in a background isolate.
import 'dart:convert';
import 'dart:math' as math;

import 'dxf_plan.dart' show DxfRoomRef;

/// One floor plan made from one IFC storey.
class IfcStoreyPlan {
  IfcStoreyPlan({required this.storey, required this.json, required this.floorIds, required this.placed, required this.unplaced});
  final String storey;
  final String json;
  final List<String> floorIds;
  final int placed;
  final List<DxfRoomRef> unplaced;
}

class IfcPlanResult {
  IfcPlanResult({required this.plans, required this.spacesFound, required this.spacesMatched, required this.byId});
  final List<IfcStoreyPlan> plans;
  final int spacesFound;
  final int spacesMatched;
  /// True when rooms were linked by `sfs_room_id` rather than room number.
  final bool byId;
}

/// Entity types the converter needs; everything else is skipped while reading.
const _keep = {
  'IFCSPACE', 'IFCBUILDINGSTOREY', 'IFCRELAGGREGATES', 'IFCRELCONTAINEDINSPATIALSTRUCTURE', 'IFCLOCALPLACEMENT',
  'IFCAXIS2PLACEMENT3D', 'IFCAXIS2PLACEMENT2D', 'IFCCARTESIANPOINT', 'IFCDIRECTION', 'IFCPRODUCTDEFINITIONSHAPE',
  'IFCSHAPEREPRESENTATION', 'IFCEXTRUDEDAREASOLID', 'IFCARBITRARYCLOSEDPROFILEDEF', 'IFCARBITRARYPROFILEDEFWITHVOIDS',
  'IFCRECTANGLEPROFILEDEF', 'IFCPOLYLINE', 'IFCCOMPOSITECURVE', 'IFCCOMPOSITECURVESEGMENT', 'IFCTRIMMEDCURVE', 'IFCCIRCLE',
  'IFCLINE', 'IFCVECTOR', 'IFCBOOLEANRESULT', 'IFCBOOLEANCLIPPINGRESULT', 'IFCFACETEDBREP', 'IFCCLOSEDSHELL', 'IFCFACE',
  'IFCFACEOUTERBOUND', 'IFCFACEBOUND', 'IFCPOLYLOOP', 'IFCWALL', 'IFCWALLSTANDARDCASE', 'IFCCOLUMN', 'IFCSIUNIT',
  'IFCCONVERSIONBASEDUNIT', 'IFCMEASUREWITHUNIT', 'IFCUNITASSIGNMENT', 'IFCPROPERTYSET', 'IFCPROPERTYSINGLEVALUE',
  'IFCRELDEFINESBYPROPERTIES',
};

typedef _Pt = (double, double);

/// 2D affine transform (plan view): x' = a*x + c*y + e, y' = b*x + d*y + f.
class _M {
  const _M(this.a, this.b, this.c, this.d, this.e, this.f);
  static const id = _M(1, 0, 0, 1, 0, 0);
  final double a, b, c, d, e, f;
  _Pt ap(_Pt p) => (a * p.$1 + c * p.$2 + e, b * p.$1 + d * p.$2 + f);
  _M times(_M o) => _M(a * o.a + c * o.b, b * o.a + d * o.b, a * o.c + c * o.d, b * o.c + d * o.d, a * o.e + c * o.f + e, b * o.e + d * o.f + f);
}

class _Ifc {
  final ent = <int, (String, List<Object?>)>{};
  double angleToRad = math.pi / 180;
  double lengthToM = 1;

  void read(String text) {
    var i = 0;
    final n = text.length;
    final dataAt = text.indexOf('DATA;');
    if (dataAt >= 0) i = dataAt + 5;
    while (i < n) {
      final h = text.indexOf('#', i);
      if (h < 0) break;
      final eq = text.indexOf('=', h);
      if (eq < 0) break;
      final id = int.tryParse(text.substring(h + 1, eq).trim());
      final open = text.indexOf('(', eq);
      if (id == null || open < 0) {
        i = h + 1;
        continue;
      }
      final type = text.substring(eq + 1, open).trim();
      final end = _statementEnd(text, open);
      if (_keep.contains(type)) {
        final (args, _) = _parseList(text, open);
        ent[id] = (type, args);
      }
      i = end + 1;
    }
    for (final e in ent.values) {
      if (e.$1 == 'IFCCONVERSIONBASEDUNIT') {
        final kind = e.$2[1], mw = ent[_ref(e.$2[3])];
        final v = mw == null ? null : _num(mw.$2[0]);
        if (v == null) continue;
        if (kind == '.LENGTHUNIT.') lengthToM = v;
        if (kind == '.PLANEANGLEUNIT.') angleToRad = v;
      }
      if (e.$1 == 'IFCSIUNIT' && e.$2[1] == '.LENGTHUNIT.') {
        const pre = {'.MILLI.': 1e-3, '.CENTI.': 1e-2, '.DECI.': 0.1, '.KILO.': 1e3};
        lengthToM = pre[e.$2[2]] ?? 1;
      }
      if (e.$1 == 'IFCSIUNIT' && e.$2[1] == '.PLANEANGLEUNIT.') angleToRad = 1;
    }
    // A conversion unit (feet, degrees) wins over the SI base it refers to.
    for (final e in ent.values) {
      if (e.$1 != 'IFCCONVERSIONBASEDUNIT') continue;
      final mw = ent[_ref(e.$2[3])];
      final v = mw == null ? null : _num(mw.$2[0]);
      if (v == null) continue;
      if (e.$2[1] == '.LENGTHUNIT.') lengthToM = v;
      if (e.$2[1] == '.PLANEANGLEUNIT.') angleToRad = v;
    }
  }

  /// Index of the ';' ending the statement whose argument list opens at [open].
  static int _statementEnd(String s, int open) {
    var i = open, depth = 0;
    while (i < s.length) {
      final c = s.codeUnitAt(i);
      if (c == 0x27) {
        i++;
        while (i < s.length) {
          if (s.codeUnitAt(i) == 0x27) {
            if (i + 1 < s.length && s.codeUnitAt(i + 1) == 0x27) {
              i += 2;
              continue;
            }
            break;
          }
          i++;
        }
      } else if (c == 0x28) {
        depth++;
      } else if (c == 0x29) {
        depth--;
      } else if (c == 0x3B && depth == 0) {
        return i;
      }
      i++;
    }
    return s.length;
  }

  /// Parses "( ... )" at [i]; values: String ('text' or .ENUM.), int ref (#n
  /// stored as _Ref), double, List, (TYPE, value) for typed values, null for $/*.
  static (List<Object?>, int) _parseList(String s, int i) {
    final out = <Object?>[];
    i++; // (
    while (i < s.length) {
      final c = s[i];
      if (c == ')') return (out, i + 1);
      if (c == ',' || c == ' ' || c == '\r' || c == '\n' || c == '\t') {
        i++;
        continue;
      }
      if (c == '(') {
        final (l, j) = _parseList(s, i);
        out.add(l);
        i = j;
      } else if (c == "'") {
        final sb = StringBuffer();
        i++;
        while (i < s.length) {
          if (s[i] == "'") {
            if (i + 1 < s.length && s[i + 1] == "'") {
              sb.write("'");
              i += 2;
              continue;
            }
            break;
          }
          sb.write(s[i]);
          i++;
        }
        out.add(_Str(_decode(sb.toString())));
        i++;
      } else if (c == '#') {
        var j = i + 1;
        while (j < s.length && _isDigit(s.codeUnitAt(j))) {
          j++;
        }
        out.add(_Ref(int.parse(s.substring(i + 1, j))));
        i = j;
      } else if (c == r'$' || c == '*') {
        out.add(null);
        i++;
      } else if (c == '.') {
        final j = s.indexOf('.', i + 1);
        out.add(s.substring(i, j + 1));
        i = j + 1;
      } else if (_isAlpha(s.codeUnitAt(i))) {
        var j = i;
        while (j < s.length && s[j] != '(') {
          j++;
        }
        final type = s.substring(i, j).trim();
        final (l, k) = _parseList(s, j);
        out.add((type, l.isEmpty ? null : l.first));
        i = k;
      } else {
        var j = i;
        while (j < s.length && !',)'.contains(s[j])) {
          j++;
        }
        out.add(double.tryParse(s.substring(i, j).trim()));
        i = j;
      }
    }
    return (out, i);
  }

  static bool _isDigit(int c) => c >= 48 && c <= 57;
  static bool _isAlpha(int c) => (c >= 65 && c <= 90) || (c >= 97 && c <= 122);

  /// STEP string escapes: \X2\00E9\X0\ (UTF-16 hex) and \X\E9 (ISO 8859-1).
  static String _decode(String s) {
    if (!s.contains(r'\')) return s;
    s = s.replaceAllMapped(RegExp(r'\\X2\\([0-9A-Fa-f]+)\\X0\\'), (m) {
      final h = m[1]!;
      return String.fromCharCodes([for (var k = 0; k + 4 <= h.length; k += 4) int.parse(h.substring(k, k + 4), radix: 16)]);
    });
    return s.replaceAllMapped(RegExp(r'\\X\\([0-9A-Fa-f]{2})'), (m) => String.fromCharCode(int.parse(m[1]!, radix: 16)));
  }

  (String, List<Object?>)? get(Object? r) => ent[_ref(r)];

  _Pt? point2(Object? r) {
    final e = get(r);
    if (e == null || e.$1 != 'IFCCARTESIANPOINT') return null;
    final c = e.$2[0] as List;
    return ((_num(c[0]) ?? 0), (c.length > 1 ? _num(c[1]) ?? 0 : 0));
  }

  List<double> vec(Object? r, List<double> d) {
    final e = get(r);
    if (e == null) return d;
    final c = (e.$2[0] as List).map((v) => _num(v) ?? 0).toList();
    while (c.length < 3) {
      c.add(0);
    }
    return c;
  }

  /// Plan-view transform of an IfcAxis2Placement2D/3D.
  _M placement(Object? r) {
    final e = get(r);
    if (e == null) return _M.id;
    final loc = vec(e.$2[0], [0, 0, 0]);
    if (e.$1 == 'IFCAXIS2PLACEMENT2D') {
      final x = vec(e.$2.length > 1 ? e.$2[1] : null, [1, 0, 0]);
      final l = math.sqrt(x[0] * x[0] + x[1] * x[1]);
      final ux = x[0] / l, uy = x[1] / l;
      return _M(ux, uy, -uy, ux, loc[0], loc[1]);
    }
    final z = vec(e.$2[1], [0, 0, 1]);
    var x = vec(e.$2[2], [1, 0, 0]);
    // Project the reference direction onto the plane normal to z.
    final dot = x[0] * z[0] + x[1] * z[1] + x[2] * z[2];
    x = [x[0] - dot * z[0], x[1] - dot * z[1], x[2] - dot * z[2]];
    final y = [z[1] * x[2] - z[2] * x[1], z[2] * x[0] - z[0] * x[2], z[0] * x[1] - z[1] * x[0]];
    return _M(x[0], x[1], y[0], y[1], loc[0], loc[1]);
  }

  /// World transform of an IfcLocalPlacement chain.
  _M local(Object? r, [int depth = 0]) {
    final e = get(r);
    if (e == null || depth > 32) return _M.id;
    final parent = e.$2[0] == null ? _M.id : local(e.$2[0], depth + 1);
    return parent.times(placement(e.$2[1]));
  }

  /// Points along a 2D curve (polyline, composite curve, trimmed arc or line).
  List<_Pt> curve(Object? r, [int depth = 0]) {
    final e = get(r);
    if (e == null || depth > 8) return const [];
    switch (e.$1) {
      case 'IFCPOLYLINE':
        return [for (final p in e.$2[0] as List) ?point2(p)];
      case 'IFCCOMPOSITECURVE':
        final out = <_Pt>[];
        for (final s in e.$2[0] as List) {
          final seg = get(s);
          if (seg == null) continue;
          var pts = curve(seg.$2[2], depth + 1);
          if (seg.$2[1] == '.F.') pts = pts.reversed.toList();
          out.addAll(pts);
        }
        return out;
      case 'IFCTRIMMEDCURVE':
        return _trimmed(e.$2, depth);
      default:
        return const [];
    }
  }

  List<_Pt> _trimmed(List<Object?> a, int depth) {
    final basis = get(a[0]);
    if (basis == null) return const [];
    final sense = a[3] != '.F.';
    _Pt? cart(List t) => [for (final v in t) if (v is _Ref) point2(v)].firstOrNull;
    double? param(List t) => [for (final v in t) if (v is (String, Object?) && v.$1 == 'IFCPARAMETERVALUE') _num(v.$2)].firstOrNull;
    if (basis.$1 == 'IFCCIRCLE') {
      final m = placement(basis.$2[0]);
      final rad = _num(basis.$2[1]) ?? 0;
      final inv = _inverse(m);
      double angleOf(List t) {
        final p = cart(t);
        if (p != null) {
          final q = inv.ap(p);
          return math.atan2(q.$2, q.$1);
        }
        return (param(t) ?? 0) * angleToRad;
      }

      var t1 = angleOf(a[1] as List), t2 = angleOf(a[2] as List);
      if (sense) {
        while (t2 <= t1) {
          t2 += 2 * math.pi;
        }
      } else {
        while (t2 >= t1) {
          t2 -= 2 * math.pi;
        }
      }
      final steps = math.max(2, ((t2 - t1).abs() / (math.pi / 16)).ceil());
      return [for (var k = 0; k <= steps; k++) m.ap((rad * math.cos(t1 + (t2 - t1) * k / steps), rad * math.sin(t1 + (t2 - t1) * k / steps)))];
    }
    if (basis.$1 == 'IFCLINE') {
      final p1 = cart(a[1] as List), p2 = cart(a[2] as List);
      if (p1 != null && p2 != null) return sense ? [p1, p2] : [p2, p1];
      final o = point2(basis.$2[0]) ?? (0, 0);
      final v = get(basis.$2[1]);
      final dir = v == null ? [1.0, 0.0, 0.0] : vec(v.$2[0], [1, 0, 0]);
      final mag = v == null ? 1.0 : (_num(v.$2[1]) ?? 1);
      _Pt at(double t) => (o.$1 + dir[0] * mag * t, o.$2 + dir[1] * mag * t);
      final a1 = param(a[1] as List) ?? 0, a2 = param(a[2] as List) ?? 1;
      return sense ? [at(a1), at(a2)] : [at(a2), at(a1)];
    }
    return const [];
  }

  static _M _inverse(_M m) {
    final det = m.a * m.d - m.b * m.c;
    if (det.abs() < 1e-12) return _M.id;
    final a = m.d / det, b = -m.b / det, c = -m.c / det, d = m.a / det;
    return _M(a, b, c, d, -(a * m.e + c * m.f), -(b * m.e + d * m.f));
  }

  /// Outer boundary of a profile, in profile coordinates.
  List<_Pt> profile(Object? r) {
    final e = get(r);
    if (e == null) return const [];
    switch (e.$1) {
      case 'IFCARBITRARYCLOSEDPROFILEDEF':
      case 'IFCARBITRARYPROFILEDEFWITHVOIDS':
        return curve(e.$2[2]);
      case 'IFCRECTANGLEPROFILEDEF':
        final m = placement(e.$2[2]);
        final hx = (_num(e.$2[3]) ?? 0) / 2, hy = (_num(e.$2[4]) ?? 0) / 2;
        return [for (final p in [(-hx, -hy), (hx, -hy), (hx, hy), (-hx, hy)]) m.ap(p)];
      default:
        return const [];
    }
  }

  /// Plan footprints of a representation item, in the product's coordinates.
  List<List<_Pt>> footprints(Object? r, [int depth = 0]) {
    final e = get(r);
    if (e == null || depth > 6) return const [];
    switch (e.$1) {
      case 'IFCEXTRUDEDAREASOLID':
        final m = placement(e.$2[1]);
        final dir = vec(e.$2[2], [0, 0, 1]);
        if (dir[2].abs() < 0.5) return const []; // extruded sideways: no plan footprint
        final pts = profile(e.$2[0]);
        return pts.length < 3 ? const [] : [[for (final p in pts) m.ap(p)]];
      case 'IFCBOOLEANRESULT':
      case 'IFCBOOLEANCLIPPINGRESULT':
        return footprints(e.$2[1], depth + 1);
      case 'IFCFACETEDBREP':
        return _brepFootprint(e.$2[0]);
      default:
        return const [];
    }
  }

  /// Bottom faces of a faceted solid, as its plan footprint (largest face).
  List<List<_Pt>> _brepFootprint(Object? shell) {
    final s = get(shell);
    if (s == null) return const [];
    final faces = <List<List<double>>>[];
    var zMin = double.infinity;
    for (final f in s.$2[0] as List) {
      final face = get(f);
      if (face == null) continue;
      for (final b in face.$2[0] as List) {
        final bound = get(b);
        if (bound == null || bound.$1 != 'IFCFACEOUTERBOUND') continue;
        final loop = get(bound.$2[0]);
        if (loop == null) continue;
        final pts = [for (final p in loop.$2[0] as List) vec(p, [0, 0, 0])];
        faces.add(pts);
        for (final p in pts) {
          zMin = math.min(zMin, p[2]);
        }
      }
    }
    List<_Pt>? best;
    var bestArea = 0.0;
    for (final f in faces) {
      if (f.length < 3 || f.any((p) => (p[2] - zMin).abs() > 1e-3)) continue;
      final poly = [for (final p in f) (p[0], p[1])];
      final a = _area(poly).abs();
      if (a > bestArea) {
        bestArea = a;
        best = poly;
      }
    }
    return best == null ? const [] : [best];
  }

  /// World plan footprints of a product (IfcSpace, IfcWall, IfcColumn).
  List<List<_Pt>> productFootprints(List<Object?> a) {
    final world = local(a[5]);
    final shape = get(a[6]);
    if (shape == null) return const [];
    final out = <List<_Pt>>[];
    List<List<_Pt>>? axis;
    for (final rr in shape.$2[2] as List) {
      final rep = get(rr);
      if (rep == null) continue;
      final id = (rep.$2[1] as _Str?)?.v;
      if (id == 'Body') {
        for (final item in rep.$2[3] as List) {
          out.addAll(footprints(item));
        }
      } else if (id == 'Axis') {
        axis = [for (final item in rep.$2[3] as List) curve(item)];
      }
    }
    final polys = out.isNotEmpty ? out : (axis ?? const []);
    return [for (final p in polys) if (p.length >= 2) [for (final q in p) world.ap(q)]];
  }
}

class _Ref {
  const _Ref(this.id);
  final int id;
}

class _Str {
  const _Str(this.v);
  final String v;
}

int? _ref(Object? r) => r is _Ref ? r.id : null;
double? _num(Object? v) => v is double ? v : (v is (String, Object?) ? _num(v.$2) : null);
String? _text(Object? v) => v is _Str ? v.v : (v is (String, Object?) ? _text(v.$2) : null);

double _area(List<_Pt> p) {
  var s = 0.0;
  for (var i = 0; i < p.length; i++) {
    final a = p[i], b = p[(i + 1) % p.length];
    s += a.$1 * b.$2 - b.$1 * a.$2;
  }
  return s / 2;
}

/// Room number as written on drawings and in Starfish, compared loosely.
String _key(String s) => s.trim().toUpperCase().replaceAll(RegExp(r'\s+'), '');

IfcPlanResult convertIfcToPlans(String text, List<DxfRoomRef> rooms) {
  final ifc = _Ifc()..read(text);
  final toPlan = ifc.lengthToM / 0.0254; // plan units are inches

  // Spaces and walls per storey.
  final storeyName = <int, String>{};
  final storeyElev = <int, double>{};
  for (final MapEntry(key: id, value: e) in ifc.ent.entries) {
    if (e.$1 == 'IFCBUILDINGSTOREY') {
      storeyName[id] = _text(e.$2[2]) ?? _text(e.$2[7]) ?? 'Level';
      storeyElev[id] = _num(e.$2[9]) ?? 0;
    }
  }
  final storeyOf = <int, int>{};
  for (final e in ifc.ent.values) {
    if (e.$1 == 'IFCRELAGGREGATES' || e.$1 == 'IFCRELCONTAINEDINSPATIALSTRUCTURE') {
      final parent = _ref(e.$1 == 'IFCRELAGGREGATES' ? e.$2[4] : e.$2[5]);
      final kids = (e.$1 == 'IFCRELAGGREGATES' ? e.$2[5] : e.$2[4]) as List;
      if (parent == null || !storeyName.containsKey(parent)) continue;
      for (final k in kids) {
        final id = _ref(k);
        if (id != null) storeyOf[id] = parent;
      }
    }
  }

  // Revit parameter sfs_room_id, when the export includes Revit property sets.
  final sfsId = <int, int>{};
  for (final e in ifc.ent.values) {
    if (e.$1 != 'IFCRELDEFINESBYPROPERTIES') continue;
    final pset = ifc.get(e.$2[5]);
    if (pset == null || pset.$1 != 'IFCPROPERTYSET') continue;
    for (final pr in pset.$2[4] as List) {
      final p = ifc.get(pr);
      if (p == null || p.$1 != 'IFCPROPERTYSINGLEVALUE' || _text(p.$2[0])?.toLowerCase() != 'sfs_room_id') continue;
      final v = p.$2[2];
      final n = _num(v)?.round() ?? int.tryParse(_text(v)?.trim() ?? '');
      if (n == null) continue;
      for (final o in e.$2[4] as List) {
        final id = _ref(o);
        if (id != null) sfsId[id] = n;
      }
    }
  }

  final byNumber = <String, List<DxfRoomRef>>{};
  final bySourceId = <int, DxfRoomRef>{};
  for (final r in rooms) {
    (byNumber[_key(r.number)] ??= []).add(r);
    bySourceId[r.sourceRoomId] = r;
  }

  final spaces = <int, List<({int id, String number, DxfRoomRef? room, List<_Pt> outline})>>{};
  final walls = <int, List<List<_Pt>>>{};
  var found = 0, matched = 0;
  for (final MapEntry(key: id, value: e) in ifc.ent.entries) {
    final st = storeyOf[id];
    if (st == null) continue;
    if (e.$1 == 'IFCSPACE') {
      final number = _text(e.$2[2]) ?? '';
      final long = _text(e.$2[7]) ?? '';
      // Revit area-plan objects (gross/area boundaries), not rooms.
      if (number.isEmpty || long == 'Area' || number.startsWith('Area:') || long.toLowerCase().contains('gross')) continue;
      final fp = ifc.productFootprints(e.$2);
      if (fp.isEmpty) continue;
      found++;
      final outline = fp.reduce((a, b) => _area(a).abs() >= _area(b).abs() ? a : b);
      final room = sfsId[id] != null ? bySourceId[sfsId[id]] : byNumber[_key(number)]?.firstOrNull;
      if (room != null) matched++;
      (spaces[st] ??= []).add((id: id, number: number, room: room, outline: outline));
    } else if (e.$1 == 'IFCWALL' || e.$1 == 'IFCWALLSTANDARDCASE' || e.$1 == 'IFCCOLUMN') {
      (walls[st] ??= []).addAll(ifc.productFootprints(e.$2));
    }
  }

  final plans = <IfcStoreyPlan>[];
  final storeys = spaces.keys.toList()..sort((a, b) => (storeyElev[a] ?? 0).compareTo(storeyElev[b] ?? 0));
  for (final st in storeys) {
    final list = spaces[st]!;
    // The storey covers the Starfish floors most of its rooms match (a stray
    // number shared with another floor doesn't pull that floor in).
    final distinct = <String, Set<int>>{};
    for (final s in list) {
      if (s.room != null) (distinct[s.room!.floorId] ??= {}).add(s.room!.sourceRoomId);
    }
    if (distinct.isEmpty) continue;
    final count = {for (final e in distinct.entries) e.key: e.value.length};
    final best = count.values.reduce(math.max);
    final floorIds = [for (final e in count.entries) if (e.value == best || (e.value >= 3 && e.value >= best * 0.1)) e.key];
    final hits = list.where((s) => s.room != null && floorIds.contains(s.room!.floorId)).toList();
    if (best < 3 && !list.any((s) => s.room != null && sfsId.containsKey(s.id))) continue;

    // Frame the matched rooms plus a margin; linework far outside (site
    // boundaries, other buildings in the model) is left off the plan.
    var x0 = double.infinity, x1 = -double.infinity, y0 = double.infinity, y1 = -double.infinity;
    for (final p in [for (final s in hits) ...s.outline]) {
      x0 = math.min(x0, p.$1);
      x1 = math.max(x1, p.$1);
      y0 = math.min(y0, p.$2);
      y1 = math.max(y1, p.$2);
    }
    final m = 30 * 0.3048 / ifc.lengthToM; // 30 ft in file units
    final fx0 = x0 - m, fx1 = x1 + m, fy0 = y0 - m, fy1 = y1 + m;
    bool near(List<_Pt> poly) => poly.every((p) => p.$1 >= fx0 && p.$1 <= fx1 && p.$2 >= fy0 && p.$2 <= fy1);
    final wallsHere = [for (final w in walls[st] ?? const <List<_Pt>>[]) if (near(w)) w];
    for (final p in [for (final w in wallsHere) ...w, for (final s in list) if (near(s.outline)) ...s.outline]) {
      x0 = math.min(x0, p.$1);
      x1 = math.max(x1, p.$1);
      y0 = math.min(y0, p.$2);
      y1 = math.max(y1, p.$2);
    }
    const pad = 24.0; // margin around the drawing, in plan units (inches)
    double r1(double v) => (v * 10).round() / 10;
    List<double> P(_Pt p) => [r1((p.$1 - x0) * toPlan + pad), r1((y1 - p.$2) * toPlan + pad)];
    String path(List<List<_Pt>> polys, {bool close = true}) {
      final sb = StringBuffer();
      for (final poly in polys) {
        final q = [for (final p in poly) P(p)];
        if (close && q.length > 2) q.add(q.first);
        sb
          ..write('M${q.first[0]} ${q.first[1]}L')
          ..write(q.skip(1).map((p) => '${p[0]} ${p[1]}').join(' '));
      }
      return sb.toString();
    }

    final used = <int>{};
    final placed = <Map<String, Object?>>[];
    for (final s in hits) {
      if (!used.add(s.room!.sourceRoomId)) continue;
      final o = [for (final p in s.outline) P(p)];
      // Marker at the polygon's area centroid, nudged inside for L-shaped rooms.
      final c = _labelPoint(s.outline);
      placed.add({'sourceRoomId': s.room!.sourceRoomId, 'number': s.room!.number, 'anchor': P(c), 'outline': o});
    }
    final others = [for (final s in list) if (!hits.contains(s) && near(s.outline)) s.outline];
    final layers = <String, String>{
      if (wallsHere.isNotEmpty) 'wall': path(wallsHere),
      if (others.isNotEmpty) 'detl': path(others),
    };
    final unplaced = [
      for (final r in rooms)
        if (floorIds.contains(r.floorId) && !used.contains(r.sourceRoomId)) r
    ];
    final json = jsonEncode({
      'format': 'fsplan/1', 'source': 'ifc', 'units': 'in', 'storey': storeyName[st],
      'width': r1((x1 - x0) * toPlan + 2 * pad), 'height': r1((y1 - y0) * toPlan + 2 * pad),
      'layers': layers, 'rooms': placed,
      'unplaced': [for (final r in unplaced) {'sourceRoomId': r.sourceRoomId, 'number': r.number, 'name': r.name}],
    });
    plans.add(IfcStoreyPlan(storey: storeyName[st]!, json: json, floorIds: floorIds, placed: placed.length, unplaced: unplaced));
  }
  return IfcPlanResult(plans: plans, spacesFound: found, spacesMatched: matched, byId: sfsId.isNotEmpty);
}

/// A point inside the polygon near its middle: the centroid if inside, else
/// the middle of the widest horizontal run through the centroid's height.
_Pt _labelPoint(List<_Pt> p) {
  final a = _area(p);
  var cx = 0.0, cy = 0.0;
  for (var i = 0; i < p.length; i++) {
    final u = p[i], v = p[(i + 1) % p.length];
    final k = u.$1 * v.$2 - v.$1 * u.$2;
    cx += (u.$1 + v.$1) * k;
    cy += (u.$2 + v.$2) * k;
  }
  if (a.abs() < 1e-9) return p.first;
  final c = (cx / (6 * a), cy / (6 * a));
  if (_inside(c, p)) return c;
  final xs = <double>[];
  for (var i = 0; i < p.length; i++) {
    final u = p[i], v = p[(i + 1) % p.length];
    if ((u.$2 > c.$2) != (v.$2 > c.$2)) xs.add(u.$1 + (c.$2 - u.$2) * (v.$1 - u.$1) / (v.$2 - u.$2));
  }
  xs.sort();
  var best = c, w = -1.0;
  for (var i = 0; i + 1 < xs.length; i += 2) {
    if (xs[i + 1] - xs[i] > w) {
      w = xs[i + 1] - xs[i];
      best = ((xs[i] + xs[i + 1]) / 2, c.$2);
    }
  }
  return best;
}

bool _inside(_Pt q, List<_Pt> p) {
  var c = false;
  for (var i = 0, j = p.length - 1; i < p.length; j = i++) {
    if ((p[i].$2 > q.$2) != (p[j].$2 > q.$2) && q.$1 < (p[j].$1 - p[i].$1) * (q.$2 - p[i].$2) / (p[j].$2 - p[i].$2) + p[i].$1) c = !c;
  }
  return c;
}
