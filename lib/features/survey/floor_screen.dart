import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/db.dart';
import '../../data/projects.dart';
import '../../data/repository.dart';
import '../../providers.dart';
import '../../ui/colors.dart';
import '../../ui/location_breadcrumb.dart';
import '../../ui/sidebar_toggle.dart';
import '../../ui/sync_badge.dart';
import '../floor_plan/floor_plan_view.dart';
import '../floor_plan/plan_selection.dart';
import 'bulk_panel.dart';
import 'floor_data.dart';
import 'notes_widgets.dart';
import 'room_screen.dart';

/// The floor screen: plan or list, multi-select, bulk update, undo.
class FloorScreen extends ConsumerStatefulWidget {
  const FloorScreen({super.key, required this.floorId, this.projectId});
  final String floorId;
  final String? projectId; // when set, rooms and components follow the project's scope
  @override
  ConsumerState<FloorScreen> createState() => _FloorScreenState();
}

class _FloorScreenState extends ConsumerState<FloorScreen> {
  FloorData? _data;
  ProjectScope? _scope;
  Map<String, String> _versionIds = const {}; // template id -> template key
  Survey? _survey;
  List<Template> _templates = const [];
  Template? _template;
  List<(TemplateCategory, List<TemplateItem>)> _items = const [];
  List<Observation> _obs = const [];
  StreamSubscription? _obsSub;
  final _sel = PlanSelection();
  var _mode = SelectMode.tap;
  var _showPlan = true;
  final _undo = <ChangeSet>[];
  String? _toast;
  Timer? _toastTimer;
  final _planKey = GlobalKey<FloorPlanViewState>();
  bool _sheetOpen = false;
  /// null = color by the weighted overall; otherwise one item key.
  String? _colorBy;

  @override
  void initState() {
    super.initState();
    activeScale.addListener(_onScale);
    _restoreMode();
    _load();
  }

  /// Tap or Lasso: starts as whichever this user picked last on this device.
  String get _modeKey => 'ui.selectMode.${ref.read(sessionProvider).userId}';

  Future<void> _restoreMode() async {
    final v = await ref.read(dbProvider).getValue(_modeKey);
    final m = SelectMode.values.where((x) => x.name == v).firstOrNull;
    if (m != null && mounted) setState(() => _mode = m);
  }

  void _setMode(SelectMode m) {
    setState(() => _mode = m);
    ref.read(dbProvider).setValue(_modeKey, m.name);
  }

  void _onScale() => setState(() {});

  @override
  void didUpdateWidget(FloorScreen old) {
    super.didUpdateWidget(old);
    if (old.floorId != widget.floorId) _load();
  }

  Future<void> _load() async {
    final db = ref.read(dbProvider), repo = ref.read(repoProvider);
    await repo.seedStarterTemplatesIfEmpty();
    final scope = widget.projectId == null ? null : await ref.read(projectServiceProvider).resolve(widget.projectId!);
    var data = await FloorData.load(db, widget.floorId, onlyRooms: scope?.roomIds);
    final survey = await repo.openOrCreateSurvey(
        scopeLevel: 'floor', scopeId: widget.floorId, projectId: widget.projectId,
        name: '${scope == null ? '' : '${scope.project.name} · '}${data.building.name} · ${data.floor.name}');
    final role = ref.read(sessionProvider).role;
    var templates = await repo.publishedTemplates(includeOptional: scope != null, includeArchived: scope != null);
    if (scope != null) templates = templates.where((t) => scope.visibleTo(t.templateKey, role)).toList();
    final allTemplates = await db.select(db.templates).get();
    await _obsSub?.cancel();
    _obsSub = repo.watchObservations(survey.id).listen((o) => setState(() => _obs = o));
    _sel.clear();
    setState(() {
      _scope = scope;
      _versionIds = {for (final t in allTemplates) t.id: t.templateKey};
      _data = data;
      _survey = survey;
      _templates = templates;
      _showPlan = data.plan != null;
    });
    if (templates.isNotEmpty) await _pickTemplate(templates.first);
  }

  Future<void> _pickTemplate(Template t) async {
    var items = await ref.read(repoProvider).templateItems(t.id);
    final scope = _scope;
    if (scope != null) {
      items = [
        for (final (c, its) in items)
          if (its.any((i) => scope.includesItem(t.templateKey, i.itemKey))) (c, its.where((i) => scope.includesItem(t.templateKey, i.itemKey)).toList()),
      ];
    }
    setState(() {
      _template = t;
      _items = items;
      _colorBy = null;
    });
  }

