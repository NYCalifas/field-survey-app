import 'package:cupertino_ui/cupertino_ui.dart';

import '../../ui/sidebar_toggle.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../data/db.dart';
import '../../data/projects.dart';
import '../../providers.dart';
import 'project_setup_screen.dart';

/// Sidebar list of survey projects.
class ProjectsList extends ConsumerWidget {
  const ProjectsList({super.key, required this.selectedId, required this.onProject});
  final String? selectedId;
  final ValueChanged<SurveyProject> onProject;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final svc = ref.watch(projectServiceProvider);
    return StreamBuilder<List<SurveyProject>>(
      stream: svc.watchProjects(),
      builder: (context, snap) {
        final all = snap.data ?? const <SurveyProject>[];
        Widget section(String title, Iterable<SurveyProject> ps) => ps.isEmpty
            ? const SizedBox.shrink()
            : CupertinoListSection.insetGrouped(
                header: Text(title),
                children: [
                  for (final p in ps)
                    CupertinoListTile(
                      backgroundColor: p.id == selectedId ? CupertinoColors.activeBlue.withValues(alpha: .15) : null,
                      leading: const Icon(CupertinoIcons.doc_text_search),
                      title: Text(p.name),
                      subtitle: Text(p.dueDate == null ? _status(p.status) : '${_status(p.status)} · due ${DateFormat.yMMMd().format(p.dueDate!)}'),
                      onTap: () => onProject(p),
                    ),
                ],
              );
        return ListView(
          children: [
            if (svc.canSetUp)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: CupertinoButton.tinted(
                  onPressed: () => Navigator.of(context).push(CupertinoPageRoute(builder: (_) => const ProjectSetupScreen())),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(CupertinoIcons.add),
                      SizedBox(width: 6),
                      Flexible(child: Text('New survey project', overflow: TextOverflow.ellipsis)),
                    ],
                  ),
                ),
              ),
            section('Active', all.where((p) => p.status == 'active')),
            section('Draft', all.where((p) => p.status == 'draft')),
            section('Closed', all.where((p) => p.status == 'closed')),
            if (all.isEmpty)
              Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  svc.canSetUp ? 'No projects yet. Tap "New survey project" above, then follow the steps to choose locations, floor plans, components and team.' : 'No projects assigned to you yet.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: CupertinoColors.secondaryLabel.resolveFrom(context)),
                ),
              ),
          ],
        );
      },
    );
  }

  static String _status(String s) => switch (s) {
    'active' => 'Active',
    'closed' => 'Closed',
    _ => 'Draft',
  };
}

/// A project's home: its floors, progress, and setup.
class ProjectHome extends ConsumerStatefulWidget {
  const ProjectHome({super.key, required this.projectId, required this.onFloor});
  final String projectId;
  final void Function(String floorId) onFloor;
  @override
  ConsumerState<ProjectHome> createState() => _ProjectHomeState();
}

class _ProjectHomeState extends ConsumerState<ProjectHome> {
  ProjectScope? _scope;
  List<(Building, Floor, int)> _floors = const [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final db = ref.read(dbProvider);
    final scope = await ref.read(projectServiceProvider).resolve(widget.projectId);
    final floors = {for (final f in await db.select(db.floors).get()) f.id: f};
    final buildings = {for (final b in await db.select(db.buildings).get()) b.id: b};
    final rooms = await db.select(db.rooms).get();
    final counts = <String, int>{};
    for (final r in rooms.where((r) => scope.roomIds.contains(r.id))) {
      counts[r.floorId] = (counts[r.floorId] ?? 0) + 1;
    }
    final list = [for (final id in scope.floorIds) (buildings[floors[id]!.buildingId]!, floors[id]!, counts[id] ?? 0)]
      ..sort((a, b) => '${a.$1.name}${a.$2.code}'.compareTo('${b.$1.name}${b.$2.code}'));
    setState(() {
      _scope = scope;
      _floors = list;
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = _scope;
    if (s == null) return const CupertinoPageScaffold(child: Center(child: CupertinoActivityIndicator()));
    final p = s.project;
    final canEdit = ref.read(projectServiceProvider).canSetUp;
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        leading: Row(
          mainAxisSize: MainAxisSize.min,
          children: [if (Navigator.of(context).canPop()) const CupertinoNavigationBarBackButton(), const SidebarToggle()],
        ),
        middle: Text(p.name),
        trailing: canEdit
            ? CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: () async {
                  await Navigator.of(context).push(CupertinoPageRoute(builder: (_) => ProjectSetupScreen(projectId: p.id)));
                  await _load();
                },
                child: const Text('Edit setup'),
              )
            : null,
      ),
      child: SafeArea(
        child: ListView(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(p.name, style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w700, letterSpacing: -.5)),
                  Text(
                    '${s.roomIds.length} rooms · ${s.floorIds.length} floors · ${s.components.length} components${p.dueDate == null ? '' : ' · due ${DateFormat.yMMMd().format(p.dueDate!)}'}',
                    style: TextStyle(color: CupertinoColors.secondaryLabel.resolveFrom(context)),
                  ),
                  if (p.description != null) Padding(padding: const EdgeInsets.only(top: 8), child: Text(p.description!)),
                ],
              ),
            ),
            CupertinoListSection.insetGrouped(
              header: const Text('Floors'),
              children: [
                for (final (b, f, n) in _floors)
                  CupertinoListTile(
                    leading: const Icon(CupertinoIcons.square_stack_3d_up),
                    title: Text('${b.name} · ${f.name}'),
                    additionalInfo: Text('$n rooms'),
                    trailing: const CupertinoListTileChevron(),
                    onTap: () => widget.onFloor(f.id),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
