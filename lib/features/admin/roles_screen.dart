import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/permissions_repo.dart';
import '../../domain/session.dart';
import '../../providers.dart';

/// Admin: roles (four built-in plus custom ones) and each role's permission
/// switches. Synced and audited.
class RolesScreen extends ConsumerStatefulWidget {
  const RolesScreen({super.key});
  @override
  ConsumerState<RolesScreen> createState() => _RolesScreenState();
}

class _RolesScreenState extends ConsumerState<RolesScreen> {
  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(permissionsRepoProvider);
    final canEdit = Permissions.can(ref.watch(sessionProvider).role, 'roles.manage');
    final secondary = CupertinoColors.secondaryLabel.resolveFrom(context);
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: const Text('Roles and permissions'),
        trailing: canEdit
            ? CupertinoButton(padding: EdgeInsets.zero, onPressed: () => _newRole(repo), child: const Text('New role'))
            : null,
      ),
      child: SafeArea(
        child: StreamBuilder<List<Role>>(
          stream: repo.watchRoles(),
          builder: (context, _) => StreamBuilder<Map<Role, Set<String>>>(
            stream: repo.watch(),
            builder: (context, snap) {
              final m = snap.data ?? Permissions.current;
              final archived = Role.custom.where((r) => r.archived).toList();
              return ListView(children: [
                for (final role in Role.values)
                  CupertinoListSection.insetGrouped(
                    header: Row(children: [
                      Expanded(child: Text(role.label)),
                      if (role.externalVendor) Text('EXTERNAL VENDOR  ', style: TextStyle(fontSize: 11, color: secondary)),
                      if (!role.builtIn && canEdit)
                        CupertinoButton(
                          padding: EdgeInsets.zero,
                          minimumSize: const Size(44, 30),
                          onPressed: () => _editRole(repo, role),
                          child: const Text('Edit', style: TextStyle(fontSize: 14)),
                        ),
                    ]),
                    footer: Text([
                      if (role.description.isNotEmpty) role.description,
                      if (role == Role.admin) 'The admin can always change permissions, so nobody gets locked out.',
                      if (role.builtIn && role != Role.admin) 'Built-in role.',
                    ].join(' ')),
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
                if (archived.isNotEmpty)
                  CupertinoListSection.insetGrouped(
                    header: const Text('Archived roles'),
                    footer: const Text('Not offered for new users. People who still had the role keep it until moved.'),
                    children: [
                      for (final r in archived)
                        CupertinoListTile(
                          title: Text(r.label),
                          trailing: canEdit
                              ? CupertinoButton(padding: EdgeInsets.zero, onPressed: () => repo.setArchived(r, false), child: const Text('Restore'))
                              : null,
                        ),
                    ],
                  ),
              ]);
            },
          ),
        ),
      ),
    );
  }

  Future<void> _newRole(PermissionsRepo repo) async {
    final name = TextEditingController(), desc = TextEditingController();
    var basedOn = Role.spaceManagementSpecialist;
    var external = false;
    final ok = await showCupertinoDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => CupertinoAlertDialog(
          title: const Text('New role'),
          content: Column(children: [
            const SizedBox(height: 8),
            CupertinoTextField(controller: name, placeholder: 'Role name, e.g. Infection preventionist', autofocus: true),
            const SizedBox(height: 6),
            CupertinoTextField(controller: desc, placeholder: 'Description (optional)', maxLines: 2),
            const SizedBox(height: 10),
            const Text('Start with the permissions of'),
            const SizedBox(height: 4),
            for (final r in Role.values)
              CupertinoButton(
                padding: const EdgeInsets.symmetric(vertical: 4),
                minimumSize: const Size(0, 32),
                onPressed: () => setLocal(() {
                  basedOn = r;
                  external = r.externalVendor;
                }),
                child: Row(children: [
                  Icon(basedOn == r ? CupertinoIcons.check_mark_circled_solid : CupertinoIcons.circle, size: 18),
                  const SizedBox(width: 6),
                  Text(r.label, style: const TextStyle(fontSize: 14)),
                ]),
              ),
            const SizedBox(height: 6),
            Row(children: [
              const Expanded(child: Text('External vendor (own email, assigned buildings only)', style: TextStyle(fontSize: 13))),
              CupertinoSwitch(value: external, onChanged: (v) => setLocal(() => external = v)),
            ]),
          ]),
          actions: [
            CupertinoDialogAction(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
            CupertinoDialogAction(isDefaultAction: true, onPressed: () => Navigator.pop(ctx, true), child: const Text('Create')),
          ],
        ),
      ),
    );
    if (ok != true) return;
    await _guard(() => repo.createRole(label: name.text, basedOn: basedOn, description: desc.text, externalVendor: external));
  }

  Future<void> _editRole(PermissionsRepo repo, Role role) async {
    final name = TextEditingController(text: role.label), desc = TextEditingController(text: role.description);
    var external = role.externalVendor;
    final action = await showCupertinoDialog<String>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => CupertinoAlertDialog(
          title: Text('Edit ${role.label}'),
          content: Column(children: [
            const SizedBox(height: 8),
            CupertinoTextField(controller: name, placeholder: 'Role name'),
            const SizedBox(height: 6),
            CupertinoTextField(controller: desc, placeholder: 'Description', maxLines: 2),
            const SizedBox(height: 6),
            Row(children: [
              const Expanded(child: Text('External vendor', style: TextStyle(fontSize: 13))),
              CupertinoSwitch(value: external, onChanged: (v) => setLocal(() => external = v)),
            ]),
            const SizedBox(height: 6),
            const Text('Archiving hides the role for new users. The server keeps it active while anyone still has it.', style: TextStyle(fontSize: 12)),
          ]),
          actions: [
            CupertinoDialogAction(isDestructiveAction: true, onPressed: () => Navigator.pop(ctx, 'archive'), child: const Text('Archive role')),
            CupertinoDialogAction(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
            CupertinoDialogAction(isDefaultAction: true, onPressed: () => Navigator.pop(ctx, 'save'), child: const Text('Save')),
          ],
        ),
      ),
    );
    if (action == 'save') await _guard(() => repo.updateRole(role, label: name.text, description: desc.text, externalVendor: external));
    if (action == 'archive') await _guard(() => repo.setArchived(role, true));
  }

  Future<void> _guard(Future<void> Function() f) async {
    try {
      await f();
    } catch (e) {
      if (!mounted) return;
      await showCupertinoDialog(
        context: context,
        builder: (c) => CupertinoAlertDialog(
          title: Text('$e'.replaceFirst(RegExp(r'^\w+(Error|Exception)[^:]*: '), '')),
          actions: [CupertinoDialogAction(onPressed: () => Navigator.pop(c), child: const Text('OK'))],
        ),
      );
    }
  }
}