  @override
  void dispose() {
    activeScale.removeListener(_onScale);
    _obsSub?.cancel();
    _toastTimer?.cancel();
    super.dispose();
  }

  List<String> get _itemKeys => [for (final (_, items) in _items) for (final i in items) i.itemKey];
  Map<String, double> get _weights => {for (final (_, items) in _items) for (final i in items) i.itemKey: i.weight};
  ObservationIndex get _index => ObservationIndex(
      _obs, _template?.id ?? '', {for (final e in _versionIds.entries) if (e.value == _template?.templateKey) e.key});
  List<Room> get _selectedRooms => [for (final id in _sel.ids) if (_data!.bySource[id] != null) _data!.bySource[id]!];
  bool get _locked => _survey?.status == 'approved' || _survey?.status == 'locked';

  void _flash(String t) {
    _toastTimer?.cancel();
    setState(() => _toast = t);
    _toastTimer = Timer(const Duration(seconds: 6), () => mounted ? setState(() => _toast = null) : null);
  }

  Future<void> _apply(Map<String, ObservationPatch> patches, String note) async {
    final rooms = _selectedRooms;
    final roomIds = [for (final r in rooms) r.id];
    if (note.isNotEmpty) {
      final notes = ref.read(notesRepoProvider);
      if (!await ensureAuthorName(context, notes)) return;
      await notes.add(surveyId: _survey!.id, roomIds: roomIds, body: note);
    }
    if (patches.isNotEmpty) {
      _undo.add(await ref.read(repoProvider).bulkUpdate(
          surveyId: _survey!.id, templateId: _template!.id, roomIds: roomIds, patchesByItem: patches));
    }
    _flash('Applied to ${rooms.length} room${rooms.length == 1 ? '' : 's'}');
  }

  Future<void> _undoLast() async {
    if (_undo.isEmpty) return;
    await ref.read(repoProvider).undo(_undo.removeLast());
    _flash('Undone');
  }

  void _selectWhere(bool Function(Room) test, String label) {
    final ids = [for (final r in _data!.rooms) if (test(r)) r.sourceRoomId];
    setState(() => _sel.selectAll(ids));
    _flash('Added ${ids.length} $label');
  }

