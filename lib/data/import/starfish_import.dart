// Starfish Space "Dynamic Rooms Report" import.
//
// Flat file in, tree out: one row per room; site, building, floor and unit
// are built from distinct values. Room ID is the stable key. Re-imports
// update in place; rooms missing from a new file are retired, not deleted.
import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../domain/session.dart';
import '../db.dart';

/// Maps app fields to Starfish column headers. Saved once per org and reused.
class ImportProfile {
  const ImportProfile(this.columns);
  final Map<String, String> columns;

  static const starfishDefault = ImportProfile({
    'siteCode': 'Site Code',
    'siteName': 'Site Name',
    'buildingAddress': 'Building Address 1',
    'buildingCode': 'Building Code',
    'buildingName': 'Building Name',
    'buildingType': 'Building Type',
    'floorCode': 'Floor Code',
    'floorName': 'Floor',
    'roomNumber': 'Room Number',
    'roomName': 'Room Name',
    'roomStatus': 'Room Status',
    'roomType': 'Room Type',
    'unitName': 'Suite Name',
    'subBuildingId': 'Sub-Building Id',
    'zone': 'Zone',
    'typeOfCare': 'Room Suite/Unit Type of Care',
    'areaNsf': 'Room NSF',
    'roomId': 'Room ID',
  });

  static const required = ['siteCode', 'buildingCode', 'floorCode', 'roomNumber', 'roomId'];
}

class StarfishRow {
  StarfishRow(this.rowNumber, this.values, this.extra);
  final int rowNumber; // 1-based, as Excel shows it
  final Map<String, String?> values;
  final Map<String, Object?> extra;
  String? operator [](String k) => values[k];
}

class RejectedRow {
  const RejectedRow(this.rowNumber, this.reason);
  final int rowNumber;
  final String reason;
}

class RoomChange {
  RoomChange(this.room, this.fields);
  final RoomsCompanion room;
  final Map<String, (String?, String?)> fields; // field -> (old, new)
}

class ImportPreview {
  final sites = <SitesCompanion>[];
  final buildings = <BuildingsCompanion>[];
  final floors = <FloorsCompanion>[];
  final units = <UnitsCompanion>[];
  final roomsAdded = <RoomsCompanion>[];
  final roomsChanged = <RoomChange>[];
  final roomsUnchanged = <int>[];
  final roomsRetired = <Room>[];
  final rejected = <RejectedRow>[];
  final missingColumns = <String>[];
  int roomsWithoutUnit = 0;
  int totalRows = 0;

  bool get canCommit => missingColumns.isEmpty && (roomsAdded.isNotEmpty || roomsChanged.isNotEmpty || roomsRetired.isNotEmpty);
}

const _ns = '6f1d1b1e-8a52-4f0e-9a52-5c7f2b3e9d10';
String stableId(String orgId, String kind, String key) => const Uuid().v5(_ns, '$orgId/$kind/$key');

class StarfishImporter {
  StarfishImporter(this.db, this.session, {this.profile = ImportProfile.starfishDefault});
  final AppDatabase db;
  final AppSession session;
  final ImportProfile profile;

  /// Parse rows (header first) into StarfishRows; header lookup is case-insensitive.
  (List<StarfishRow>, List<String>) parse(List<List<Object?>> rows) {
    if (rows.isEmpty) return (const [], profile.columns.keys.toList());
    final header = rows.first.map((h) => h?.toString().trim().toLowerCase() ?? '').toList();
    final idx = <String, int>{};
    final missing = <String>[];
    profile.columns.forEach((field, col) {
      final i = header.indexOf(col.toLowerCase());
      if (i >= 0) {
        idx[field] = i;
      } else if (ImportProfile.required.contains(field)) {
        missing.add(col);
      }
    });
    final mappedIdx = idx.values.toSet();
    final out = <StarfishRow>[];
    for (var r = 1; r < rows.length; r++) {
      final row = rows[r];
      if (row.every((c) => c == null || c.toString().trim().isEmpty)) continue;
      String? at(int i) {
        if (i >= row.length) return null;
        final v = row[i];
        if (v == null) return null;
        final s = (v is double && v == v.roundToDouble() && i != idx['areaNsf']) ? v.toInt().toString() : v.toString().trim();
        return s.isEmpty ? null : s;
      }
      final extra = <String, Object?>{
        for (var i = 0; i < header.length; i++)
          if (!mappedIdx.contains(i) && i < row.length && row[i] != null) rows.first[i].toString(): row[i],
      };
      out.add(StarfishRow(r + 1, {for (final e in idx.entries) e.key: at(e.value)}, extra));
    }
    return (out, missing);
  }

