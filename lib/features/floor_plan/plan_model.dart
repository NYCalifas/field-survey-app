// Floor plan data, independent of where it came from.
//
// Format "fsplan/1" (see docs/floor-plan-format.md):
//   { format, source: "dxf-tags" | "ifc" | "dwg-polylines", width, height,
//     layers: { wall|door|glaz|stair|fixt|detl: "M x yL x y ..." },
//     rooms: [ { sourceRoomId, number, anchor: [x, y], outline: [[x,y],...] | null } ] }
//
// Today (DXF from the Revit sheet): rooms have an anchor at the room tag and
// no outline. When the IFC export arrives, the IFC importer fills `outline`
// from each IfcSpace, keyed on the Revit parameter sfs_room_id (= Starfish
// Room ID). Nothing else in the app changes: hit-testing and painting use the
// outline when present and fall back to the anchor.
import 'dart:convert';
import 'dart:ui';

class PlanRoom {
  PlanRoom({required this.sourceRoomId, required this.number, required this.anchor, this.outline});
  final int sourceRoomId;
  final String number;
  final Offset anchor;
  final List<Offset>? outline;

  bool get hasOutline => outline != null && outline!.length >= 3;

  /// Hit test in plan units. With an outline: point-in-polygon.
  /// Without: within [tagRadius] of the anchor.
  bool hit(Offset p, double tagRadius) =>
      hasOutline ? pointInPolygon(p, outline!) : (p - anchor).distance <= tagRadius;

  /// Lasso selection uses the outline's centroid when available, else the anchor.
  Offset get center => hasOutline ? polygonCentroid(outline!) : anchor;
}

class FloorPlanData {
  FloorPlanData({required this.source, required this.size, required this.layers, required this.rooms});
  final String source;
  final Size size;
  final Map<String, Path> layers;
  final List<PlanRoom> rooms;

  static FloorPlanData fromJson(Map<String, dynamic> j) {
    final fmt = j['format'] as String? ?? 'fsplan/1';
    if (!fmt.startsWith('fsplan/1')) throw FormatException('Unsupported floor plan format $fmt');
    final layers = <String, Path>{
      for (final e in (j['layers'] as Map<String, dynamic>).entries) e.key: parsePolylinePath(e.value as String),
    };
    final rooms = <PlanRoom>[
      for (final r in j['rooms'] as List)
        PlanRoom(
          sourceRoomId: (r['sourceRoomId'] as num).toInt(),
          number: r['number'] as String? ?? '',
          anchor: Offset((r['anchor'][0] as num).toDouble(), (r['anchor'][1] as num).toDouble()),
          outline: r['outline'] == null
              ? null
              : [for (final p in r['outline'] as List) Offset((p[0] as num).toDouble(), (p[1] as num).toDouble())],
        ),
    ];
    return FloorPlanData(
      source: j['source'] as String? ?? 'unknown',
      size: Size((j['width'] as num).toDouble(), (j['height'] as num).toDouble()),
      layers: layers,
      rooms: rooms,
    );
  }

  static FloorPlanData decode(String s) => fromJson(jsonDecode(s) as Map<String, dynamic>);
}

/// Parses the compact "M x yL x y x y M ..." polyline subset of SVG path data.
Path parsePolylinePath(String d) {
  final path = Path();
  final re = RegExp(r'([ML])|(-?\d+(?:\.\d+)?(?:e-?\d+)?)');
  String cmd = 'M';
  double? x;
  for (final m in re.allMatches(d)) {
    if (m.group(1) != null) {
      cmd = m.group(1)!;
      continue;
    }
    final v = double.parse(m.group(2)!);
    if (x == null) {
      x = v;
      continue;
    }
    if (cmd == 'M') {
      path.moveTo(x, v);
      cmd = 'L';
    } else {
      path.lineTo(x, v);
    }
    x = null;
  }
  return path;
}

bool pointInPolygon(Offset p, List<Offset> poly) {
  var inside = false;
  for (var i = 0, j = poly.length - 1; i < poly.length; j = i++) {
    final a = poly[i], b = poly[j];
    if ((a.dy > p.dy) != (b.dy > p.dy) && p.dx < (b.dx - a.dx) * (p.dy - a.dy) / (b.dy - a.dy) + a.dx) {
      inside = !inside;
    }
  }
  return inside;
}

Offset polygonCentroid(List<Offset> poly) {
  double a = 0, cx = 0, cy = 0;
  for (var i = 0, j = poly.length - 1; i < poly.length; j = i++) {
    final f = poly[j].dx * poly[i].dy - poly[i].dx * poly[j].dy;
    a += f;
    cx += (poly[j].dx + poly[i].dx) * f;
    cy += (poly[j].dy + poly[i].dy) * f;
  }
  if (a.abs() < 1e-9) return poly.first;
  a *= 0.5;
  return Offset(cx / (6 * a), cy / (6 * a));
}
