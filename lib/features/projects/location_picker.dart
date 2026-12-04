import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:drift/drift.dart' show OrderingTerm, BooleanExpressionOperators;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/projects.dart';
import '../../providers.dart';

typedef Node = (String level, String id);

/// Drill-down picker: Site > Building > Floor > Unit > Room.
/// Ticking a level includes everything below it; unticking a room (or unit,
/// or floor) inside an included level excludes just that part.
class LocationPicker extends ConsumerStatefulWidget {
  static const routeName = 'location-picker';
  const LocationPicker({super.key, required this.draft, this.parent, this.ancestors = const [], this.title = 'Locations', this.countRooms});
  final ProjectDraft draft;

  /// Counts the rooms the draft covers, for the live total at the top.
  final Future<int> Function()? countRooms;
  final Node? parent;
  final List<Node> ancestors;
  final String title;
  @override
  ConsumerState<LocationPicker> createState() => _LocationPickerState();
}

class _LocationPickerState extends ConsumerState<LocationPicker> {
  List<(Node, String, String?, bool)>? _rows; // node, title, subtitle, can drill in

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final db = ref.read(dbProvider);
    final p = widget.parent;
    final rows = <(Node, String, String?, bool)>[];
    if (p == null) {
      for (final s in await (db.select(db.sites)..orderBy([(x) => OrderingTerm(expression: x.name)])).get()) {
        rows.add((('site', s.id), s.name, s.code, true));
      }
    } else if (p.$1 == 'site') {
      for (final b
          in await (db.select(db.buildings)
                ..where((x) => x.siteId.equals(p.$2) & x.retired.equals(false))
                ..orderBy([(x) => OrderingTerm(expression: x.name)]))
              .get()) {
        rows.add((('building', b.id), b.name, b.code, true));
      }
    } else if (p.$1 == 'building') {
      for (final f
          in await (db.select(db.floors)
                ..where((x) => x.buildingId.equals(p.$2))
                ..orderBy([(x) => OrderingTerm(expression: x.code)]))
              .get()) {
        rows.add((('floor', f.id), f.name, null, true));
      }
    } else if (p.$1 == 'floor') {
      final rooms =
          await (db.select(db.rooms)
                ..where((x) => x.floorId.equals(p.$2) & x.retired.equals(false))
                ..orderBy([(x) => OrderingTerm(expression: x.number)]))
              .get();
      final units = {for (final u in await db.select(db.units).get()) u.id: u};
      final unitIds = rooms.map((r) => r.unitId).whereType<String>().toSet().toList()..sort((a, b) => units[a]!.name.compareTo(units[b]!.name));
      for (final u in unitIds) {
        rows.add((('unit', u), units[u]!.name, '${rooms.where((r) => r.unitId == u).length} rooms', true));
      }
      for (final r in rooms.where((r) => r.unitId == null)) {
        rows.add((('room', r.id), '${r.number} · ${r.name}', 'No unit · ${r.roomType ?? ''}', false));
      }
    } else if (p.$1 == 'unit') {
      final floorId = widget.ancestors.lastWhere((a) => a.$1 == 'floor').$2;
      for (final r
          in await (db.select(db.rooms)
                ..where((x) => x.unitId.equals(p.$2) & x.floorId.equals(floorId) & x.retired.equals(false))
                ..orderBy([(x) => OrderingTerm(expression: x.number)]))
              .get()) {
        rows.add((('room', r.id), '${r.number} · ${r.name}', r.roomType, false));
      }
    }
    setState(() => _rows = rows);
    _recount();
  }

  int? _count;
  Future<void> _recount() async {
    final n = await widget.countRooms?.call();
    if (mounted) setState(() => _count = n);
  }

  List<Node> get _chain => [...widget.ancestors, if (widget.parent != null) widget.parent!];

  bool _inherited(List<Node> chain) {
    for (final n in chain.reversed) {
      final v = widget.draft.locations[n];
      if (v != null) return v;
    }
    return false;
  }

  bool _effective(Node n) => widget.draft.locations[n] ?? _inherited(_chain);

  void _toggle(Node n) {
    final next = !_effective(n);
    setState(() {
      if (next == _inherited(_chain)) {
        widget.draft.locations.remove(n);
      } else {
        widget.draft.locations[n] = next;
      }
    });
    _recount();
  }

  @override
  Widget build(BuildContext context) {
    final rows = _rows;
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text(widget.title),
        // Choices are kept as you tick; Done returns to the project setup.
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () => Navigator.of(context).popUntil((r) => r.settings.name != LocationPicker.routeName),
          child: const Text('Done', style: TextStyle(fontWeight: FontWeight.w600)),
        ),
      ),
      child: SafeArea(
        child: rows == null
            ? const Center(child: CupertinoActivityIndicator())
            : ListView(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                    child: Text(
                      'Tick what this project covers, then tap Done.${_count == null ? '' : '  $_count room${_count == 1 ? '' : 's'} selected.'}',
                      style: TextStyle(fontSize: 15, color: CupertinoColors.secondaryLabel.resolveFrom(context)),
                    ),
                  ),
                  CupertinoListSection.insetGrouped(
                    footer: const Text('Tick a level to include everything in it. Untick a part inside it to leave that part out.'),
                    children: [
                      for (final (node, title, sub, drill) in rows)
                        CupertinoListTile(
                          leading: Semantics(
                            checked: _effective(node),
                            label: title,
                            child: GestureDetector(
                              onTap: () => _toggle(node),
                              child: Icon(
                                _effective(node) ? CupertinoIcons.check_mark_circled_solid : CupertinoIcons.circle,
                                color: _effective(node) ? CupertinoColors.activeBlue : CupertinoColors.systemGrey,
                                size: 26,
                              ),
                            ),
                          ),
                          title: Text(title),
                          subtitle: sub == null ? null : Text(sub),
                          trailing: drill ? const CupertinoListTileChevron() : null,
                          onTap: drill
                              ? () async {
                                  await Navigator.of(context).push(
                                    CupertinoPageRoute(
                                      settings: const RouteSettings(name: LocationPicker.routeName),
                                      builder: (_) =>
                                          LocationPicker(draft: widget.draft, parent: node, ancestors: _chain, title: title, countRooms: widget.countRooms),
                                    ),
                                  );
                                  setState(() {});
                                  _recount();
                                }
                              : () => _toggle(node),
                        ),
                    ],
                  ),
                ],
              ),
      ),
    );
  }
}
