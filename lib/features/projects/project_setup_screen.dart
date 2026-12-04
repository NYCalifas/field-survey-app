import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../data/db.dart';
import '../../data/projects.dart';
import '../../domain/session.dart';
import '../../providers.dart';
import 'location_picker.dart';

/// Set up or edit a survey project: details, locations, floor plans,
/// components to assess, and team.
class ProjectSetupScreen extends ConsumerStatefulWidget {
  const ProjectSetupScreen({super.key, this.projectId});
  final String? projectId;
  @override
  ConsumerState<ProjectSetupScreen> createState() => _ProjectSetupScreenState();
}

class _ProjectSetupScreenState extends ConsumerState<ProjectSetupScreen> {
  ProjectDraft? _d;
  final _name = TextEditingController();
  final _desc = TextEditingController();
  List<(Template, List<(TemplateCategory, List<TemplateItem>)>)> _templates = const [];
  List<FloorPlan> _plans = const [];
  bool _saving = false;
  final _expanded = <String>{};

  @override
  void initState() {
    super.initState();
    _name.addListener(_onName);
    _load();
  }

  // Keeps the step guide check marks current while typing the name.
  void _onName() => setState(() {});

  Future<void> _load() async {
    final svc = ref.read(projectServiceProvider), repo = ref.read(repoProvider);
    await repo.seedStarterTemplatesIfEmpty();
    final d = widget.projectId == null
        ? ProjectDraft(name: '', startDate: DateTime.now(), components: {'arch': null}, requiredTemplates: {'arch'})
        : await svc.loadDraft(widget.projectId!);
    final ts = await repo.publishedTemplates(includeOptional: true);
    final templates = [for (final t in ts) (t, await repo.templateItems(t.id))];
    _name.text = d.name;
    _desc.text = d.description ?? '';
    setState(() {
      _d = d;
      _templates = templates;
    });
    await _refreshScope();
  }

  /// Recount rooms and offer the plans that cover the chosen floors.
  Future<void> _refreshScope() async {
    final d = _d!;
    final svc = ref.read(projectServiceProvider);
    // Resolve against a temporary in-memory view of the draft.
    final floors = <String>{};
    final rooms = await ref.read(dbProvider).select(ref.read(dbProvider).rooms).get();
    final scopeRooms = await _resolveDraft(d, rooms);
    for (final r in scopeRooms) {
      floors.add(r.floorId);
    }
    final plans = await svc.plansFor(floors);
    if (d.id == null || d.planIds.isEmpty) d.planIds.addAll(plans.map((p) => p.id));
    d.planIds.removeWhere((id) => !plans.any((p) => p.id == id));
    setState(() {
      _plans = plans;
      _roomCount = scopeRooms.length;
      _floorCount = floors.length;
    });
  }

  int _roomCount = 0, _floorCount = 0;

