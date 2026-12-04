import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:drift/drift.dart' show OrderingTerm;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/db.dart';
import '../../providers.dart';
import '../../ui/sync_badge.dart';
import '../projects/projects_list.dart';

/// Site > Building > Floor tree. Imported data, read-only.
class LocationSidebar extends ConsumerStatefulWidget {
  const LocationSidebar({super.key, required this.selectedFloorId, required this.onFloor, required this.onAdmin, this.selectedProjectId, this.onProject});
  final String? selectedFloorId;
  final ValueChanged<Floor> onFloor;
  final VoidCallback onAdmin;
  final String? selectedProjectId;
  final ValueChanged<SurveyProject>? onProject;
  @override
  ConsumerState<LocationSidebar> createState() => _LocationSidebarState();
}

class _LocationSidebarState extends ConsumerState<LocationSidebar> {
  final _expanded = <String>{};
  bool _projects = true;

  @override
  Widget build(BuildContext context) {
    final db = ref.watch(dbProvider);
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: const Text('Field Survey'),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: widget.onAdmin,
          child: const Icon(CupertinoIcons.gear, semanticLabel: 'Admin and settings'),
        ),
      ),
      child: SafeArea(
        child: Column(children: [
          if (widget.onProject != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: SizedBox(
                width: double.infinity,
                child: CupertinoSlidingSegmentedControl<bool>(
                  groupValue: _projects,
                  children: const {true: Text('Projects'), false: Text('Locations')},
                  onValueChanged: (v) => setState(() => _projects = v ?? true),
                ),
              ),
            ),
          if (_projects && widget.onProject != null)
            Expanded(child: ProjectsList(selectedId: widget.selectedProjectId, onProject: widget.onProject!))
          else
          Expanded(
            child: StreamBuilder<List<(Site, List<Building>)>>(
              stream: _tree(db),
              builder: (context, snap) {
                final tree = snap.data ?? const [];
                if (tree.isEmpty) {
                  return _Empty(onAdmin: widget.onAdmin);
                }
                return ListView(children: [
                  for (final (site, buildings) in tree)
                    CupertinoListSection.insetGrouped(
                      header: Text(site.name),
                      children: [
                        for (final b in buildings) ...[
                          CupertinoListTile(
                            title: Text(b.name),
                            subtitle: Text(b.code),
                            trailing: Icon(_expanded.contains(b.id) ? CupertinoIcons.chevron_down : CupertinoIcons.chevron_right, size: 16),
                            onTap: () => setState(() => _expanded.contains(b.id) ? _expanded.remove(b.id) : _expanded.add(b.id)),
                          ),
                          if (_expanded.contains(b.id)) _FloorRows(building: b, selected: widget.selectedFloorId, onFloor: widget.onFloor),
                        ],
                      ],
                    ),
                ]);
              },
            ),
          ),
          Container(height: 0.5, color: CupertinoColors.separator.resolveFrom(context)),
          const SyncFooter(),
        ]),
      ),
    );
  }

  Stream<List<(Site, List<Building>)>> _tree(AppDatabase db) {
    return (db.select(db.buildings)..where((b) => b.retired.equals(false))..orderBy([(b) => OrderingTerm(expression: b.name)])).watch().asyncMap((bs) async {
      final sites = await (db.select(db.sites)..orderBy([(s) => OrderingTerm(expression: s.name)])).get();
      return [for (final s in sites) (s, bs.where((b) => b.siteId == s.id).toList())];
    });
  }
}

class _FloorRows extends ConsumerWidget {
  const _FloorRows({required this.building, required this.selected, required this.onFloor});
  final Building building;
  final String? selected;
  final ValueChanged<Floor> onFloor;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.watch(dbProvider);
    return StreamBuilder<List<Floor>>(
      stream: (db.select(db.floors)..where((f) => f.buildingId.equals(building.id))..orderBy([(f) => OrderingTerm(expression: f.code)])).watch(),
      builder: (context, snap) => Column(children: [
        for (final f in snap.data ?? const <Floor>[])
          CupertinoListTile(
            padding: const EdgeInsetsDirectional.only(start: 36, end: 14, top: 10, bottom: 10),
            backgroundColor: f.id == selected ? CupertinoColors.activeBlue.withValues(alpha: .15) : null,
            leading: const Icon(CupertinoIcons.square_stack_3d_up, size: 20),
            title: Text(f.name),
            onTap: () => onFloor(f),
          ),
      ]),
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty({required this.onAdmin});
  final VoidCallback onAdmin;
  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const Icon(CupertinoIcons.building_2_fill, size: 48, color: CupertinoColors.systemGrey),
            const SizedBox(height: 12),
            const Text('No locations yet', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
            const SizedBox(height: 6),
            const Text('An admin imports the Starfish Excel export to load sites, buildings, floors and rooms.', textAlign: TextAlign.center),
            const SizedBox(height: 12),
            CupertinoButton.filled(onPressed: onAdmin, child: const Text('Import base data')),
          ]),
        ),
      );
}
