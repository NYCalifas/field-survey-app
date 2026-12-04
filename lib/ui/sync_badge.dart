import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../features/sync/sync_service.dart';
import '../providers.dart';

/// Always-visible connection badge: icon plus word, never colour alone.
class ConnectionBadge extends ConsumerWidget {
  const ConnectionBadge({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(syncStateProvider).value ?? const SyncState(online: false, pending: 0);
    final offline = !s.online;
    return Semantics(
      label: offline ? 'Offline. Changes are saved on this device.' : 'Online',
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: offline ? CupertinoColors.systemOrange.withValues(alpha: .18) : CupertinoColors.systemFill.resolveFrom(context),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(offline ? CupertinoIcons.cloud_bolt : (s.syncing ? CupertinoIcons.arrow_2_circlepath : CupertinoIcons.cloud), size: 16),
          const SizedBox(width: 6),
          Text(offline ? 'Offline' : (s.syncing ? 'Syncing' : 'Online'), style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
        ]),
      ),
    );
  }
}

/// Sidebar footer: pending count, last synced, and a quiet error line when
/// the user must act (e.g. sign in again). Tapping starts a sync.
class SyncFooter extends ConsumerWidget {
  const SyncFooter({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(syncStateProvider).value ?? const SyncState(online: false, pending: 0);
    final last = s.lastSynced == null ? 'Never synced' : 'Last synced ${DateFormat.jm().format(s.lastSynced!)}';
    final secondary = CupertinoColors.secondaryLabel.resolveFrom(context);
    return CupertinoButton(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
      onPressed: () => ref.read(syncServiceProvider).syncNow(),
      child: Row(children: [
        Icon(s.online ? CupertinoIcons.cloud : CupertinoIcons.cloud_bolt, size: 22, color: CupertinoColors.label.resolveFrom(context)),
        const SizedBox(width: 10),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(s.pending == 0 ? 'All changes synced' : '${s.pending} change${s.pending == 1 ? '' : 's'} waiting to sync',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: CupertinoColors.label.resolveFrom(context))),
            Text(s.online ? last : 'Saved on this device · $last', style: TextStyle(fontSize: 12, color: secondary)),
            if (s.error != null) Text(s.error!, style: const TextStyle(fontSize: 12, color: CupertinoColors.systemOrange)),
          ]),
        ),
      ]),
    );
  }
}
