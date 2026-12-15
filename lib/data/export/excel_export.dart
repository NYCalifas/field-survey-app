// Excel export: one row per observation with the full location chain as
// columns, so any report can be rebuilt in Excel. Header row is frozen.
import 'package:drift/drift.dart' show CustomExpression, OrderingTerm;
import 'package:excel/excel.dart';

import '../../domain/rating_scale.dart';
import '../db.dart';
import '../notes.dart';
import '../photos.dart';

const observationColumns = [
  'Site', 'Building Code', 'Building', 'Floor', 'Unit', 'sfs_room_id', 'Room Number', 'Room Name', 'Room Type',
  'Survey', 'Survey Status', 'Template', 'Template Version', 'Category', 'Item Key', 'Item', 'UNIFORMAT',
  'Rating', 'Rating Label', 'Priority', 'Estimated Cost', 'Note', 'Updated (UTC)', 'Updated By Device',
];

const photoColumns = [
  'Standard Name', 'Site', 'Building Code', 'Floor', 'Room Number', 'sfs_room_id', 'Survey', 'Component', 'Caption', 'Taken By', 'Taken (UTC)',
];

const noteColumns = [
  'Site', 'Building Code', 'Floor', 'Room Number', 'sfs_room_id', 'Room Name', 'Survey', 'About', 'Note', 'Author', 'Added (UTC)',
];

class ExcelExporter {
  ExcelExporter(this.db);
  final AppDatabase db;