  Future<ImportPreview> preview(List<List<Object?>> rows) async {
    final p = ImportPreview();
    final (parsed, missing) = parse(rows);
    p.missingColumns.addAll(missing);
    p.totalRows = parsed.length;
    if (missing.isNotEmpty) return p;
    final org = session.orgId;

    final existingSites = {for (final s in await db.select(db.sites).get()) s.code: s};
    final existingBuildings = {for (final b in await db.select(db.buildings).get()) b.code: b};
    final existingFloors = {for (final f in await db.select(db.floors).get()) f.id: f};
    final existingUnits = {for (final u in await db.select(db.units).get()) u.id: u};
    final existingRooms = {for (final r in await db.select(db.rooms).get()) r.sourceRoomId: r};

    final seenRoomIds = <int>{};
    final newSites = <String, SitesCompanion>{};
    final newBuildings = <String, BuildingsCompanion>{};
    final newFloors = <String, FloorsCompanion>{};
    final newUnits = <String, UnitsCompanion>{};

    for (final row in parsed) {
      final roomIdRaw = row['roomId'];
      final roomId = int.tryParse(roomIdRaw ?? '');
      if (roomId == null) {
        p.rejected.add(RejectedRow(row.rowNumber, 'Missing or non-numeric Room ID'));
        continue;
      }
      if (!seenRoomIds.add(roomId)) {
        p.rejected.add(RejectedRow(row.rowNumber, 'Duplicate Room ID $roomId in file'));
        continue;
      }
      final siteCode = row['siteCode'], bCode = row['buildingCode'], fCode = row['floorCode'];
      if (siteCode == null || bCode == null || fCode == null) {
        p.rejected.add(RejectedRow(row.rowNumber, 'Missing ${siteCode == null ? 'Site Code' : bCode == null ? 'Building Code' : 'Floor Code'} (no parent)'));
        continue;
      }
      if (row['roomNumber'] == null) {
        p.rejected.add(RejectedRow(row.rowNumber, 'Missing Room Number'));
        continue;
      }

      final siteId = stableId(org, 'site', siteCode);
      if (!existingSites.containsKey(siteCode) && !newSites.containsKey(siteCode)) {
        newSites[siteCode] = SitesCompanion.insert(id: siteId, orgId: org, code: siteCode, name: row['siteName'] ?? siteCode, dirty: const Value(true));
      }
      final buildingId = stableId(org, 'building', bCode);
      if (!existingBuildings.containsKey(bCode) && !newBuildings.containsKey(bCode)) {
        newBuildings[bCode] = BuildingsCompanion.insert(
          id: buildingId, orgId: org, siteId: siteId, code: bCode, name: row['buildingName'] ?? bCode,
          address: Value(row['buildingAddress']), buildingType: Value(row['buildingType']), dirty: const Value(true));
      }
      final floorId = stableId(org, 'floor', '$bCode|$fCode');
      if (!existingFloors.containsKey(floorId) && !newFloors.containsKey(floorId)) {
        newFloors[floorId] = FloorsCompanion.insert(id: floorId, orgId: org, buildingId: buildingId, code: fCode, name: row['floorName'] ?? fCode, dirty: const Value(true));
      }
      String? unitId;
      final unitName = row['unitName'];
      if (unitName != null) {
        unitId = stableId(org, 'unit', '$bCode|$unitName');
        if (!existingUnits.containsKey(unitId) && !newUnits.containsKey(unitId)) {
          newUnits[unitId] = UnitsCompanion.insert(id: unitId, orgId: org, buildingId: buildingId, name: unitName, typeOfCare: Value(row['typeOfCare']), dirty: const Value(true));
        }
      } else {
        p.roomsWithoutUnit++;
      }

      final room = RoomsCompanion.insert(
        id: stableId(org, 'room', '$roomId'),
        orgId: org,
        sourceRoomId: roomId,
        floorId: floorId,
        unitId: Value(unitId),
        number: row['roomNumber']!,
        name: row['roomName'] ?? '',
        roomType: Value(row['roomType']),
        status: Value(row['roomStatus']),
        areaNsf: Value(double.tryParse(row['areaNsf'] ?? '')),
        zone: Value(row['zone']),
        subBuildingId: Value(row['subBuildingId']),
        extraJson: Value(row.extra.isEmpty ? null : jsonEncode(row.extra)),
        dirty: const Value(true),
        updatedAt: Value(DateTime.now().toUtc()),
        deviceId: Value(session.deviceId),
      );
      final old = existingRooms[roomId];
      if (old == null) {
        p.roomsAdded.add(room);
      } else {
        final diff = _diff(old, room);
        if (diff.isEmpty && !old.retired) {
          p.roomsUnchanged.add(roomId);
        } else {
          if (old.retired) diff['retired'] = ('yes', 'no');
          p.roomsChanged.add(RoomChange(room.copyWith(retired: const Value(false)), diff));
        }
      }
    }
    p.roomsRetired.addAll(existingRooms.values.where((r) => !r.retired && !seenRoomIds.contains(r.sourceRoomId)));
    p.sites.addAll(newSites.values);
    p.buildings.addAll(newBuildings.values);
    p.floors.addAll(newFloors.values);
    p.units.addAll(newUnits.values);
    return p;
  }

