import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'features/admin/admin_screen.dart';
import 'features/browse/sidebar.dart';
import 'features/projects/projects_list.dart';
import 'features/survey/floor_screen.dart';
import 'domain/rating_scale.dart';
import 'providers.dart';
import 'ui/colors.dart';
import 'ui/sidebar_toggle.dart';

class FieldSurveyApp extends StatelessWidget {
  const FieldSurveyApp({super.key, required this.home});
  final Widget home;
  @override
  Widget build(BuildContext context) => CupertinoApp(
        title: 'Field Survey',
        debugShowCheckedModeBanner: false,
        theme: const CupertinoThemeData(primaryColor: CupertinoColors.activeBlue),
        home: home,
      );
}

/// iPad/Windows: sidebar + detail (split view). iPhone: navigation stack.
class HomeShell extends ConsumerStatefulWidget {
  const HomeShell({super.key});
  @override
  ConsumerState<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends ConsumerState<HomeShell> {
  String? _floorId;
  String? _projectId;
  var _detailNav = GlobalKey<NavigatorState>(); // replaced on each selection to reset the detail stack
  StreamSubscription<ConditionScale>? _scaleSub;
  StreamSubscription? _permSub;
  StreamSubscription? _roleSub;

  @override
  void initState() {
    super.initState();
    final repo = ref.read(repoProvider);
    repo.seedStarterTemplatesIfEmpty().then((_) {
      if (!mounted) return;
      _scaleSub = repo.watchScale().listen((s) => activeScale.value = s);
    });
    final perms = ref.read(permissionsRepoProvider);
    _roleSub = perms.watchRoles().listen((_) => mounted ? setState(() {}) : null);
    _permSub = perms.watch().listen((_) => mounted ? setState(() {}) : null);
    final db = ref.read(dbProvider);
    db.getValue('ui.sidebarCollapsed').then((v) => sidebarVisible.value = v != 'true');
    sidebarVisible.addListener(_onSidebar);
  }

  @override
  void dispose() {
    _scaleSub?.cancel();
    _permSub?.cancel();
    _roleSub?.cancel();
    sidebarVisible.removeListener(_onSidebar);
    super.dispose();
  }

  void _onSidebar() {
    if (!mounted) return;
    setState(() {});
    ref.read(dbProvider).setValue('ui.sidebarCollapsed', (!sidebarVisible.value).toString());
  }

  void _openAdmin() => Navigator.of(context).push(CupertinoPageRoute(builder: (_) => const AdminScreen()));

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 900;
    if (!wide) {
      return LocationSidebar(
        selectedFloorId: _floorId,
        onAdmin: _openAdmin,
        onFloor: (f) => Navigator.of(context).push(CupertinoPageRoute(builder: (_) => FloorScreen(floorId: f.id))),
        onProject: (p) => Navigator.of(context).push(CupertinoPageRoute(
            builder: (c) => ProjectHome(
                projectId: p.id,
                onFloor: (fid) => Navigator.of(c).push(CupertinoPageRoute(builder: (_) => FloorScreen(floorId: fid, projectId: p.id)))))),
      );
    }
    final showSidebar = sidebarVisible.value;
    return Row(children: [
      AnimatedContainer(
        duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        width: showSidebar ? 300 : 0,
        child: OverflowBox(
          alignment: Alignment.centerRight,
          minWidth: 300,
          maxWidth: 300,
          child: ExcludeSemantics(excluding: !showSidebar, child: LocationSidebar(
          selectedFloorId: _floorId,
          onAdmin: _openAdmin,
          selectedProjectId: _projectId,
          onFloor: (f) {
            setState(() {
              _floorId = f.id;
              _projectId = null;
              _detailNav = GlobalKey<NavigatorState>();
            });
          },
          onProject: (p) {
            setState(() {
              _projectId = p.id;
              _floorId = null;
              _detailNav = GlobalKey<NavigatorState>();
            });
          },
        )),
        ),
      ),
      if (showSidebar) Container(width: 0.5, color: CupertinoColors.separator.resolveFrom(context)),
      Expanded(
        child: Navigator(
          key: _detailNav,
          onGenerateRoute: (_) => CupertinoPageRoute(
            builder: (_) => _projectId != null
                ? ProjectHome(
                    key: ValueKey(_projectId),
                    projectId: _projectId!,
                    onFloor: (fid) => _detailNav.currentState!.push(CupertinoPageRoute(builder: (_) => FloorScreen(floorId: fid, projectId: _projectId))),
                  )
                : _floorId == null
                    ? const _NoFloor()
                    : FloorScreen(key: ValueKey(_floorId), floorId: _floorId!),
          ),
        ),
      ),
    ]);
  }
}

class _NoFloor extends StatelessWidget {
  const _NoFloor();
  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
        navigationBar: const CupertinoNavigationBar(leading: SidebarToggle()),
        child: Center(
          child: Text('Choose a project or a floor to start surveying', style: TextStyle(fontSize: 17, color: CupertinoColors.secondaryLabel.resolveFrom(context))),
        ),
      );
}
