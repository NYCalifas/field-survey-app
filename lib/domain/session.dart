/// Who and where: the context stamped on every record and audit event.
class AppSession {
  const AppSession({required this.orgId, required this.userId, required this.deviceId, required this.role, this.displayName});
  final String orgId;
  /// Name from the signed-in account (for note stamps); null when local-only.
  final String? displayName;
  final String userId;
  final String deviceId;
  final Role role;
}

/// A role: the four built-in roles plus any custom roles the admin creates.
/// Custom roles are data (custom_roles table) and are kept in [custom].
class Role {
  const Role(this.code, this.label, {this.description = '', this.externalVendor = false, this.builtIn = false, this.archived = false});
  /// Code used in the database, JWT app_metadata and Excel.
  final String code;
  final String label;
  final String description;
  /// Consultant-type roles: people sign in with their own work or personal email.
  final bool externalVendor;
  final bool builtIn;
  final bool archived;

  static const admin = Role('admin', 'Admin', description: 'Runs the system: imports, templates, users and permissions.', builtIn: true);
  static const facilitiesManager = Role('facilities_manager', 'Facilities manager', description: 'Sets up projects, surveys and approves.', builtIn: true);
  static const spaceManagementSpecialist = Role('space_mgmt_specialist', 'Space management specialist', description: 'Surveys rooms and exports results.', builtIn: true);
  static const consultant = Role('consultant', 'Consultant', description: 'External surveyor delegated by YNHH.', externalVendor: true, builtIn: true);
  static const builtIns = [admin, facilitiesManager, spaceManagementSpecialist, consultant];

  /// Custom roles, kept up to date from the database (including archived ones).
  static List<Role> custom = const [];

  /// Roles that can be assigned now: built-in plus active custom roles.
  static List<Role> get values => [...builtIns, ...custom.where((r) => !r.archived)];

  /// Any known role by code, archived ones included (old records still resolve).
  static Role? fromCode(String? c) => [...builtIns, ...custom].where((r) => r.code == c).firstOrNull;

  @override
  bool operator ==(Object other) => other is Role && other.code == code;
  @override
  int get hashCode => code.hashCode;
  @override
  String toString() => 'Role($code)';
}

extension RoleInfo on Role {
  static Role? fromCode(String? c) => Role.fromCode(c);
}

/// Every switchable permission, with the wording the admin sees.
const permissionLabels = <String, String>{
  'project.setup': 'Set up survey projects',
  'project.componentVisibility': 'Choose which roles see each component',
  'survey.edit': 'Survey and rate rooms',
  'photo.take': 'Take room photos',
  'survey.approve': 'Approve and lock surveys',
  'changeRequest.create': 'Report wrong room data',
  'export': 'Export to Excel',
  'import.base': 'Import Starfish data and floor plans',
  'import.results': 'Import condition results from Excel',
  'templates.edit': 'Edit templates and rating colors',
  'users.manage': 'Manage users',
  'roles.manage': 'Change role permissions',
};

/// Per-role permission switches. The admin changes them in
/// Admin > Roles and permissions; these are the defaults.
class Permissions {
  static final defaults = <Role, Set<String>>{
    Role.admin: {
      'project.setup', 'project.componentVisibility', 'import.base', 'import.results', 'templates.edit',
      'users.manage', 'roles.manage', 'survey.edit', 'photo.take', 'survey.approve', 'export', 'changeRequest.create',
    },
    Role.facilitiesManager: {'project.setup', 'survey.edit', 'photo.take', 'survey.approve', 'export', 'changeRequest.create'},
    Role.spaceManagementSpecialist: {'survey.edit', 'photo.take', 'export', 'changeRequest.create'},
    Role.consultant: {'survey.edit', 'photo.take'},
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
    for (final r in Role.custom) {
      m[r] ??= {}; // custom roles start empty; their rows are copied from the role they were based on
    }
    for (final (code, perm, granted) in rows) {
      final r = RoleInfo.fromCode(code);
      if (r == null) continue;
      final set = m[r] ??= {};
      granted ? set.add(perm) : set.remove(perm);
    }
    return m;
  }
}

/// Single-company tenant for the pilot. Every record still carries orgId.
const ynhhOrgId = '00000000-0000-4000-8000-00000000a001';
