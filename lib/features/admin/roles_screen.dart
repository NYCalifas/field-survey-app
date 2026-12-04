import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/session.dart';
import '../../providers.dart';

/// Admin: switch each permission on or off per role. Synced and audited.
class RolesScreen extends ConsumerWidget {
  const RolesScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(permissionsRepoProvider);
    final canEdit = Permissions.can(ref.watch(sessionProvider).role, 'roles.manage');
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text('Roles and permissions')),
      child: SafeArea(
        child: StreamBuilder<Map<Role, Set<String>>>(
          stream: repo.watch(),
          builder: (context, snap) {
            final m = snap.data ?? Permissions.current;
            return ListView(children: [
              for (final role in Role.values)
                CupertinoListSection.insetGrouped(
                  header: Text(role.label),
                  footer: role == Role.admin ? const Text('The admin can always change permissions, so nobody gets locked out.') : null,
                  children: [
                    for (final e in permissionLabels.entries)
                      CupertinoListTile(
                        title: Text(e.value),
                        trailing: CupertinoSwitch(
                          value: Permissions.can(role, e.key, m),
                          onChanged: !canEdit || (role == Role.admin && e.key == 'roles.manage') ? null : (v) => repo.set(role, e.key, v),
                        ),
                      ),
                  ],
                ),
            ]);
          },
        ),
      ),
    );
  }
}