  @override
  Widget build(BuildContext context) {
    final data = _data;
    if (data == null) return const CupertinoPageScaffold(child: Center(child: CupertinoActivityIndicator()));
    final wide = MediaQuery.sizeOf(context).width >= 900;
    final index = _index;
    final keys = _itemKeys, weights = _weights, colorBy = _colorBy;
    final rated = data.rooms.where((r) => (index.status(r.id, keys) ?? -1) >= 0).length;
    int? colorOf(String roomId) => index.status(roomId, keys, weights: weights, onlyItem: colorBy);
    final colorByName = colorBy == null ? null : [for (final (_, its) in _items) ...its].where((i) => i.itemKey == colorBy).firstOrNull?.name;

    final panel = BulkPanel(
      rooms: _selectedRooms,
      items: _items,
      index: index,
      weights: weights,
      surveyId: _survey?.id,
      colorBy: colorBy,
      onColorBy: (k) => setState(() => _colorBy = k),
      locked: _locked,
      onApply: _apply,
      onRemove: (r) => setState(() => _sel.ids.remove(r.sourceRoomId)),
      onOpenRoom: _openRoom,
      onDone: () => setState(() {
        _sel.clear();
        _sheetOpen = false;
      }),
    );

    final body = _showPlan && data.plan != null
        ? Stack(children: [
            Positioned.fill(
              child: FloorPlanView(
                key: _planKey,
                plan: data.plan!,
                activeRoomIds: data.bySource.keys.toSet(),
                status: (id) => colorOf(data.bySource[id]!.id),
                flagged: colorBy == null ? (id) => index.hasCritical(data.bySource[id]!.id, keys) : null,
                selected: _sel.ids,
                mode: _mode,
                labelOf: (id) => data.bySource[id]?.number ?? '',
                onTapRoom: (id) => setState(() {
                  _sel.toggle(id);
                  _sheetOpen = _sel.ids.isNotEmpty;
                }),
                onLasso: (poly) {
                  final n = _sel.addLasso(poly, data.plan!.rooms.where((r) => data.bySource.containsKey(r.sourceRoomId)));
                  setState(() => _sheetOpen = _sel.ids.isNotEmpty);
                  _flash(n == 0 ? 'No rooms inside lasso' : 'Added $n room${n == 1 ? '' : 's'}');
                },
              ),
            ),
            Positioned(left: 12, bottom: 12, child: _Legend(caption: colorByName == null ? 'Color: ${_template?.name ?? ''}, weighted overall' : 'Color: $colorByName only', showFlag: colorBy == null)),
            Positioned(
              right: 12,
              bottom: 12,
              child: _ZoomButtons(
                onIn: () => _planKey.currentState?.zoomBy(1.5),
                onOut: () => _planKey.currentState?.zoomBy(1 / 1.5),
                onFit: () => _planKey.currentState?.fit(),
              ),
            ),
          ])
        : _RoomList(
            data: data,
            status: colorOf,
            selected: _sel.ids,
            onToggle: (r) => setState(() => _sel.toggle(r.sourceRoomId)),
            onOpen: _openRoom,
          );

    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        leading: Row(mainAxisSize: MainAxisSize.min, children: [
          if (Navigator.of(context).canPop()) const CupertinoNavigationBarBackButton(),
          const SidebarToggle(),
        ]),
        middle: LocationBreadcrumb(site: data.site.name, building: data.building.name, floor: data.floor.name, project: _scope?.project.name),
        trailing: Row(mainAxisSize: MainAxisSize.min, children: [
          Text('$rated of ${data.rooms.length} rated  ', style: TextStyle(fontSize: 13, color: CupertinoColors.secondaryLabel.resolveFrom(context))),
          const ConnectionBadge(),
        ]),
      ),
      child: SafeArea(
        child: Column(children: [
          _Toolbar(
            hasPlan: data.plan != null,
            showPlan: _showPlan,
            onView: (p) => setState(() => _showPlan = p),
            mode: _mode,
            onMode: _setMode,
            templates: _templates,
            template: _template,
            onTemplate: _pickTemplate,
            roomTypes: _counts(data.rooms.map((r) => r.roomType ?? 'Unknown')),
            units: _counts(data.rooms.map((r) => data.units[r.unitId]?.name ?? 'No unit')),
            onType: (t) => _selectWhere((r) => (r.roomType ?? 'Unknown') == t, t.toLowerCase()),
            onUnit: (u) => _selectWhere((r) => (data.units[r.unitId]?.name ?? 'No unit') == u, 'rooms in $u'),
            onClear: () => setState(() => _sel.clear()),
          ),
          Expanded(
            child: Stack(children: [
              Row(children: [
                Expanded(child: body),
                if (wide) ...[
                  Container(width: 0.5, color: CupertinoColors.separator.resolveFrom(context)),
                  SizedBox(width: 360, child: ColoredBox(color: CupertinoColors.systemBackground.resolveFrom(context), child: panel)),
                ],
              ]),
              if (!wide && _sel.ids.isNotEmpty)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  height: _sheetOpen ? MediaQuery.sizeOf(context).height * .6 : 64,
                  child: _Sheet(open: _sheetOpen, count: _sel.ids.length, onToggle: () => setState(() => _sheetOpen = !_sheetOpen), child: panel),
                ),
              if (_toast != null)
                Positioned(
                  left: 0,
                  right: wide ? 360 : 0,
                  bottom: 72,
                  child: Center(child: _Toast(text: _toast!, onUndo: _undo.isEmpty ? null : _undoLast)),
                ),
            ]),
          ),
        ]),
      ),
    );
  }

  void _openRoom(Room r) {
    Navigator.of(context).push(CupertinoPageRoute(builder: (_) => RoomScreen(roomId: r.id, surveyId: _survey!.id, projectId: widget.projectId)));
  }

  static List<(String, int)> _counts(Iterable<String> xs) {
    final m = <String, int>{};
    for (final x in xs) {
      m[x] = (m[x] ?? 0) + 1;
    }
    return m.entries.map((e) => (e.key, e.value)).toList()..sort((a, b) => b.$2.compareTo(a.$2));
  }
}