  /// Builds the workbook bytes. [surveyIds] limits the export; null = all surveys.
  Future<List<int>> exportObservations({List<String>? surveyIds}) async {
    final sites = {for (final s in await db.select(db.sites).get()) s.id: s};
    final buildings = {for (final b in await db.select(db.buildings).get()) b.id: b};
    final floors = {for (final f in await db.select(db.floors).get()) f.id: f};
    final units = {for (final u in await db.select(db.units).get()) u.id: u};
    final rooms = {for (final r in await db.select(db.rooms).get()) r.id: r};
    final surveys = {for (final s in await db.select(db.surveys).get()) s.id: s};
    final templates = {for (final t in await db.select(db.templates).get()) t.id: t};
    final cats = {for (final c in await db.select(db.templateCategories).get()) c.id: c};
    final items = <String, TemplateItem>{};
    for (final i in await db.select(db.templateItems).get()) {
      final c = cats[i.categoryId];
      if (c != null) items['${c.templateId}|${i.itemKey}'] = i;
    }
    final scaleRow = await (db.select(db.ratingScales)..limit(1)).getSingleOrNull();
    final scale = scaleRow == null ? ConditionScale.standard : ConditionScale.fromStored(scaleRow.id, scaleRow.name, scaleRow.valuesJson);
    final q = db.select(db.observations);
    if (surveyIds != null) q.where((o) => o.surveyId.isIn(surveyIds));
    final obs = await q.get();
    final nq = db.select(db.notes)
      ..where((n) => n.retired.equals(false))
      ..orderBy([(n) => OrderingTerm(expression: n.createdAt), (n) => OrderingTerm(expression: const CustomExpression<int>('rowid'))]);
    if (surveyIds != null) nq.where((n) => n.surveyId.isIn(surveyIds));
    final notes = await nq.get();
    // Item notes fill the Note column, one "[time name] text" line each.
    final noteText = <String, String>{};
    for (final n in notes.where((n) => n.itemKey != null)) {
      final k = '${n.surveyId}|${n.roomId}|${n.templateId}|${n.itemKey}';
      noteText[k] = noteText[k] == null ? noteLine(n) : '${noteText[k]}\n${noteLine(n)}';
    }

    final book = Excel.createExcel();
    final sheetName = 'Observations';
    book.rename(book.getDefaultSheet()!, sheetName);
    final sh = book[sheetName];
    sh.appendRow([for (final c in observationColumns) TextCellValue(c)]);
    for (var i = 0; i < observationColumns.length; i++) {
      sh.cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 0)).cellStyle = CellStyle(bold: true);
    }

    final rows = <List<CellValue?>>[];
    for (final o in obs) {
      final room = rooms[o.locationId];
      final floor = room == null ? null : floors[room.floorId];
      final b = floor == null ? null : buildings[floor.buildingId];
      final site = b == null ? null : sites[b.siteId];
      final unit = room?.unitId == null ? null : units[room!.unitId];
      final t = templates[o.templateId];
      final item = items['${o.templateId}|${o.itemKey}'];
      final cat = item == null ? null : cats[item.categoryId];
      final s = surveys[o.surveyId];
      final rv = scale.byValue(o.rating);
      TextCellValue? tx(String? v) => v == null ? null : TextCellValue(v);
      rows.add([
        tx(site?.name), tx(b?.code), tx(b?.name), tx(floor?.name), tx(unit?.name ?? (room != null ? 'No unit' : null)),
        room == null ? null : IntCellValue(room.sourceRoomId), tx(room?.number), tx(room?.name), tx(room?.roomType),
        tx(s?.name), tx(s?.status), tx(t?.name), t == null ? null : IntCellValue(t.version), tx(cat?.name),
        TextCellValue(o.itemKey), tx(item?.name), tx(item?.uniformat),
        o.rating == null ? null : IntCellValue(o.rating!), tx(rv?.label), tx(PriorityLabel.parse(o.priority)?.label),
        o.cost == null ? null : DoubleCellValue(o.cost!), tx(noteText['${o.surveyId}|${o.locationId}|${o.templateId}|${o.itemKey}']), TextCellValue(o.updatedAt.toUtc().toIso8601String()), tx(o.deviceId),
      ]);
    }
    rows.sort((a, b) => [0, 2, 3, 6, 11, 14].map((i) => (a[i]?.toString() ?? '').compareTo(b[i]?.toString() ?? '')).firstWhere((c) => c != 0, orElse: () => 0));
    for (final r in rows) {
      sh.appendRow(r);
    }

    // Photos sheet: one row per photo with its standard file name.
    final names = await photoStandardNames(db, surveyIds: surveyIds);
    if (names.isNotEmpty) {
      final ph = book['Photos'];
      ph.appendRow([for (final c in photoColumns) TextCellValue(c)]);
      for (var i = 0; i < photoColumns.length; i++) {
        ph.cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 0)).cellStyle = CellStyle(bold: true);
      }
      final users = {for (final m in await db.select(db.projectMembers).get()) if (m.userId != null) m.userId!: m.email};
      final photos = await (db.select(db.photos)..where((p) => p.id.isIn(names.keys))).get();
      photos.sort((a, b) => names[a.id]!.compareTo(names[b.id]!));
      for (final p in photos) {
        final room = rooms[p.roomId];
        final floor = room == null ? null : floors[room.floorId];
        final b = floor == null ? null : buildings[floor.buildingId];
        final site = b == null ? null : sites[b.siteId];
        final item = p.itemKey == null ? null : items['${p.templateId}|${p.itemKey}'];
        TextCellValue? tx(String? v) => v == null ? null : TextCellValue(v);
        ph.appendRow([
          TextCellValue(names[p.id]!), tx(site?.code), tx(b?.code), tx(floor?.code), tx(room?.number),
          room == null ? null : IntCellValue(room.sourceRoomId), tx(surveys[p.surveyId]?.name),
          TextCellValue(item?.name ?? p.itemKey ?? 'Whole room'), tx(p.caption), tx(users[p.takenBy] ?? p.takenBy),
          TextCellValue(p.takenAt.toUtc().toIso8601String()),
        ]);
      }
    }
    // Notes sheet: the full log, whole-room notes included.
    if (notes.isNotEmpty) {
      final ns = book['Notes'];
      ns.appendRow([for (final c in noteColumns) TextCellValue(c)]);
      for (var i = 0; i < noteColumns.length; i++) {
        ns.cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 0)).cellStyle = CellStyle(bold: true);
      }
      final noteRows = <List<CellValue?>>[];
      for (final n in notes) {
        final room = rooms[n.roomId];
        final floor = room == null ? null : floors[room.floorId];
        final b = floor == null ? null : buildings[floor.buildingId];
        final site = b == null ? null : sites[b.siteId];
        final item = n.itemKey == null ? null : items['${n.templateId}|${n.itemKey}'];
        TextCellValue? tx(String? v) => v == null ? null : TextCellValue(v);
        noteRows.add([
          tx(site?.code), tx(b?.code), tx(floor?.code), tx(room?.number), room == null ? null : IntCellValue(room.sourceRoomId),
          tx(room?.name), tx(surveys[n.surveyId]?.name), TextCellValue(n.itemKey == null ? 'Whole room' : (item?.name ?? n.itemKey!)),
          TextCellValue(n.body), TextCellValue(n.authorName), TextCellValue(n.createdAt.toUtc().toIso8601String()),
        ]);
      }
      // By location, then oldest first within a room (rows arrive oldest first).
      final order = {for (var i = 0; i < noteRows.length; i++) noteRows[i]: i};
      noteRows.sort((a, b) {
        for (final i in [0, 1, 2, 3, 6]) {
          final c = (a[i]?.toString() ?? '').compareTo(b[i]?.toString() ?? '');
          if (c != 0) return c;
        }
        return order[a]!.compareTo(order[b]!);
      });
      for (final r in noteRows) {
        ns.appendRow(r);
      }
    }
    return book.save()!;
  }
}
