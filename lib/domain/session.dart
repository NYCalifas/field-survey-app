/// Who and where: the context stamped on every record and audit event.
class AppSession {
  const AppSession({required this.orgId, required this.userId, required this.deviceId, required this.role});
  final String orgId;
  final String userId;
  final String deviceId;
  final Role role;
}

enum Role { admin, facilitiesManager, spacePlanner, consultant }

/// Per-role permission switches. Admin can change these without a release
/// (stored in the backend `role_permissions` table; these are defaults).
class Permissions {
  static const defaults = <Role, Set<String>>{
    Role.admin: {'import.base', 'import.results', 'templates.edit', 'users.manage', 'survey.edit', 'survey.approve', 'export'},
    Role.facilitiesManager: {'survey.edit', 'survey.approve', 'export'},
    Role.spacePlanner: {'survey.edit', 'export', 'changeRequest.create'},
    Role.consultant: {'survey.edit'},
  };
  static bool can(Role role, String permission, [Map<Role, Set<String>>? overrides]) =>
      (overrides ?? defaults)[role]?.contains(permission) ?? false;
}

/// Single-company tenant for the pilot. Every record still carries orgId.
const ynhhOrgId = '00000000-0000-4000-8000-00000000a001';
