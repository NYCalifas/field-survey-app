import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'features/admin/admin_screen.dart';
import 'features/browse/sidebar.dart';
import 'features/survey/floor_screen.dart';
import 'domain/rating_scale.dart';
import 'providers.dart';
import 'ui/colors.dart';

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
  final _detailNav = GlobalKey<NavigatorState>();
  StreamSubscription<ConditionScale>? _scaleSub;

  @override
  void initState() {
    super.initState();
    final repo = ref.read(repoProvider);
    repo.seedStarterTemplatesIfEmpty().then((_) {
      if (!mounted) return;
      _scaleSub = repo.watchScale().listen((s) => activeScale.value = s);
    });
  }

  @override
  void dispose() {
    _scaleSub?.cancel();
    super.dispose();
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
      );
    }
    return Row(children: [
      SizedBox(
        width: 300,
        child: LocationSidebar(
          selectedFloorId: _floorId,
          onAdmin: _openAdmin,
          onFloor: (f) {
            setState(() => _floorId = f.id);
            _detailNav.currentState?.popUntil((r) => r.isFirst);
          },
        ),
      ),
      Container(width: 0.5, color: CupertinoColors.separator.resolveFrom(context)),
      Expanded(
        child: Navigator(
          key: _detailNav,
          onGenerateRoute: (_) => CupertinoPageRoute(
            builder: (_) => _floorId == null ? const _NoFloor() : FloorScreen(key: ValueKey(_floorId), floorId: _floorId!),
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
        child: Center(
          child: Text('Choose a floor to start surveying', style: TextStyle(fontSize: 17, color: CupertinoColors.secondaryLabel.resolveFrom(context))),
        ),
      );
}
