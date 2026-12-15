import 'dart:convert';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:drift/drift.dart' show Value;
import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

import '../../data/db.dart';
import '../../data/export/excel_export.dart';
import '../../data/import/dxf_plan.dart';
import '../../data/import/ifc_plan.dart';
import '../../data/import/starfish_import.dart';
import '../../data/import/xlsx_reader.dart';
import '../../domain/session.dart';
import '../../providers.dart';
import '../floor_plan/plan_model.dart';
import 'rating_colors_screen.dart';
import 'roles_screen.dart';
import 'templates_screen.dart';

class AdminScreen extends ConsumerWidget {
  const AdminScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionProvider);
    bool can(String p) => Permissions.can(session.role, p);
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text('Admin and data')),
      child: SafeArea(
        child: ListView(children: [
          CupertinoListSection.insetGrouped(
            header: const Text('Base data'),
            footer: const Text('Starfish Space is the system of record. Imports show a preview; nothing changes until you confirm.'),
            children: [
              CupertinoListTile(
                leading: const Icon(CupertinoIcons.tray_arrow_down),
                title: const Text('Import Starfish Excel export'),
                trailing: const CupertinoListTileChevron(),
                onTap: can('import.base') ? () => _importStarfish(context, ref) : null,
              ),
              CupertinoListTile(
                leading: const Icon(CupertinoIcons.map),
                title: const Text('Import floor plan'),
                subtitle: const Text('Revit IFC model (room outlines) or sheet as DXF'),
                trailing: const CupertinoListTileChevron(),
                onTap: can('import.base') ? () => _importPlan(context, ref) : null,
              ),
            ],
          ),
          CupertinoListSection.insetGrouped(
            header: const Text('Settings'),
            children: [
              CupertinoListTile(
                leading: const Icon(CupertinoIcons.list_bullet),
                title: const Text('Templates'),
                subtitle: const Text('Any assessment type: categories, items, versions'),
                trailing: const CupertinoListTileChevron(),
                onTap: () => Navigator.of(context).push(CupertinoPageRoute(builder: (_) => const TemplatesScreen())),
              ),
              CupertinoListTile(
                leading: const Icon(CupertinoIcons.person_2),
                title: const Text('Roles and permissions'),
                subtitle: const Text('Who can set up projects, choose component visibility and more'),
                trailing: const CupertinoListTileChevron(),
                onTap: can('roles.manage') ? () => Navigator.of(context).push(CupertinoPageRoute(builder: (_) => const RolesScreen())) : null,
              ),
              CupertinoListTile(
                leading: const Icon(CupertinoIcons.paintbrush),
                title: const Text('Rating colors'),
                subtitle: const Text('Color of each condition rating on plans, lists and reports'),
                trailing: const CupertinoListTileChevron(),
                onTap: can('templates.edit') ? () => Navigator.of(context).push(CupertinoPageRoute(builder: (_) => const RatingColorsScreen())) : null,
              ),
            ],
          ),
          CupertinoListSection.insetGrouped(
            header: const Text('Reports'),
            children: [
              CupertinoListTile(
                leading: const Icon(CupertinoIcons.table),
                title: const Text('Export all results to Excel'),
                trailing: const CupertinoListTileChevron(),
                onTap: can('export') ? () => _export(context, ref) : null,
              ),
            ],
          ),
          const _ImportHistory(),
        ]),
      ),
    );
  }

  Future<void> _importStarfish(BuildContext context, WidgetRef ref) async {
    final f = await FilePicker.pickFile(type: FileType.custom, allowedExtensions: ['xlsx']);
    if (f == null || !context.mounted) return;
    final importer = StarfishImporter(ref.read(dbProvider), ref.read(sessionProvider));
    final preview = await importer.preview(readXlsxRows(await f.readAsBytes()));
    if (!context.mounted) return;
    await Navigator.of(context).push(CupertinoPageRoute(builder: (_) => ImportPreviewScreen(preview: preview, fileName: f.name, importer: importer)));
  }

  Future<void> _importPlan(BuildContext context, WidgetRef ref) async {
    final f = await FilePicker.pickFile(type: FileType.custom, allowedExtensions: ['ifc', 'dxf', 'json']);
    if (f == null) return;
    final db = ref.read(dbProvider), s = ref.read(sessionProvider);
    final bytes = await f.readAsBytes();
    String text;
    var note = '';
    if (f.name.toLowerCase().endsWith('.ifc')) {
      if (context.mounted) await _importIfc(context, ref, f.name, bytes);
      return;
    }
    if (f.name.toLowerCase().endsWith('.dxf')) {
      // Convert on the device, matching room tags to the imported Starfish rooms.
      final allRooms = await (db.select(db.rooms)..where((r) => r.retired.equals(false))).get();
      if (allRooms.isEmpty) {
        if (context.mounted) await _alert(context, 'Import Starfish data first', 'The plan places rooms by matching room tags to Starfish room numbers.');
        return;
      }
      final refs = [for (final r in allRooms) (sourceRoomId: r.sourceRoomId, number: r.number, name: r.name, floorId: r.floorId)];
      if (context.mounted) showCupertinoDialog(context: context, builder: (_) => const CupertinoAlertDialog(title: Text('Reading floor plan…'), content: Padding(padding: EdgeInsets.only(top: 12), child: CupertinoActivityIndicator())));
      final dxfText = utf8.decode(bytes, allowMalformed: true);
      DxfPlanResult res;
      try {
        res = await Isolate.run(() => convertDxfToPlan(dxfText, refs));
      } catch (e) {
        if (context.mounted) Navigator.of(context).pop();
        if (context.mounted) await _alert(context, 'Could not read this DXF', 'Save it from AutoCAD or Revit as an ASCII DXF and try again. ($e)');
        return;
      }
      if (context.mounted) Navigator.of(context).pop();
      if (res.json == null) {
        if (context.mounted) {
          await _alert(context, 'No rooms found on this plan',
              'Found ${res.tagsFound} room tags on layer A-AREA-IDEN, but none match imported Starfish room numbers.');
        }
        return;
      }
      text = res.json!;
      if (res.unplaced.isNotEmpty) {
        note = ' Not found on the sheet: ${res.unplaced.take(8).map((r) => r.number).join(', ')}${res.unplaced.length > 8 ? ' and ${res.unplaced.length - 8} more' : ''}.';
      }
    } else {
      text = utf8.decode(bytes);
    }
    final plan = FloorPlanData.decode(text);
    // The plan covers every floor that has a room on it.
    final ids = plan.rooms.map((r) => r.sourceRoomId).toSet();
    final rooms = await (db.select(db.rooms)..where((r) => r.sourceRoomId.isIn(ids))).get();
    final floorIds = rooms.map((r) => r.floorId).toSet().toList();
    await db.into(db.floorPlans).insert(FloorPlansCompanion.insert(
        id: const Uuid().v4(), orgId: s.orgId, name: f.name, floorIdsJson: jsonEncode(floorIds), version: DateTime.now().millisecondsSinceEpoch ~/ 1000,
        source: plan.source, planJson: text, dirty: const Value(true)));
    if (!context.mounted) return;
    await _alert(context, 'Floor plan imported',
        '${rooms.length} of ${plan.rooms.length} rooms on the plan matched Starfish records, across ${floorIds.length} floor${floorIds.length == 1 ? '' : 's'}.$note');
  }

  /// Revit IFC: one plan per storey with real room outlines, linked to
  /// Starfish rooms by sfs_room_id when exported, else by room number.
  Future<void> _importIfc(BuildContext context, WidgetRef ref, String name, List<int> bytes) async {
    final db = ref.read(dbProvider), s = ref.read(sessionProvider);
    final allRooms = await (db.select(db.rooms)..where((r) => r.retired.equals(false))).get();
    if (allRooms.isEmpty) {
      if (context.mounted) await _alert(context, 'Import Starfish data first', 'The plan links rooms to Starfish by room number or sfs_room_id.');
      return;
    }
    final refs = [for (final r in allRooms) (sourceRoomId: r.sourceRoomId, number: r.number, name: r.name, floorId: r.floorId)];
    if (context.mounted) {
      showCupertinoDialog(
          context: context,
          builder: (_) => const CupertinoAlertDialog(
              title: Text('Reading IFC model…'), content: Padding(padding: EdgeInsets.only(top: 12), child: CupertinoActivityIndicator())));
    }
    final text = latin1.decode(bytes, allowInvalid: true);
    IfcPlanResult res;
    try {
      res = await Isolate.run(() => convertIfcToPlans(text, refs));
    } catch (e) {
      if (context.mounted) Navigator.of(context).pop();
      if (context.mounted) await _alert(context, 'Could not read this IFC file', 'Export it from Revit as IFC 2x3 or IFC4 and try again. ($e)');
      return;
    }
    if (context.mounted) Navigator.of(context).pop();
    if (res.plans.isEmpty) {
      if (context.mounted) {
        await _alert(context, 'No matching rooms',
            'Found ${res.spacesFound} rooms in the model, but none match imported Starfish rooms. Import the Starfish data for this building first.');
      }
      return;
    }
    final version = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    for (final p in res.plans) {
      await db.into(db.floorPlans).insert(FloorPlansCompanion.insert(
          id: const Uuid().v4(), orgId: s.orgId, name: '$name · ${p.storey}', floorIdsJson: jsonEncode(p.floorIds), version: version,
          source: 'ifc', planJson: p.json, dirty: const Value(true)));
    }
    final placed = res.plans.fold<int>(0, (a, p) => a + p.placed);
    final missing = [for (final p in res.plans) ...p.unplaced];
    if (!context.mounted) return;
    await _alert(context, 'Floor plans imported',
        '${res.plans.length} floor${res.plans.length == 1 ? '' : 's'} with room outlines; $placed rooms matched ${res.byId ? 'by sfs_room_id' : 'by room number'}.'
        '${missing.isEmpty ? '' : ' Not in the model: ${missing.take(8).map((r) => r.number).join(', ')}${missing.length > 8 ? ' and ${missing.length - 8} more' : ''}.'}');
  }

  Future<void> _export(BuildContext context, WidgetRef ref) async {
    final bytes = await ExcelExporter(ref.read(dbProvider)).exportObservations();
    final name = 'Field survey results ${DateFormat('yyyy-MM-dd').format(DateTime.now())}.xlsx';
    await FilePicker.saveFile(
        dialogTitle: 'Save Excel export', fileName: name, bytes: Uint8List.fromList(bytes),
        mimeType: 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
  }
}

