import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../domain/session.dart';
import 'db.dart';

/// Stores admin changes to role permissions and keeps [Permissions.current] live.
class PermissionsRepo {
  PermissionsRepo(this.db, this.session);
  final AppDatabase db;
  final AppSession session;

  Stream<Map<Role, Set<String>>> watch() => db.select(db.rolePermissions).watch().map((rows) {
        final m = Permissions.merge([for (final r in rows.where((r) => !r.retired)) (r.role, r.permission, r.granted)]);
        Permissions.current = m;
        return m;
      });

  Future<void> set(Role role, String permission, bool granted) async {
    if (!Permissions.can(session.role, 'roles.manage')) throw StateError('Your role cannot change permissions');
    if (role == Role.admin && permission == 'roles.manage') return; // never lock the admin out
    final id = '${role.code}/$permission';
    final now = DateTime.now().toUtc();
    await db.transaction(() async {
      await db.into(db.rolePermissions).insertOnConflictUpdate(RolePermissionsCompanion.insert(
          id: id, orgId: session.orgId, role: role.code, permission: permission, granted: granted,
          updatedAt: Value(now), deviceId: Value(session.deviceId), dirty: const Value(true)));
      await db.into(db.outbox).insert(OutboxCompanion.insert(
          entity: 'role_permissions', entityId: id, op: 'upsert',
          payloadJson: jsonEncode({'id': id, 'orgId': session.orgId, 'role': role.code, 'permission': permission, 'granted': granted,
            'updatedAt': now.toIso8601String(), 'deviceId': session.deviceId, 'retired': false})));
      await db.into(db.auditEvents).insert(AuditEventsCompanion.insert(
          id: const Uuid().v4(), orgId: session.orgId, userId: session.userId, deviceId: session.deviceId,
          entity: 'role_permissions', entityId: id, action: granted ? 'grant' : 'revoke', at: now));
    });
  }
}
