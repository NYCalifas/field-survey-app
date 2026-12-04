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
  const LocationPicker({super.key, required this.draft, this.parent, this.ancestors = const [], this.title = 'Locations'});
  final ProjectDraft draft;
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
      for (final b in await (db.select(db.buildings)..where((x) => x.siteId.equals(p.$2) & x.retired.equals(false))..orderBy([(x) => OrderingTerm(expression: x.name)])).get()) {
        rows.add((('building', b.id), b.name, b.code, true));
      }
    } else if (p.$1 == 'building') {
      for (final f in await (db.select(db.floors)..where((x) => x.buildingId.equals(p.$2))..orderBy([(x) => OrderingTerm(expression: x.code)])).get()) {
        rows.add((('floor', f.id), f.name, null, true));
      }
    } else if (p.$1 == 'floor') {
      final rooms = await (db.select(db.rooms)..where((x) => x.floorId.equals(p.$2) & x.retired.equals(false))..orderBy([(x) => OrderingTerm(expression: x.number)])).get();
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
      for (final r in await (db.select(db.rooms)..where((x) => x.unitId.equals(p.$2) & x.floorId.equals(floorId) & x.retired.equals(false))..orderBy([(x) => OrderingTerm(expression: x.number)])).get()) {
        rows.add((('room', r.id), '${r.number} · ${r.name}', r.roomType, false));
      }
    }
    setState(() => _rows = rows);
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
  }

  @override
  Widget build(BuildContext context) {
    final rows = _rows;
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(middle: Text(widget.title)),
      child: SafeArea(
        child: rows == null
            ? const Center(child: CupertinoActivityIndicator())
            : ListView(children: [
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
                            child: Icon(_effective(node) ? CupertinoIcons.check_mark_circled_solid : CupertinoIcons.circle,
                                color: _effective(node) ? CupertinoColors.activeBlue : CupertinoColors.systemGrey, size: 26),
                          ),
                        ),
                        title: Text(title),
                        subtitle: sub == null ? null : Text(sub),
                        trailing: drill ? const CupertinoListTileChevron() : null,
                        onTap: drill
                            ? () async {
                                await Navigator.of(context).push(CupertinoPageRoute(
                                    builder: (_) => LocationPicker(draft: widget.draft, parent: node, ancestors: _chain, title: title)));
                                setState(() {});
                              }
                            : () => _toggle(node),
                      ),
                  ],
                ),
              ]),
      ),
    );
  }
}