  Future<List<Room>> _resolveDraft(ProjectDraft d, List<Room> rooms) async {
    final db = ref.read(dbProvider);
    final buildings = {for (final b in await db.select(db.buildings).get()) b.id: b};
    final floors = {for (final f in await db.select(db.floors).get()) f.id: f};
    return rooms.where((r) {
      if (r.retired) return false;
      final f = floors[r.floorId];
      final b = f == null ? null : buildings[f.buildingId];
      if (f == null || b == null) return false;
      final chain = [('site', b.siteId), ('building', b.id), ('floor', f.id), if (r.unitId != null) ('unit', r.unitId!), ('room', r.id)];
      return chain.any((k) => d.locations[k] == true) && !chain.any((k) => d.locations[k] == false);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final d = _d;
    if (d == null) return const CupertinoPageScaffold(child: Center(child: CupertinoActivityIndicator()));
    final secondary = CupertinoColors.secondaryLabel.resolveFrom(context);
    final itemCount = _templates.fold<int>(0, (n, t) {
      if (!d.components.containsKey(t.$1.templateKey)) return n;
      final sel = d.components[t.$1.templateKey];
      return n + (sel?.length ?? t.$2.fold<int>(0, (m, c) => m + c.$2.length));
    });
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text(widget.projectId == null ? 'New survey project' : 'Edit project'),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: _saving ? null : _save,
          child: const Text('Save', style: TextStyle(fontWeight: FontWeight.w600)),
        ),
      ),
      child: SafeArea(
        child: ListView(
          children: [
            _Guide(
              steps: [
                ('Name the project and set Status to Active', _name.text.trim().isNotEmpty && d.status == 'active'),
                ('Choose locations, then tap Done', _roomCount > 0),
                ('Check the floor plans (added automatically)', _plans.isNotEmpty && d.planIds.isNotEmpty),
                ('Turn on the components to assess', d.components.isNotEmpty),
                ('Add your team (optional)', d.members.isNotEmpty),
                ('Tap Save, then open the project from Projects › Active', false),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Text(
                '$_roomCount rooms on $_floorCount floor${_floorCount == 1 ? '' : 's'} · $itemCount components per room · ${d.members.length} team member${d.members.length == 1 ? '' : 's'}',
                style: TextStyle(color: secondary),
              ),
            ),
            CupertinoListSection.insetGrouped(
              header: _header('1. Details', _name.text.trim().isNotEmpty),
              children: [
                CupertinoTextFormFieldRow(controller: _name, prefix: const Text('Name'), placeholder: 'e.g. YSC 1st Floor FCA 2027'),
                CupertinoTextFormFieldRow(
                  controller: _desc,
                  prefix: const Text('Notes'),
                  placeholder: 'Purpose, scope, instructions',
                  maxLines: 3,
                  minLines: 1,
                ),
                CupertinoListTile(
                  title: const Text('Status'),
                  trailing: CupertinoSlidingSegmentedControl<String>(
                    groupValue: d.status,
                    children: const {'draft': Text('Draft'), 'active': Text('Active'), 'closed': Text('Closed')},
                    onValueChanged: (v) => setState(() => d.status = v ?? d.status),
                  ),
                ),
                _dateRow('Start', d.startDate, (v) => d.startDate = v),
                _dateRow('Due', d.dueDate, (v) => d.dueDate = v),
              ],
            ),
            CupertinoListSection.insetGrouped(
              header: _header('2. Locations', _roomCount > 0),
              footer: const Text('Pick sites, buildings, floors, units or rooms. Everything below a ticked level is included.'),
              children: [
                CupertinoListTile(
                  leading: const Icon(CupertinoIcons.building_2_fill),
                  title: Text(_roomCount == 0 ? 'Choose locations' : '$_roomCount rooms selected'),
                  subtitle: Text('${d.locations.values.where((v) => v).length} included, ${d.locations.values.where((v) => !v).length} left out'),
                  trailing: const CupertinoListTileChevron(),
                  onTap: () async {
                    await Navigator.of(context).push(
                      CupertinoPageRoute(
                        settings: const RouteSettings(name: LocationPicker.routeName),
                        builder: (_) => LocationPicker(
                          draft: d,
                          countRooms: () async => (await _resolveDraft(d, await ref.read(dbProvider).select(ref.read(dbProvider).rooms).get())).length,
                        ),
                      ),
                    );
                    await _refreshScope();
                  },
                ),
              ],
            ),
            CupertinoListSection.insetGrouped(
              header: _header('3. Floor plans', d.planIds.isNotEmpty),
              footer: Text(
                _plans.isEmpty
                    ? 'No imported plans cover these floors yet. Surveyors use the room list until one is added.'
                    : 'Plans covering the chosen floors are added automatically.',
              ),
              children: [
                for (final p in _plans)
                  CupertinoListTile(
                    leading: const Icon(CupertinoIcons.map),
                    title: Text(p.name),
                    subtitle: Text('${p.source == 'ifc' ? 'IFC room outlines' : 'DXF room tags'} · version ${p.version}'),
                    trailing: CupertinoSwitch(
                      value: d.planIds.contains(p.id),
                      onChanged: (v) => setState(() => v ? d.planIds.add(p.id) : d.planIds.remove(p.id)),
                    ),
                  ),
                if (_plans.isEmpty) const CupertinoListTile(title: Text('None')),
              ],
            ),
            CupertinoListSection.insetGrouped(
              header: _header('4. Components to assess', d.components.isNotEmpty),
              footer: const Text(
                'Turn on a template, then expand it to choose only some items. Required templates must be finished before a room counts as done.',
              ),
              children: [for (final (t, cats) in _templates) ..._templateRows(d, t, cats)],
            ),
            CupertinoListSection.insetGrouped(
              header: _header('5. Team', d.members.isNotEmpty),
              footer: const Text('Consultants only see this project\'s locations. Accounts are still created by the admin.'),
              children: [
                for (var i = 0; i < d.members.length; i++)
                  CupertinoListTile(
                    leading: const Icon(CupertinoIcons.person_crop_circle),
                    title: Text(d.members[i].$1),
                    subtitle: Text(_roleLabel(d.members[i].$2)),
                    trailing: CupertinoButton(
                      padding: EdgeInsets.zero,
                      onPressed: () => setState(() => d.members.removeAt(i)),
                      child: const Icon(CupertinoIcons.minus_circle, color: CupertinoColors.systemRed, semanticLabel: 'Remove'),
                    ),
                  ),
                CupertinoListTile(leading: const Icon(CupertinoIcons.person_add), title: const Text('Add person'), onTap: _addMember),
              ],
            ),
            if (widget.projectId != null)
              CupertinoListSection.insetGrouped(
                children: [
                  CupertinoListTile(
                    leading: const Icon(CupertinoIcons.doc_on_doc),
                    title: const Text('Copy for the next survey cycle'),
                    subtitle: const Text('Same scope and team, new Draft project, no results'),
                    onTap: _copy,
                  ),
                ],
              ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  List<Widget> _templateRows(ProjectDraft d, Template t, List<(TemplateCategory, List<TemplateItem>)> cats) {
    final on = d.components.containsKey(t.templateKey);
    final items = [for (final c in cats) ...c.$2];
    final chosen = d.components[t.templateKey];
    final open = _expanded.contains(t.templateKey);
    return [
      CupertinoListTile(
        title: Text(t.name),
        subtitle: Text(
          !on
              ? 'Not assessed'
              : '${chosen?.length ?? items.length} of ${items.length} items${d.requiredTemplates.contains(t.templateKey) ? ' · required' : ' · optional'}${t.optionalPack ? ' · optional pack' : ''}',
        ),
        leading: GestureDetector(
          onTap: on ? () => setState(() => open ? _expanded.remove(t.templateKey) : _expanded.add(t.templateKey)) : null,
          child: Icon(open ? CupertinoIcons.chevron_down : CupertinoIcons.chevron_right, size: 18, color: on ? null : CupertinoColors.systemGrey3),
        ),
        trailing: CupertinoSwitch(
          value: on,
          onChanged: (v) => setState(() {
            if (v) {
              d.components[t.templateKey] = null;
              d.requiredTemplates.add(t.templateKey);
            } else {
              d.components.remove(t.templateKey);
              d.requiredTemplates.remove(t.templateKey);
              _expanded.remove(t.templateKey);
            }
          }),
        ),
      ),
      if (on && open) ...[
        CupertinoListTile(
          padding: const EdgeInsetsDirectional.only(start: 48, end: 14, top: 6, bottom: 6),
          title: const Text('Required'),
          trailing: CupertinoSwitch(
            value: d.requiredTemplates.contains(t.templateKey),
            onChanged: (v) => setState(() => v ? d.requiredTemplates.add(t.templateKey) : d.requiredTemplates.remove(t.templateKey)),
          ),
        ),
        _visibilityRow(d, t),
        for (final (cat, its) in cats)
          for (final it in its)
            CupertinoListTile(
              padding: const EdgeInsetsDirectional.only(start: 48, end: 14, top: 6, bottom: 6),
              title: Text(it.name),
              subtitle: Text('${cat.name}${it.uniformat == null ? '' : ' · ${it.uniformat}'}'),
              trailing: CupertinoCheckbox(
                value: chosen == null || chosen.contains(it.itemKey),
                onChanged: (v) => setState(() {
                  final set = chosen ?? items.map((i) => i.itemKey).toSet();
                  v == true ? set.add(it.itemKey) : set.remove(it.itemKey);
                  d.components[t.templateKey] = set.length == items.length ? null : set;
                }),
              ),
            ),
      ],
    ];
  }

  /// Which roles see this component. Editable only with project.componentVisibility.
  Widget _visibilityRow(ProjectDraft d, Template t) {
    final canEdit = Permissions.can(ref.read(sessionProvider).role, 'project.componentVisibility');
    final vis = d.visibility[t.templateKey];
    final roles = Role.values.where((r) => r != Role.admin).toList();
    bool sees(Role r) => vis == null || vis.contains(r.code);
    return Padding(
      padding: const EdgeInsets.fromLTRB(48, 6, 14, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            vis == null ? 'Visible to every role' : 'Visible to ${roles.where(sees).map((r) => r.label).join(', ')}${vis.isEmpty ? 'admins only' : ''}',
            style: TextStyle(fontSize: 13, color: CupertinoColors.secondaryLabel.resolveFrom(context)),
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final r in roles)
                Semantics(
                  button: true,
                  selected: sees(r),
                  label: '${r.label} sees ${t.name}',
                  child: GestureDetector(
                    onTap: !canEdit
                        ? null
                        : () => setState(() {
                            final set = vis == null ? roles.map((x) => x.code).toSet() : {...vis};
                            sees(r) ? set.remove(r.code) : set.add(r.code);
                            if (set.length == roles.length) {
                              d.visibility.remove(t.templateKey);
                            } else {
                              d.visibility[t.templateKey] = set;
                            }
                          }),
                    child: Container(
                      constraints: const BoxConstraints(minHeight: 36),
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: sees(r)
                            ? CupertinoColors.activeBlue.withValues(alpha: canEdit ? 1 : .5)
                            : CupertinoColors.tertiarySystemFill.resolveFrom(context),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(sees(r) ? CupertinoIcons.eye : CupertinoIcons.eye_slash, size: 15, color: sees(r) ? CupertinoColors.white : null),
                          const SizedBox(width: 5),
                          Text(r.label, style: TextStyle(fontSize: 13, color: sees(r) ? CupertinoColors.white : null)),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
          if (!canEdit)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                'Only roles allowed by the admin can change this.',
                style: TextStyle(fontSize: 12, color: CupertinoColors.secondaryLabel.resolveFrom(context)),
              ),
            ),
        ],
      ),
    );
  }

  Widget _dateRow(String label, DateTime? value, ValueChanged<DateTime?> set) => CupertinoListTile(
    title: Text(label),
    additionalInfo: Text(value == null ? 'None' : DateFormat.yMMMd().format(value)),
    trailing: const CupertinoListTileChevron(),
    onTap: () => showCupertinoModalPopup<void>(
      context: context,
      builder: (c) => CupertinoPopupSurface(
        child: SizedBox(
          height: 300,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CupertinoButton(onPressed: () => setState(() => set(null)), child: const Text('Clear')),
                  CupertinoButton(onPressed: () => Navigator.pop(c), child: const Text('Done')),
                ],
              ),
              Expanded(
                child: CupertinoDatePicker(
                  mode: CupertinoDatePickerMode.date,
                  initialDateTime: value ?? DateTime.now(),
                  onDateTimeChanged: (v) => setState(() => set(v)),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );

  static String _roleLabel(String r) => switch (r) {
    'lead' => 'Project lead',
    'consultant' => 'Consultant',
    'reviewer' => 'Reviewer',
    _ => 'Surveyor',
  };

  Future<void> _addMember() async {
    final email = TextEditingController();
    var role = 'surveyor';
    final ok = await showCupertinoDialog<bool>(
      context: context,
      builder: (c) => StatefulBuilder(
        builder: (c, setLocal) => CupertinoAlertDialog(
          title: const Text('Add person'),
          content: Column(
            children: [
              const SizedBox(height: 8),
              CupertinoTextField(controller: email, placeholder: 'Email', keyboardType: TextInputType.emailAddress, autocorrect: false),
              const SizedBox(height: 8),
              CupertinoSlidingSegmentedControl<String>(
                groupValue: role,
                children: const {'lead': Text('Lead'), 'surveyor': Text('Surveyor'), 'consultant': Text('Consultant'), 'reviewer': Text('Reviewer')},
                onValueChanged: (v) => setLocal(() => role = v ?? role),
              ),
            ],
          ),
          actions: [
            CupertinoDialogAction(onPressed: () => Navigator.pop(c, false), child: const Text('Cancel')),
            CupertinoDialogAction(isDefaultAction: true, onPressed: () => Navigator.pop(c, true), child: const Text('Add')),
          ],
        ),
      ),
    );
    final e = email.text.trim();
    if (ok == true && e.contains('@')) setState(() => _d!.members.add((e, role)));
  }

  Future<void> _save() async {
    final d = _d!
      ..name = _name.text
      ..description = _desc.text.trim().isEmpty ? null : _desc.text.trim();
    if (d.name.trim().isEmpty) {
      await _alert('Name the project first');
      return;
    }
    if (_roomCount == 0) {
      await _alert('Choose at least one location');
      return;
    }
    if (d.components.isEmpty) {
      await _alert('Turn on at least one component to assess');
      return;
    }
    setState(() => _saving = true);
    try {
      await ref.read(projectServiceProvider).save(d);
      if (!mounted) return;
      await showCupertinoDialog<void>(
        context: context,
        builder: (c) => CupertinoAlertDialog(
          title: const Text('Project saved'),
          content: Text(
            d.status == 'active'
                ? 'To start surveying, open Projects › Active, tap "${d.name}", then pick a floor.'
                : 'It is saved as ${d.status == 'draft' ? 'a Draft' : 'Closed'}. Set Status to Active when it is ready, so surveyors see it under Projects › Active.',
          ),
          actions: [CupertinoDialogAction(isDefaultAction: true, onPressed: () => Navigator.pop(c), child: const Text('OK'))],
        ),
      );
      if (mounted) Navigator.pop(context);
    } catch (e) {
      await _alert('$e');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _copy() async {
    final id = await ref.read(projectServiceProvider).copy(widget.projectId!);
    if (!mounted) return;
    Navigator.of(context).pushReplacement(CupertinoPageRoute(builder: (_) => ProjectSetupScreen(projectId: id)));
  }

  Future<void> _alert(String msg) => showCupertinoDialog(
    context: context,
    builder: (c) => CupertinoAlertDialog(
      title: Text(msg),
      actions: [CupertinoDialogAction(onPressed: () => Navigator.pop(c), child: const Text('OK'))],
    ),
  );
}

/// Section header with a check mark once the step is filled in.
Widget _header(String text, bool done) => Row(
  children: [
    Text(text),
    if (done) ...[const SizedBox(width: 6), const Icon(CupertinoIcons.check_mark_circled_solid, size: 16, color: CupertinoColors.systemGreen)],
  ],
);

/// "How to set up a project": the steps in order, ticked as they are done.
class _Guide extends StatelessWidget {
  const _Guide({required this.steps});
  final List<(String, bool)> steps;

  @override
  Widget build(BuildContext context) {
    final secondary = CupertinoColors.secondaryLabel.resolveFrom(context);
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: CupertinoColors.activeBlue.withValues(alpha: .08), borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('How to set up a project', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
          const SizedBox(height: 8),
          for (final (i, (text, done)) in steps.indexed)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 24,
                    child: done
                        ? const Icon(CupertinoIcons.check_mark_circled_solid, size: 18, color: CupertinoColors.systemGreen)
                        : Text(
                            '${i + 1}.',
                            style: TextStyle(color: secondary, fontWeight: FontWeight.w600),
                          ),
                  ),
                  Expanded(
                    child: Text(text, style: TextStyle(color: done ? secondary : null)),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
