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
        _lastRows = [for (final r in rows.where((r) => !r.retired)) (r.role, r.permission, r.granted)];
        final m = Permissions.merge(_lastRows);
        Permissions.current = m;
        return m;
      });

  /// Keeps [Role.custom] up to date (archived roles included, flagged).
  Stream<List<Role>> watchRoles() => db.select(db.customRoles).watch().map((rows) {
        Role.custom = [
          for (final r in rows..sort((a, b) => a.label.compareTo(b.label)))
            Role(r.code, r.label, description: r.description, externalVendor: r.externalVendor, archived: r.retired),
        ];
        // Re-merge so new roles get their permission sets.
        Permissions.current = Permissions.merge(_lastRows);
        return Role.custom;
      });
  List<(String, String, bool)> _lastRows = const [];

  bool get _canManage => Permissions.can(session.role, 'roles.manage');

  /// Creates a custom role that starts with the same permissions as [basedOn].
  Future<void> createRole({required String label, required Role basedOn, String description = '', bool? externalVendor}) async {
    if (!_canManage) throw StateError('Your role cannot change roles');
    final name = label.trim();
    if (name.isEmpty) throw ArgumentError('Role name is required');
    final existing = [...Role.builtIns, ...await _customRows()];
    if (existing.any((r) => r.label.toLowerCase() == name.toLowerCase())) throw ArgumentError('A role called "$name" already exists');
    final used = {for (final r in existing) r.code};
    var code = name.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '_').replaceAll(RegExp(r'^_+|_+$'), '');
    if (code.isEmpty) code = 'role';
    final base = code;
    for (var n = 2; used.contains(code); n++) {
      code = '${base}_$n';
    }
    final ext = externalVendor ?? basedOn.externalVendor;
    final now = DateTime.now().toUtc();
    await db.transaction(() async {
      await db.into(db.customRoles).insert(CustomRolesCompanion.insert(
          id: code, orgId: session.orgId, code: code, label: name, description: Value(description.trim()), externalVendor: Value(ext),
          basedOn: Value(basedOn.code), updatedAt: Value(now), deviceId: Value(session.deviceId), dirty: const Value(true)));
      await _queueRole(code);
      await _audit('custom_roles', code, 'create');
    });
    final role = Role(code, name, description: description.trim(), externalVendor: ext);
    Role.custom = [...Role.custom.where((r) => r.code != code), role];
    // Copy the base role's permissions as rows so they sync to the server.
    for (final perm in Permissions.current[basedOn] ?? const <String>{}) {
      await set(role, perm, true);
    }
  }

  Future<void> updateRole(Role role, {String? label, String? description, bool? externalVendor}) async {
    if (!_canManage) throw StateError('Your role cannot change roles');
    if (role.builtIn) throw StateError('Built-in roles can\'t be renamed');
    await db.transaction(() async {
      await (db.update(db.customRoles)..where((r) => r.code.equals(role.code))).write(CustomRolesCompanion(
          label: label == null || label.trim().isEmpty ? const Value.absent() : Value(label.trim()),
          description: description == null ? const Value.absent() : Value(description.trim()),
          externalVendor: externalVendor == null ? const Value.absent() : Value(externalVendor),
          updatedAt: Value(DateTime.now().toUtc()), dirty: const Value(true)));
      await _queueRole(role.code);
      await _audit('custom_roles', role.code, 'update');
    });
  }

  /// Archive (or restore) a custom role. The server keeps it active while any
  /// user account still holds it (it shows as active again after the next sync).
  Future<void> setArchived(Role role, bool archived) async {
    if (!_canManage) throw StateError('Your role cannot change roles');
    if (role.builtIn) throw StateError('Built-in roles can\'t be archived');
    await db.transaction(() async {
      await (db.update(db.customRoles)..where((r) => r.code.equals(role.code)))
          .write(CustomRolesCompanion(retired: Value(archived), updatedAt: Value(DateTime.now().toUtc()), dirty: const Value(true)));
      await _queueRole(role.code);
      await _audit('custom_roles', role.code, archived ? 'archive' : 'restore');
    });
  }

  Future<List<Role>> _customRows() async => [for (final r in await db.select(db.customRoles).get()) Role(r.code, r.label)];

  Future<void> _queueRole(String code) async {
    final r = await (db.select(db.customRoles)..where((x) => x.code.equals(code))).getSingle();
    await db.into(db.outbox).insert(OutboxCompanion.insert(
        entity: 'custom_roles', entityId: r.id, op: 'upsert',
        payloadJson: jsonEncode({'id': r.id, 'orgId': r.orgId, 'code': r.code, 'label': r.label, 'description': r.description,
          'externalVendor': r.externalVendor, 'basedOn': r.basedOn, 'updatedAt': r.updatedAt.toIso8601String(), 'deviceId': r.deviceId, 'retired': r.retired})));
  }

  Future<void> _audit(String entity, String id, String action) => db.into(db.auditEvents).insert(AuditEventsCompanion.insert(
      id: const Uuid().v4(), orgId: session.orgId, userId: session.userId, deviceId: session.deviceId, entity: entity, entityId: id, action: action,
      at: DateTime.now().toUtc()));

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