Future<void> _alert(BuildContext context, String title, String body) => showCupertinoDialog(
    context: context,
    builder: (c) => CupertinoAlertDialog(title: Text(title), content: Text(body), actions: [CupertinoDialogAction(onPressed: () => Navigator.pop(c), child: const Text('OK'))]));

class ImportPreviewScreen extends StatefulWidget {
  const ImportPreviewScreen({super.key, required this.preview, required this.fileName, required this.importer});
  final ImportPreview preview;
  final String fileName;
  final StarfishImporter importer;
  @override
  State<ImportPreviewScreen> createState() => _ImportPreviewScreenState();
}

class _ImportPreviewScreenState extends State<ImportPreviewScreen> {
  bool _busy = false;
  @override
  Widget build(BuildContext context) {
    final p = widget.preview;
    Widget stat(String label, int n, {Color? color}) => CupertinoListTile(title: Text(label), additionalInfo: Text('$n', style: TextStyle(color: color, fontWeight: FontWeight.w600)));
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(middle: Text(widget.fileName, overflow: TextOverflow.ellipsis)),
      child: SafeArea(
        child: Column(children: [
          Expanded(
            child: ListView(children: [
              if (p.missingColumns.isNotEmpty)
                CupertinoListSection.insetGrouped(
                  header: const Text('Cannot import'),
                  children: [CupertinoListTile(title: Text('Missing columns: ${p.missingColumns.join(', ')}'))],
                ),
              CupertinoListSection.insetGrouped(
                header: Text('${p.totalRows} rows read'),
                children: [
                  stat('Rooms added', p.roomsAdded.length, color: CupertinoColors.systemGreen),
                  stat('Rooms changed', p.roomsChanged.length, color: CupertinoColors.activeBlue),
                  stat('Rooms unchanged', p.roomsUnchanged.length),
                  stat('Rooms retired (not in this file)', p.roomsRetired.length, color: CupertinoColors.systemOrange),
                  stat('Rows rejected', p.rejected.length, color: CupertinoColors.systemRed),
                  stat('New sites / buildings / floors / units', p.sites.length + p.buildings.length + p.floors.length + p.units.length),
                ],
              ),
              if (p.roomsWithoutUnit > 0)
                CupertinoListSection.insetGrouped(
                  header: const Text('Warnings'),
                  children: [CupertinoListTile(title: Text('${p.roomsWithoutUnit} rooms have no unit (Suite Name is blank)'), subtitle: const Text('Allowed: shown under "No unit" on their floor'))],
                ),
              if (p.rejected.isNotEmpty)
                CupertinoListSection.insetGrouped(
                  header: const Text('Rejected rows'),
                  children: [for (final r in p.rejected.take(200)) CupertinoListTile(title: Text('Row ${r.rowNumber}'), subtitle: Text(r.reason))],
                ),
              if (p.roomsChanged.isNotEmpty)
                CupertinoListSection.insetGrouped(
                  header: const Text('Changes'),
                  children: [
                    for (final c in p.roomsChanged.take(200))
                      CupertinoListTile(
                        title: Text('Room ID ${c.room.sourceRoomId.value} · ${c.room.number.value}'),
                        subtitle: Text(c.fields.entries.map((e) => '${e.key}: ${e.value.$1 ?? '–'} → ${e.value.$2 ?? '–'}').join('; ')),
                      ),
                  ],
                ),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: p.missingColumns.isEmpty && !p.canCommit
                  // Nothing differs from what is already in the app: say so and let them leave.
                  ? Column(mainAxisSize: MainAxisSize.min, children: [
                      Text('Already up to date: nothing to import.',
                          style: TextStyle(fontSize: 15, color: CupertinoColors.secondaryLabel.resolveFrom(context))),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        child: CupertinoButton.filled(onPressed: () => Navigator.pop(context), child: const Text('Done')),
                      ),
                    ])
                  : CupertinoButton.filled(
                      // Readable when disabled (missing columns): grey fill with dark text.
                      disabledColor: CupertinoColors.systemGrey5.resolveFrom(context),
                      onPressed: !p.canCommit || _busy
                          ? null
                          : () async {
                              setState(() => _busy = true);
                              await widget.importer.commit(p, fileName: widget.fileName);
                              if (context.mounted) Navigator.pop(context);
                            },
                      child: _busy
                          ? const CupertinoActivityIndicator(color: CupertinoColors.white)
                          : Text(p.canCommit ? 'Confirm import' : "Can't import: missing columns",
                              style: p.canCommit ? null : TextStyle(color: CupertinoColors.secondaryLabel.resolveFrom(context))),
                    ),
            ),
          ),
        ]),
      ),
    );
  }
}

class _ImportHistory extends ConsumerWidget {
  const _ImportHistory();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.watch(dbProvider);
    return StreamBuilder<List<ImportBatch>>(
      stream: db.select(db.importBatches).watch(),
      builder: (context, snap) {
        final rows = snap.data ?? const [];
        if (rows.isEmpty) return const SizedBox.shrink();
        return CupertinoListSection.insetGrouped(
          header: const Text('Import history'),
          children: [
            for (final b in rows.reversed)
              CupertinoListTile(
                title: Text(b.fileName),
                subtitle: Text('${DateFormat.yMMMd().add_jm().format(b.importedAt.toLocal())} · +${b.added} added, ${b.changed} changed, ${b.retiredCount} retired, ${b.rejected} rejected'),
              ),
          ],
        );
      },
    );
  }
}
