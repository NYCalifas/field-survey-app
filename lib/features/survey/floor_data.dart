import 'dart:convert';

import 'package:drift/drift.dart';

import '../../data/db.dart';
import '../../domain/rating_scale.dart';
import '../floor_plan/plan_model.dart';

/// Everything the floor screen needs, loaded once and refreshed from streams.
class FloorData {
  FloorData({required this.site, required this.floor, required this.building, required this.rooms, required this.units, required this.plan});
  final Site site;
  final Floor floor;
  final Building building;
  final List<Room> rooms;
  final Map<String, Unit> units;
  final FloorPlanData? plan;

  late final Map<int, Room> bySource = {for (final r in rooms) r.sourceRoomId: r};
  late final Map<String, Room> byId = {for (final r in rooms) r.id: r};

  static Future<FloorData> load(AppDatabase db, String floorId, {Set<String>? onlyRooms}) async {
    final floor = await (db.select(db.floors)..where((f) => f.id.equals(floorId))).getSingle();
    final building = await (db.select(db.buildings)..where((b) => b.id.equals(floor.buildingId))).getSingle();
    final site = await (db.select(db.sites)..where((s) => s.id.equals(building.siteId))).getSingle();
    final rooms = await (db.select(db.rooms)
          ..where((r) => r.floorId.equals(floorId) & r.retired.equals(false))
          ..orderBy([(r) => OrderingTerm(expression: r.number)]))
        .get();
    if (onlyRooms != null) rooms.removeWhere((r) => !onlyRooms.contains(r.id));
    final units = {for (final u in await db.select(db.units).get()) u.id: u};
    FloorPlanData? plan;
    final plans = await (db.select(db.floorPlans)..where((p) => p.retired.equals(false))..orderBy([(p) => OrderingTerm(expression: p.version, mode: OrderingMode.desc)])).get();
    for (final p in plans) {
      final ids = (jsonDecode(p.floorIdsJson) as List).cast<String>();
      if (ids.contains(floorId)) {
        plan = FloorPlanData.decode(p.planJson);
        break;
      }
    }
    return FloorData(site: site, floor: floor, building: building, rooms: rooms, units: units, plan: plan);
  }
}

/// Observations indexed for fast lookups: room -> item -> observation.
class ObservationIndex {
  /// [templateIds]: every version of the template, so ratings recorded on an
  /// older version still count after a new version is published.
  ObservationIndex(List<Observation> obs, this.templateId, [Set<String>? templateIds]) {
    final ids = templateIds ?? {templateId};
    for (final o in obs) {
      if (!ids.contains(o.templateId)) continue;
      final m = byRoom[o.locationId] ??= {};
      final cur = m[o.itemKey];
      if (cur == null || o.updatedAt.isAfter(cur.updatedAt)) m[o.itemKey] = o;
    }
  }
  final String templateId;
  final Map<String, Map<String, Observation>> byRoom = {};

  /// Room color status: null = not surveyed, -1 = in progress, 0 = all N/A,
  /// else the weighted average of the items, rounded to a whole rating.
  /// [weights] maps item key to weight (missing = 1).
  /// With [onlyItem], the status is that one item's own rating.
  int? status(String roomId, List<String> itemKeys, {Map<String, double> weights = const {}, String? onlyItem}) {
    final m = byRoom[roomId];
    if (onlyItem != null) return m?[onlyItem]?.rating;
    final avg = average(roomId, itemKeys, weights: weights);
    return avg == null ? null : avg < 0 ? -1 : roundRating(avg);
  }

  /// Exact weighted average (null = not surveyed, -1 = in progress).
  double? average(String roomId, List<String> itemKeys, {Map<String, double> weights = const {}}) {
    final m = byRoom[roomId];
    if (m == null || m.values.every((o) => o.rating == null)) return null;
    final ratings = [for (final k in itemKeys) m[k]?.rating];
    if (ratings.any((r) => r == null)) return -1;
    return weightedAverage([for (final k in itemKeys) (m[k]?.rating, weights[k] ?? 1)]);
  }

  /// True when any item in the room is rated Critical (1). Shown as a flag
  /// so a single critical item is never hidden by the average.
  bool hasCritical(String roomId, List<String> itemKeys) => itemKeys.any((k) => byRoom[roomId]?[k]?.rating == 1);
}