  Map<String, (String?, String?)> _diff(Room old, RoomsCompanion n) {
    final d = <String, (String?, String?)>{};
    void cmp(String f, Object? a, Object? b) {
      if ((a?.toString() ?? '') != (b?.toString() ?? '')) d[f] = (a?.toString(), b?.toString());
    }
    cmp('Floor', old.floorId, n.floorId.value);
    cmp('Unit', old.unitId, n.unitId.value);
    cmp('Room Number', old.number, n.number.value);
    cmp('Room Name', old.name, n.name.value);
    cmp('Room Type', old.roomType, n.roomType.value);
    cmp('Room Status', old.status, n.status.value);
    cmp('Room NSF', old.areaNsf, n.areaNsf.value);
    return d;
  }

  /// Applies a preview in one transaction and records the import batch.
  Future<String> commit(ImportPreview p, {required String fileName}) async {
    final batchId = const Uuid().v4();
    await db.transaction(() async {
      await db.batch((b) {
        b.insertAll(db.sites, p.sites);
        b.insertAll(db.buildings, p.buildings);
        b.insertAll(db.floors, p.floors);
        b.insertAll(db.units, p.units);
        b.insertAll(db.rooms, p.roomsAdded);
        for (final c in p.roomsChanged) {
          b.insert(db.rooms, c.room, mode: InsertMode.insertOrReplace);
        }
        for (final r in p.roomsRetired) {
          b.update(db.rooms, RoomsCompanion(retired: const Value(true), dirty: const Value(true), updatedAt: Value(DateTime.now().toUtc())),
              where: (t) => t.id.equals(r.id));
        }
      });
      await db.into(db.importBatches).insert(ImportBatchesCompanion.insert(
            id: batchId, orgId: session.orgId, kind: 'starfish', fileName: fileName,
            importedBy: session.userId, importedAt: DateTime.now().toUtc(),
            added: Value(p.roomsAdded.length), changed: Value(p.roomsChanged.length),
            retiredCount: Value(p.roomsRetired.length), rejected: Value(p.rejected.length), dirty: const Value(true)));
      await db.into(db.auditEvents).insert(AuditEventsCompanion.insert(
            id: const Uuid().v4(), orgId: session.orgId, userId: session.userId, deviceId: session.deviceId,
            entity: 'import_batches', entityId: batchId, action: 'import',
            afterJson: Value(jsonEncode({'file': fileName, 'added': p.roomsAdded.length, 'changed': p.roomsChanged.length, 'retired': p.roomsRetired.length, 'rejected': p.rejected.length})),
            at: DateTime.now().toUtc()));
    });
    return batchId;
  }
}