class _Toolbar extends StatelessWidget {
  const _Toolbar({required this.hasPlan, required this.showPlan, required this.onView, required this.mode, required this.onMode,
      required this.templates, required this.template, required this.onTemplate, required this.roomTypes, required this.units,
      required this.onType, required this.onUnit, required this.onClear});
  final bool hasPlan, showPlan;
  final ValueChanged<bool> onView;
  final SelectMode mode;
  final ValueChanged<SelectMode> onMode;
  final List<Template> templates;
  final Template? template;
  final ValueChanged<Template> onTemplate;
  final List<(String, int)> roomTypes, units;
  final ValueChanged<String> onType, onUnit;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Wrap(spacing: 10, runSpacing: 8, crossAxisAlignment: WrapCrossAlignment.center, children: [
        if (hasPlan)
          CupertinoSlidingSegmentedControl<bool>(
            groupValue: showPlan,
            children: const {true: Text('Plan'), false: Text('List')},
            onValueChanged: (v) => onView(v ?? true),
          ),
        if (hasPlan && showPlan)
          CupertinoSlidingSegmentedControl<SelectMode>(
            groupValue: mode,
            children: const {SelectMode.tap: Text('Tap'), SelectMode.lasso: Text('Lasso')},
            onValueChanged: (v) => onMode(v ?? SelectMode.tap),
          ),
        _MenuButton(label: 'Select all of Room Type', icon: CupertinoIcons.square_grid_2x2, options: roomTypes, onPick: onType),
        _MenuButton(label: 'Select all of Unit', icon: CupertinoIcons.rectangle_3_offgrid, options: units, onPick: onUnit),
        CupertinoButton(padding: const EdgeInsets.symmetric(horizontal: 8), minimumSize: const Size(44, 36), onPressed: onClear, child: const Text('Clear Selection')),
        if (templates.isNotEmpty)
          CupertinoSlidingSegmentedControl<String>(
            groupValue: template?.id,
            children: {for (final t in templates) t.id: Text(t.discipline)},
            onValueChanged: (id) => onTemplate(templates.firstWhere((t) => t.id == id)),
          ),
      ]),
    );
  }
}

class _MenuButton extends StatelessWidget {
  const _MenuButton({required this.label, required this.icon, required this.options, required this.onPick});
  final String label;
  final IconData icon;
  final List<(String, int)> options;
  final ValueChanged<String> onPick;
  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      minimumSize: const Size(44, 36),
      onPressed: () => showCupertinoModalPopup<void>(
        context: context,
        builder: (c) => CupertinoActionSheet(
          title: Text(label),
          actions: [
            for (final (name, n) in options.take(40))
              CupertinoActionSheetAction(
                onPressed: () {
                  Navigator.pop(c);
                  onPick(name);
                },
                child: Text('$name ($n)'),
              ),
          ],
          cancelButton: CupertinoActionSheetAction(onPressed: () => Navigator.pop(c), child: const Text('Cancel')),
        ),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [Icon(icon, size: 18), const SizedBox(width: 4), Text(label)]),
    );
  }
}

