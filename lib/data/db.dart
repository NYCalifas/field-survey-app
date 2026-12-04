// Local offline-first database (SQLite via Drift).
//
// Every synced table carries: id (UUID), orgId, updatedAt, deviceId and
// a `dirty` flag. Writes go to the local database first; the outbox
// (see sync/outbox.dart) pushes them to the backend when online.
import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:uuid/uuid.dart';

import 'repository.dart' show IsoSerializer;

part 'db.g.dart';

/// Columns shared by every synced record.
mixin SyncColumns on Table {
  TextColumn get id => text()();
  TextColumn get orgId => text()();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  TextColumn get deviceId => text().nullable()();
  BoolColumn get dirty => boolean().withDefault(const Constant(false))();
  BoolColumn get retired => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

// ---------- Location tree (imported from Starfish, read-only to users) ----------

class Sites extends Table with SyncColumns {
  TextColumn get code => text()();
  TextColumn get name => text()();
}

class Buildings extends Table with SyncColumns {
  TextColumn get siteId => text().references(Sites, #id)();
  TextColumn get code => text()(); // Starfish "Building Code"
  TextColumn get name => text()();
  TextColumn get address => text().nullable()();
  TextColumn get buildingType => text().nullable()();
}

class Floors extends Table with SyncColumns {
  TextColumn get buildingId => text().references(Buildings, #id)();
  TextColumn get code => text()(); // Starfish "Floor Code", unique per building
  TextColumn get name => text()(); // Starfish "Floor"
}

/// A unit is a nursing unit or suite (Starfish "Suite Name").
/// It belongs to a building and can span several floors.
class Units extends Table with SyncColumns {
  TextColumn get buildingId => text().references(Buildings, #id)();
  TextColumn get name => text()();
  TextColumn get typeOfCare => text().nullable()();
}

class Rooms extends Table with SyncColumns {
  /// Starfish "Room ID": the stable key for re-imports, surveys and plans.
  IntColumn get sourceRoomId => integer().unique()();
  TextColumn get floorId => text().references(Floors, #id)();
  TextColumn get unitId => text().nullable().references(Units, #id)();
  TextColumn get number => text()(); // display only, can repeat
  TextColumn get name => text()();
  TextColumn get roomType => text().nullable()();
  TextColumn get status => text().nullable()();
  RealColumn get areaNsf => real().nullable()();
  TextColumn get zone => text().nullable()();
  TextColumn get subBuildingId => text().nullable()();
  TextColumn get extraJson => text().nullable()(); // unmapped source columns
}

@DataClassName('ImportBatch')
class ImportBatches extends Table with SyncColumns {
  TextColumn get kind => text()(); // starfish | results | floorplan
  TextColumn get fileName => text()();
  TextColumn get importedBy => text()();
  DateTimeColumn get importedAt => dateTime()();
  IntColumn get added => integer().withDefault(const Constant(0))();
  IntColumn get changed => integer().withDefault(const Constant(0))();
  IntColumn get retiredCount => integer().withDefault(const Constant(0))();
  IntColumn get rejected => integer().withDefault(const Constant(0))();
}

// ---------- Templates (admin-configured, versioned) ----------

class RatingScales extends Table with SyncColumns {
  TextColumn get name => text()();

  /// JSON list of {value, label, color, score}; see domain/rating_scale.dart
  TextColumn get valuesJson => text()();
}

class Templates extends Table with SyncColumns {
  TextColumn get templateKey => text()(); // stable across versions
  IntColumn get version => integer()();
  TextColumn get name => text()();
  TextColumn get discipline => text()(); // Architectural, Furniture, MEP, Space
  TextColumn get scaleId => text().references(RatingScales, #id)();
  BoolColumn get published => boolean().withDefault(const Constant(false))();
  BoolColumn get optionalPack => boolean().withDefault(const Constant(false))();

  /// What the template rates: 'room' now; 'asset' (pins on the plan) in phase 2.
  /// See docs/assets-phase2.md.
  TextColumn get subjectType => text().withDefault(const Constant('room'))();
}

@DataClassName('TemplateCategory')
class TemplateCategories extends Table with SyncColumns {
  TextColumn get templateId => text().references(Templates, #id)();
  TextColumn get name => text()();
  IntColumn get sortOrder => integer()();
}

class TemplateItems extends Table with SyncColumns {
  TextColumn get categoryId => text().references(TemplateCategories, #id)();
  TextColumn get itemKey => text()(); // stable across versions, used by Excel round-trip
  TextColumn get name => text()();
  TextColumn get uniformat => text().nullable()(); // e.g. C3010
  TextColumn get helpText => text().nullable()();

  /// Ratings at or below this score require a note or photo.
  IntColumn get noteRequiredAtOrBelow => integer().withDefault(const Constant(2))();
  RealColumn get defaultCost => real().nullable()();

  /// Relative weight in the room's overall rating (weighted average). Any
  /// positive number; shares are normalised over the rated items.
  RealColumn get weight => real().withDefault(const Constant(1))();
  IntColumn get sortOrder => integer()();
}

/// Attaches a template to a level (site/building/floor/unit/room) or a room type.
class ParameterAssignments extends Table with SyncColumns {
  TextColumn get level => text()(); // site|building|floor|unit|room|roomType
  TextColumn get targetId => text()(); // location id, or room type text
  TextColumn get templateKey => text()();
  BoolColumn get requiredFlag => boolean().withDefault(const Constant(true))();
  BoolColumn get inherit => boolean().withDefault(const Constant(true))();
}

// ---------- Survey projects ----------

/// A defined survey: which locations and floor plans, which components
/// (templates / categories / items) are assessed, and who takes part.
class SurveyProjects extends Table with SyncColumns {
  TextColumn get name => text()();
  TextColumn get description => text().nullable()();
  TextColumn get status => text().withDefault(const Constant('draft'))(); // draft|active|closed
  DateTimeColumn get startDate => dateTime().nullable()();
  DateTimeColumn get dueDate => dateTime().nullable()();
  TextColumn get createdBy => text()();
  TextColumn get copiedFrom => text().nullable()();
}

/// Scope entries. Picking a level includes everything below it;
/// include = false removes a single room (or level) from that scope.
class ProjectLocations extends Table with SyncColumns {
  TextColumn get projectId => text().references(SurveyProjects, #id)();
  TextColumn get level => text()(); // site|building|floor|unit|room
  TextColumn get targetId => text()();
  BoolColumn get include => boolean().withDefault(const Constant(true))();
}

/// Components to assess. A row with only templateKey means the whole
/// template; with categoryName or itemKey it narrows to that part.
class ProjectComponents extends Table with SyncColumns {
  TextColumn get projectId => text().references(SurveyProjects, #id)();
  TextColumn get templateKey => text()();
  TextColumn get itemKey => text().nullable()();
  BoolColumn get requiredFlag => boolean().withDefault(const Constant(true))();

  /// Comma-separated role codes that see this component; null = everyone.
  TextColumn get visibleRoles => text().nullable()();
}

/// Per-role permission switches, changed by whoever holds roles.manage
/// (the admin by default). id = `role/permission`.
class RolePermissions extends Table with SyncColumns {
  TextColumn get role => text()();
  TextColumn get permission => text()();
  BoolColumn get granted => boolean()();
}

/// Roles the admin adds on top of the four built-in ones. code is stable;
/// retired = archived (kept so old records still show the role's name).
class CustomRoles extends Table with SyncColumns {
  TextColumn get code => text().unique()();
  TextColumn get label => text()();
  TextColumn get description => text().withDefault(const Constant(''))();
  BoolColumn get externalVendor => boolean().withDefault(const Constant(false))();
  TextColumn get basedOn => text().nullable()(); // role code it was copied from
}

class ProjectPlans extends Table with SyncColumns {
  TextColumn get projectId => text().references(SurveyProjects, #id)();
  TextColumn get floorPlanId => text().references(FloorPlans, #id)();
}

class ProjectMembers extends Table with SyncColumns {
  TextColumn get projectId => text().references(SurveyProjects, #id)();
  TextColumn get email => text()();
  TextColumn get userId => text().nullable()(); // filled when the account exists
  TextColumn get projectRole => text()(); // lead|surveyor|consultant|reviewer
}

// ---------- Surveys ----------

class Surveys extends Table with SyncColumns {
  TextColumn get projectId => text().nullable()();
  TextColumn get scopeLevel => text()();
  TextColumn get scopeId => text()();
  TextColumn get name => text()();
  TextColumn get surveyorId => text()();
  TextColumn get status => text().withDefault(const Constant('draft'))(); // draft|submitted|approved|locked
  DateTimeColumn get surveyDate => dateTime()();
}

/// One row per item per location per survey.
class Observations extends Table with SyncColumns {
  TextColumn get surveyId => text().references(Surveys, #id)();
  TextColumn get locationLevel => text()();
  TextColumn get locationId => text()();
  TextColumn get templateId => text().references(Templates, #id)();
  TextColumn get itemKey => text()();
  IntColumn get rating => integer().nullable()(); // 0 = N/A
  RealColumn get quantity => real().nullable()();
  TextColumn get priority => text().nullable()(); // immediate|short|long
  TextColumn get action => text().nullable()();
  RealColumn get cost => real().nullable()();
  TextColumn get note => text().nullable()();

  @override
  List<Set<Column>> get uniqueKeys => [
    {surveyId, locationId, templateId, itemKey},
  ];
}

/// A photo of one room, optionally tagged to one component (template item).
/// The standard file name (site_building_floor_room_roomId.NN.jpg) is
/// worked out when exporting, numbered by takenAt per room, so devices
/// taking photos offline never clash.
class Photos extends Table with SyncColumns {
  TextColumn get surveyId => text().references(Surveys, #id)();
  TextColumn get roomId => text().references(Rooms, #id)();
  TextColumn get templateId => text().nullable()();
  TextColumn get itemKey => text().nullable()(); // optional component tag
  /// Phase 2: the asset (pin) the photo shows; roomId stays the room it is in.
  TextColumn get assetId => text().nullable()();
  TextColumn get caption => text().nullable()();
  TextColumn get takenBy => text()();
  DateTimeColumn get takenAt => dateTime()();

  /// Device file (app documents/photos/{id}.jpg); empty on devices that only have the server copy.
  TextColumn get localPath => text().withDefault(const Constant(''))();

  /// Storage path: {orgId}/{surveyId}/{id}.jpg
  TextColumn get remotePath => text()();
  BoolColumn get uploaded => boolean().withDefault(const Constant(false))();
  IntColumn get width => integer().nullable()();
  IntColumn get height => integer().nullable()();
}

/// A note on a room (itemKey null) or on one component of it. Notes are a
/// log: each entry keeps its author and time, later notes add entries and
/// never overwrite, and only the author can remove their own.
@DataClassName('NoteEntry')
class Notes extends Table with SyncColumns {
  TextColumn get surveyId => text().references(Surveys, #id)();
  TextColumn get roomId => text().references(Rooms, #id)();
  TextColumn get templateId => text().nullable()();
  TextColumn get itemKey => text().nullable()();
  TextColumn get body => text()();

  /// Account id ('' for notes carried over from before the log existed).
  TextColumn get authorId => text()();
  TextColumn get authorName => text()();
  DateTimeColumn get createdAt => dateTime()();
}

class ChangeRequests extends Table with SyncColumns {
  TextColumn get roomId => text().references(Rooms, #id)();
  TextColumn get field => text()();
  TextColumn get currentValue => text().nullable()();
  TextColumn get proposedValue => text()();
  TextColumn get requestedBy => text()();
  TextColumn get status => text().withDefault(const Constant('open'))();
}

// ---------- Floor plans ----------

/// A floor plan version. `planJson` follows docs/floor-plan-format.md:
/// background linework plus one entry per room with an anchor point and,
/// when the source provides it (IFC), an outline polygon.
/// One Revit sheet can cover the same level of several buildings (e.g. the
/// four YSC pavilions), so a plan lists every floor it covers.
class FloorPlans extends Table with SyncColumns {
  TextColumn get name => text()();
  TextColumn get floorIdsJson => text()(); // JSON list of floor ids
  IntColumn get version => integer()();
  TextColumn get source => text()(); // dxf-tags | ifc | dwg-polylines
  TextColumn get planJson => text()();
}

// ---------- Device-local tables (not synced) ----------

/// Append-only audit trail; synced as inserts only.
class AuditEvents extends Table {
  TextColumn get id => text()();
  TextColumn get orgId => text()();
  TextColumn get userId => text()();
  TextColumn get deviceId => text()();
  TextColumn get entity => text()();
  TextColumn get entityId => text()();
  TextColumn get action => text()(); // insert|update|bulk-update|undo|import
  TextColumn get beforeJson => text().nullable()();
  TextColumn get afterJson => text().nullable()();
  DateTimeColumn get at => dateTime()();
  BoolColumn get synced => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Changes waiting to upload. Processed in order; retried with backoff.
@DataClassName('OutboxEntry')
class Outbox extends Table {
  IntColumn get seq => integer().autoIncrement()();
  TextColumn get entity => text()(); // backend table name
  TextColumn get entityId => text()();
  TextColumn get op => text()(); // upsert|delete
  TextColumn get payloadJson => text()();
  IntColumn get attempts => integer().withDefault(const Constant(0))();
  TextColumn get lastError => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

class KeyValues extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();
  @override
  Set<Column<Object>> get primaryKey => {key};
}

@DriftDatabase(
  tables: [
    Sites,
    Buildings,
    Floors,
    Units,
    Rooms,
    ImportBatches,
    RatingScales,
    Templates,
    TemplateCategories,
    TemplateItems,
    ParameterAssignments,
    Surveys,
    Observations,
    Photos,
    Notes,
    ChangeRequests,
    FloorPlans,
    SurveyProjects,
    ProjectLocations,
    ProjectComponents,
    ProjectPlans,
    ProjectMembers,
    RolePermissions,
    CustomRoles,
    AuditEvents,
    Outbox,
    KeyValues,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _open());

  @override
  int get schemaVersion => 7;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.addColumn(surveys, surveys.projectId);
        for (final TableInfo t in [surveyProjects, projectLocations, projectComponents, projectPlans, projectMembers, rolePermissions]) {
          await m.createTable(t);
        }
      }
      if (from < 3) await m.addColumn(templateItems, templateItems.weight);
      if (from < 4) await m.createTable(customRoles);
      if (from < 5) {
        // Photos were not used before v5; reshape the table (room + optional component).
        await m.deleteTable('photos');
        await m.createTable(photos);
      }
      if (from < 6) {
        await m.addColumn(templates, templates.subjectType);
        await m.addColumn(photos, photos.assetId);
      }
      if (from < 7) {
        await m.createTable(notes);
        await carryOverObservationNotes();
      }
    },
  );

  /// v7 migration: each old single note becomes one "Earlier note" log entry.
  Future<void> carryOverObservationNotes() async {
    // Keep each existing note as one "Earlier note" entry. The id comes from
    // the observation, so devices that migrate the same note agree on it.
    for (final o in await (select(observations)..where((o) => o.note.isNotNull() & o.note.equals('').not())).get()) {
      await into(notes).insert(
        NotesCompanion.insert(
          id: const Uuid().v5(Namespace.url.value, 'earlier-note/${o.id}'),
          orgId: o.orgId,
          surveyId: o.surveyId,
          roomId: o.locationId,
          templateId: Value(o.templateId),
          itemKey: Value(o.itemKey),
          body: o.note!,
          authorId: '',
          authorName: 'Earlier note',
          createdAt: o.updatedAt,
          dirty: const Value(true),
        ),
        mode: InsertMode.insertOrIgnore,
      );
    }
    // Queue them so they reach the server like any new note.
    for (final n in await (select(notes)..where((n) => n.authorId.equals(''))).get()) {
      await into(outbox).insert(
        OutboxCompanion.insert(
          entity: 'notes',
          entityId: n.id,
          op: 'upsert',
          payloadJson: jsonEncode(n.toJson(serializer: const IsoSerializer())),
        ),
      );
    }
  }

  static QueryExecutor _open() => driftDatabase(name: 'field_survey');

  Future<String?> getValue(String key) async => (await (select(keyValues)..where((t) => t.key.equals(key))).getSingleOrNull())?.value;

  Future<void> setValue(String key, String value) => into(keyValues).insertOnConflictUpdate(KeyValuesCompanion.insert(key: key, value: value));
}
