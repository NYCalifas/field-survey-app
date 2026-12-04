/// Who and where: the context stamped on every record and audit event.
class AppSession {
  const AppSession({required this.orgId, required this.userId, required this.deviceId, required this.role});
  final String orgId;
  final String userId;
  final String deviceId;
  final Role role;
}

enum Role { admin, facilitiesManager, spacePlanner, consultant }

extension RoleInfo on Role {
  /// Code used in the database, JWT app_metadata and Excel.
  String get code => switch (this) {
        Role.admin => 'admin',
        Role.facilitiesManager => 'facilities_manager',
        Role.spacePlanner => 'space_planner',
        Role.consultant => 'consultant',
      };
  String get label => switch (this) {
        Role.admin => 'Admin',
        Role.facilitiesManager => 'Facilities manager',
        Role.spacePlanner => 'Space planner',
        Role.consultant => 'Consultant',
      };
  static Role? fromCode(String? c) => Role.values.where((r) => r.code == c).firstOrNull;
}

/// Every switchable permission, with the wording the admin sees.
const permissionLabels = <String, String>{
  'project.setup': 'Set up survey projects',
  'project.componentVisibility': 'Choose which roles see each component',
  'survey.edit': 'Survey and rate rooms',
  'survey.approve': 'Approve and lock surveys',
  'changeRequest.create': 'Report wrong room data',
  'export': 'Export to Excel',
  'import.base': 'Import Starfish data and floor plans',
  'import.results': 'Import condition results from Excel',
  'templates.edit': 'Edit templates and rating colours',
  'users.manage': 'Manage users',
  'roles.manage': 'Change role permissions',
};

/// Per-role permission switches. The admin changes them in
/// Admin > Roles and permissions; these are the defaults.
class Permissions {
  static const defaults = <Role, Set<String>>{
    Role.admin: {
      'project.setup', 'project.componentVisibility', 'import.base', 'import.results', 'templates.edit',
      'users.manage', 'roles.manage', 'survey.edit', 'survey.approve', 'export', 'changeRequest.create',
    },
    Role.facilitiesManager: {'project.setup', 'survey.edit', 'survey.approve', 'export', 'changeRequest.create'},
    Role.spacePlanner: {'survey.edit', 'export', 'changeRequest.create'},
    Role.consultant: {'survey.edit'},
  };

  /// Current switches (defaults plus admin changes), kept up to date from the database.
  static Map<Role, Set<String>> current = {for (final e in defaults.entries) e.key: {...e.value}};

  static bool can(Role role, String permission, [Map<Role, Set<String>>? overrides]) {
    // The admin can always manage roles, so nobody can lock themselves out.
    if (role == Role.admin && permission == 'roles.manage') return true;
    return (overrides ?? current)[role]?.contains(permission) ?? false;
  }

  /// Applies stored rows (role, permission, granted) on top of the defaults.
  static Map<Role, Set<String>> merge(Iterable<(String role, String permission, bool granted)> rows) {
    final m = {for (final e in defaults.entries) e.key: {...e.value}};
    for (final (code, perm, granted) in rows) {
      final r = RoleInfo.fromCode(code);
      if (r == null) continue;
      granted ? m[r]!.add(perm) : m[r]!.remove(perm);
    }
    return m;
  }
}

/// Single-company tenant for the pilot. Every record still carries orgId.
const ynhhOrgId = '00000000-0000-4000-8000-00000000a001';