class _RoomList extends StatelessWidget {
  const _RoomList({required this.data, required this.status, required this.selected, required this.onToggle, required this.onOpen});
  final FloorData data;
  final int? Function(String roomId) status;
  final Set<int> selected;
  final ValueChanged<Room> onToggle, onOpen;
  @override
  Widget build(BuildContext context) {
    final groups = <String, List<Room>>{};
    for (final r in data.rooms) {
      (groups[data.units[r.unitId]?.name ?? 'No unit'] ??= []).add(r);
    }
    final names = groups.keys.toList()..sort((a, b) => a == 'No unit' ? 1 : b == 'No unit' ? -1 : a.compareTo(b));
    return ListView(children: [
      for (final u in names)
        CupertinoListSection.insetGrouped(
          header: Text(u),
          children: [
            for (final r in groups[u]!)
              CupertinoListTile(
                leading: GestureDetector(
                  onTap: () => onToggle(r),
                  child: Icon(selected.contains(r.sourceRoomId) ? CupertinoIcons.check_mark_circled_solid : CupertinoIcons.circle,
                      color: selected.contains(r.sourceRoomId) ? CupertinoColors.activeBlue : CupertinoColors.systemGrey, semanticLabel: 'Select ${r.number}'),
                ),
                title: Text('${r.number} · ${r.name}'),
                subtitle: Text(r.roomType ?? ''),
                additionalInfo: _StatusChip(status: status(r.id)),
                trailing: const CupertinoListTileChevron(),
                onTap: () => onOpen(r),
              ),
          ],
        ),
    ]);
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});
  final int? status;
  @override
  Widget build(BuildContext context) {
    final label = status == null ? 'Not surveyed' : status == -1 ? 'In progress' : ratingLabel(status);
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Container(width: 10, height: 10, decoration: BoxDecoration(shape: BoxShape.circle, color: status == null || status! < 0 ? null : ratingColor(status), border: Border.all(color: CupertinoColors.systemGrey, width: status == null || status! < 0 ? 1.5 : 0))),
      const SizedBox(width: 6),
      Text(label, style: const TextStyle(fontSize: 13)),
    ]);
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.caption, required this.showFlag});
  final String caption;
  final bool showFlag;
  @override
  Widget build(BuildContext context) {
    Widget dot(Color? c, {bool ring = false}) => Container(
        width: 12, height: 12, decoration: BoxDecoration(shape: BoxShape.circle, color: ring ? null : c, border: ring ? Border.all(color: CupertinoColors.systemGrey, width: 1.5) : null));
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(color: CupertinoColors.systemBackground.resolveFrom(context), borderRadius: BorderRadius.circular(12), boxShadow: const [BoxShadow(blurRadius: 12, color: Color(0x22000000))]),
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(caption, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
        const SizedBox(height: 4),
        Wrap(spacing: 10, runSpacing: 4, children: [
        for (final v in [5, 4, 3, 2, 1]) Row(mainAxisSize: MainAxisSize.min, children: [dot(ratingColor(v)), const SizedBox(width: 4), Text('$v ${ratingLabel(v)}', style: const TextStyle(fontSize: 12))]),
        if (showFlag)
          Row(mainAxisSize: MainAxisSize.min, children: [
            Container(width: 12, height: 12, alignment: Alignment.center, decoration: BoxDecoration(shape: BoxShape.circle, color: ratingColor(1)),
                child: Text('!', style: TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: onRating(1)))),
            const SizedBox(width: 4),
            const Text('Has a Critical item', style: TextStyle(fontSize: 12)),
          ]),
        Row(mainAxisSize: MainAxisSize.min, children: [dot(null, ring: true), const SizedBox(width: 4), const Text('Not surveyed', style: TextStyle(fontSize: 12))]),
      ]),
      ]),
    );
  }
}

class _ZoomButtons extends StatelessWidget {
  const _ZoomButtons({required this.onIn, required this.onOut, required this.onFit});
  final VoidCallback onIn, onOut, onFit;
  @override
  Widget build(BuildContext context) => Container(
        decoration: BoxDecoration(color: CupertinoColors.systemBackground.resolveFrom(context), borderRadius: BorderRadius.circular(12), boxShadow: const [BoxShadow(blurRadius: 12, color: Color(0x22000000))]),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          CupertinoButton(onPressed: onIn, child: const Icon(CupertinoIcons.plus, semanticLabel: 'Zoom in')),
          CupertinoButton(onPressed: onOut, child: const Icon(CupertinoIcons.minus, semanticLabel: 'Zoom out')),
          CupertinoButton(onPressed: onFit, child: const Text('Fit', style: TextStyle(fontSize: 13))),
        ]),
      );
}

class _Sheet extends StatelessWidget {
  const _Sheet({required this.open, required this.count, required this.onToggle, required this.child});
  final bool open;
  final int count;
  final VoidCallback onToggle;
  final Widget child;
  @override
  Widget build(BuildContext context) => Container(
        decoration: BoxDecoration(
            color: CupertinoColors.systemBackground.resolveFrom(context),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            boxShadow: const [BoxShadow(blurRadius: 28, color: Color(0x33000000))]),
        child: Column(children: [
          GestureDetector(
            onTap: onToggle,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(children: [
                Container(width: 40, height: 5, decoration: BoxDecoration(color: CupertinoColors.systemGrey3, borderRadius: BorderRadius.circular(3))),
                if (!open) Padding(padding: const EdgeInsets.only(top: 8), child: Text('$count selected · tap to update', style: const TextStyle(fontWeight: FontWeight.w600))),
              ]),
            ),
          ),
          if (open) Expanded(child: child),
        ]),
      );
}

class _Toast extends StatelessWidget {
  const _Toast({required this.text, this.onUndo});
  final String text;
  final VoidCallback? onUndo;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.fromLTRB(16, 4, 4, 4),
        decoration: BoxDecoration(color: const Color(0xF21C1C1E), borderRadius: BorderRadius.circular(14)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Text(text, style: const TextStyle(color: CupertinoColors.white)),
          if (onUndo != null) CupertinoButton(onPressed: onUndo, child: const Text('Undo', style: TextStyle(color: Color(0xFF64D2FF)))),
          if (onUndo == null) const SizedBox(width: 12, height: 44),
        ]),
      );
}
