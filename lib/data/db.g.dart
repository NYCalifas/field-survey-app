// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'db.dart';

// ignore_for_file: type=lint
class $SitesTable extends Sites with TableInfo<$SitesTable, Site> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SitesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orgIdMeta = const VerificationMeta('orgId');
  @override
  late final GeneratedColumn<String> orgId = GeneratedColumn<String>(
    'org_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dirtyMeta = const VerificationMeta('dirty');
  @override
  late final GeneratedColumn<bool> dirty = GeneratedColumn<bool>(
    'dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _retiredMeta = const VerificationMeta(
    'retired',
  );
  @override
  late final GeneratedColumn<bool> retired = GeneratedColumn<bool>(
    'retired',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("retired" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    code,
    name,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sites';
  @override
  VerificationContext validateIntegrity(
    Insertable<Site> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('org_id')) {
      context.handle(
        _orgIdMeta,
        orgId.isAcceptableOrUnknown(data['org_id']!, _orgIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orgIdMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('dirty')) {
      context.handle(
        _dirtyMeta,
        dirty.isAcceptableOrUnknown(data['dirty']!, _dirtyMeta),
      );
    }
    if (data.containsKey('retired')) {
      context.handle(
        _retiredMeta,
        retired.isAcceptableOrUnknown(data['retired']!, _retiredMeta),
      );
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Site map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Site(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      orgId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}org_id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      dirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}dirty'],
      )!,
      retired: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}retired'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
    );
  }

  @override
  $SitesTable createAlias(String alias) {
    return $SitesTable(attachedDatabase, alias);
  }
}

class Site extends DataClass implements Insertable<Site> {
  final String id;
  final String orgId;
  final DateTime updatedAt;
  final String? deviceId;
  final bool dirty;
  final bool retired;
  final String code;
  final String name;
  const Site({
    required this.id,
    required this.orgId,
    required this.updatedAt,
    this.deviceId,
    required this.dirty,
    required this.retired,
    required this.code,
    required this.name,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['org_id'] = Variable<String>(orgId);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['dirty'] = Variable<bool>(dirty);
    map['retired'] = Variable<bool>(retired);
    map['code'] = Variable<String>(code);
    map['name'] = Variable<String>(name);
    return map;
  }

  SitesCompanion toCompanion(bool nullToAbsent) {
    return SitesCompanion(
      id: Value(id),
      orgId: Value(orgId),
      updatedAt: Value(updatedAt),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      dirty: Value(dirty),
      retired: Value(retired),
      code: Value(code),
      name: Value(name),
    );
  }

  factory Site.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Site(
      id: serializer.fromJson<String>(json['id']),
      orgId: serializer.fromJson<String>(json['orgId']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      dirty: serializer.fromJson<bool>(json['dirty']),
      retired: serializer.fromJson<bool>(json['retired']),
      code: serializer.fromJson<String>(json['code']),
      name: serializer.fromJson<String>(json['name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'orgId': serializer.toJson<String>(orgId),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deviceId': serializer.toJson<String?>(deviceId),
      'dirty': serializer.toJson<bool>(dirty),
      'retired': serializer.toJson<bool>(retired),
      'code': serializer.toJson<String>(code),
      'name': serializer.toJson<String>(name),
    };
  }

  Site copyWith({
    String? id,
    String? orgId,
    DateTime? updatedAt,
    Value<String?> deviceId = const Value.absent(),
    bool? dirty,
    bool? retired,
    String? code,
    String? name,
  }) => Site(
    id: id ?? this.id,
    orgId: orgId ?? this.orgId,
    updatedAt: updatedAt ?? this.updatedAt,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    dirty: dirty ?? this.dirty,
    retired: retired ?? this.retired,
    code: code ?? this.code,
    name: name ?? this.name,
  );
  Site copyWithCompanion(SitesCompanion data) {
    return Site(
      id: data.id.present ? data.id.value : this.id,
      orgId: data.orgId.present ? data.orgId.value : this.orgId,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      dirty: data.dirty.present ? data.dirty.value : this.dirty,
      retired: data.retired.present ? data.retired.value : this.retired,
      code: data.code.present ? data.code.value : this.code,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Site(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('code: $code, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, orgId, updatedAt, deviceId, dirty, retired, code, name);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Site &&
          other.id == this.id &&
          other.orgId == this.orgId &&
          other.updatedAt == this.updatedAt &&
          other.deviceId == this.deviceId &&
          other.dirty == this.dirty &&
          other.retired == this.retired &&
          other.code == this.code &&
          other.name == this.name);
}

class SitesCompanion extends UpdateCompanion<Site> {
  final Value<String> id;
  final Value<String> orgId;
  final Value<DateTime> updatedAt;
  final Value<String?> deviceId;
  final Value<bool> dirty;
  final Value<bool> retired;
  final Value<String> code;
  final Value<String> name;
  final Value<int> rowid;
  const SitesCompanion({
    this.id = const Value.absent(),
    this.orgId = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    this.code = const Value.absent(),
    this.name = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SitesCompanion.insert({
    required String id,
    required String orgId,
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    required String code,
    required String name,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       orgId = Value(orgId),
       code = Value(code),
       name = Value(name);
  static Insertable<Site> custom({
    Expression<String>? id,
    Expression<String>? orgId,
    Expression<DateTime>? updatedAt,
    Expression<String>? deviceId,
    Expression<bool>? dirty,
    Expression<bool>? retired,
    Expression<String>? code,
    Expression<String>? name,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orgId != null) 'org_id': orgId,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (dirty != null) 'dirty': dirty,
      if (retired != null) 'retired': retired,
      if (code != null) 'code': code,
      if (name != null) 'name': name,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SitesCompanion copyWith({
    Value<String>? id,
    Value<String>? orgId,
    Value<DateTime>? updatedAt,
    Value<String?>? deviceId,
    Value<bool>? dirty,
    Value<bool>? retired,
    Value<String>? code,
    Value<String>? name,
    Value<int>? rowid,
  }) {
    return SitesCompanion(
      id: id ?? this.id,
      orgId: orgId ?? this.orgId,
      updatedAt: updatedAt ?? this.updatedAt,
      deviceId: deviceId ?? this.deviceId,
      dirty: dirty ?? this.dirty,
      retired: retired ?? this.retired,
      code: code ?? this.code,
      name: name ?? this.name,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (orgId.present) {
      map['org_id'] = Variable<String>(orgId.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (dirty.present) {
      map['dirty'] = Variable<bool>(dirty.value);
    }
    if (retired.present) {
      map['retired'] = Variable<bool>(retired.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SitesCompanion(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BuildingsTable extends Buildings
    with TableInfo<$BuildingsTable, Building> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BuildingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orgIdMeta = const VerificationMeta('orgId');
  @override
  late final GeneratedColumn<String> orgId = GeneratedColumn<String>(
    'org_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dirtyMeta = const VerificationMeta('dirty');
  @override
  late final GeneratedColumn<bool> dirty = GeneratedColumn<bool>(
    'dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _retiredMeta = const VerificationMeta(
    'retired',
  );
  @override
  late final GeneratedColumn<bool> retired = GeneratedColumn<bool>(
    'retired',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("retired" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _siteIdMeta = const VerificationMeta('siteId');
  @override
  late final GeneratedColumn<String> siteId = GeneratedColumn<String>(
    'site_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sites (id)',
    ),
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _buildingTypeMeta = const VerificationMeta(
    'buildingType',
  );
  @override
  late final GeneratedColumn<String> buildingType = GeneratedColumn<String>(
    'building_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    siteId,
    code,
    name,
    address,
    buildingType,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'buildings';
  @override
  VerificationContext validateIntegrity(
    Insertable<Building> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('org_id')) {
      context.handle(
        _orgIdMeta,
        orgId.isAcceptableOrUnknown(data['org_id']!, _orgIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orgIdMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('dirty')) {
      context.handle(
        _dirtyMeta,
        dirty.isAcceptableOrUnknown(data['dirty']!, _dirtyMeta),
      );
    }
    if (data.containsKey('retired')) {
      context.handle(
        _retiredMeta,
        retired.isAcceptableOrUnknown(data['retired']!, _retiredMeta),
      );
    }
    if (data.containsKey('site_id')) {
      context.handle(
        _siteIdMeta,
        siteId.isAcceptableOrUnknown(data['site_id']!, _siteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_siteIdMeta);
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('building_type')) {
      context.handle(
        _buildingTypeMeta,
        buildingType.isAcceptableOrUnknown(
          data['building_type']!,
          _buildingTypeMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Building map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Building(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      orgId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}org_id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      dirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}dirty'],
      )!,
      retired: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}retired'],
      )!,
      siteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}site_id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      buildingType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}building_type'],
      ),
    );
  }

  @override
  $BuildingsTable createAlias(String alias) {
    return $BuildingsTable(attachedDatabase, alias);
  }
}

class Building extends DataClass implements Insertable<Building> {
  final String id;
  final String orgId;
  final DateTime updatedAt;
  final String? deviceId;
  final bool dirty;
  final bool retired;
  final String siteId;
  final String code;
  final String name;
  final String? address;
  final String? buildingType;
  const Building({
    required this.id,
    required this.orgId,
    required this.updatedAt,
    this.deviceId,
    required this.dirty,
    required this.retired,
    required this.siteId,
    required this.code,
    required this.name,
    this.address,
    this.buildingType,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['org_id'] = Variable<String>(orgId);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['dirty'] = Variable<bool>(dirty);
    map['retired'] = Variable<bool>(retired);
    map['site_id'] = Variable<String>(siteId);
    map['code'] = Variable<String>(code);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || buildingType != null) {
      map['building_type'] = Variable<String>(buildingType);
    }
    return map;
  }

  BuildingsCompanion toCompanion(bool nullToAbsent) {
    return BuildingsCompanion(
      id: Value(id),
      orgId: Value(orgId),
      updatedAt: Value(updatedAt),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      dirty: Value(dirty),
      retired: Value(retired),
      siteId: Value(siteId),
      code: Value(code),
      name: Value(name),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      buildingType: buildingType == null && nullToAbsent
          ? const Value.absent()
          : Value(buildingType),
    );
  }

  factory Building.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Building(
      id: serializer.fromJson<String>(json['id']),
      orgId: serializer.fromJson<String>(json['orgId']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      dirty: serializer.fromJson<bool>(json['dirty']),
      retired: serializer.fromJson<bool>(json['retired']),
      siteId: serializer.fromJson<String>(json['siteId']),
      code: serializer.fromJson<String>(json['code']),
      name: serializer.fromJson<String>(json['name']),
      address: serializer.fromJson<String?>(json['address']),
      buildingType: serializer.fromJson<String?>(json['buildingType']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'orgId': serializer.toJson<String>(orgId),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deviceId': serializer.toJson<String?>(deviceId),
      'dirty': serializer.toJson<bool>(dirty),
      'retired': serializer.toJson<bool>(retired),
      'siteId': serializer.toJson<String>(siteId),
      'code': serializer.toJson<String>(code),
      'name': serializer.toJson<String>(name),
      'address': serializer.toJson<String?>(address),
      'buildingType': serializer.toJson<String?>(buildingType),
    };
  }

  Building copyWith({
    String? id,
    String? orgId,
    DateTime? updatedAt,
    Value<String?> deviceId = const Value.absent(),
    bool? dirty,
    bool? retired,
    String? siteId,
    String? code,
    String? name,
    Value<String?> address = const Value.absent(),
    Value<String?> buildingType = const Value.absent(),
  }) => Building(
    id: id ?? this.id,
    orgId: orgId ?? this.orgId,
    updatedAt: updatedAt ?? this.updatedAt,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    dirty: dirty ?? this.dirty,
    retired: retired ?? this.retired,
    siteId: siteId ?? this.siteId,
    code: code ?? this.code,
    name: name ?? this.name,
    address: address.present ? address.value : this.address,
    buildingType: buildingType.present ? buildingType.value : this.buildingType,
  );
  Building copyWithCompanion(BuildingsCompanion data) {
    return Building(
      id: data.id.present ? data.id.value : this.id,
      orgId: data.orgId.present ? data.orgId.value : this.orgId,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      dirty: data.dirty.present ? data.dirty.value : this.dirty,
      retired: data.retired.present ? data.retired.value : this.retired,
      siteId: data.siteId.present ? data.siteId.value : this.siteId,
      code: data.code.present ? data.code.value : this.code,
      name: data.name.present ? data.name.value : this.name,
      address: data.address.present ? data.address.value : this.address,
      buildingType: data.buildingType.present
          ? data.buildingType.value
          : this.buildingType,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Building(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('siteId: $siteId, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('address: $address, ')
          ..write('buildingType: $buildingType')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    siteId,
    code,
    name,
    address,
    buildingType,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Building &&
          other.id == this.id &&
          other.orgId == this.orgId &&
          other.updatedAt == this.updatedAt &&
          other.deviceId == this.deviceId &&
          other.dirty == this.dirty &&
          other.retired == this.retired &&
          other.siteId == this.siteId &&
          other.code == this.code &&
          other.name == this.name &&
          other.address == this.address &&
          other.buildingType == this.buildingType);
}

class BuildingsCompanion extends UpdateCompanion<Building> {
  final Value<String> id;
  final Value<String> orgId;
  final Value<DateTime> updatedAt;
  final Value<String?> deviceId;
  final Value<bool> dirty;
  final Value<bool> retired;
  final Value<String> siteId;
  final Value<String> code;
  final Value<String> name;
  final Value<String?> address;
  final Value<String?> buildingType;
  final Value<int> rowid;
  const BuildingsCompanion({
    this.id = const Value.absent(),
    this.orgId = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    this.siteId = const Value.absent(),
    this.code = const Value.absent(),
    this.name = const Value.absent(),
    this.address = const Value.absent(),
    this.buildingType = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BuildingsCompanion.insert({
    required String id,
    required String orgId,
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    required String siteId,
    required String code,
    required String name,
    this.address = const Value.absent(),
    this.buildingType = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       orgId = Value(orgId),
       siteId = Value(siteId),
       code = Value(code),
       name = Value(name);
  static Insertable<Building> custom({
    Expression<String>? id,
    Expression<String>? orgId,
    Expression<DateTime>? updatedAt,
    Expression<String>? deviceId,
    Expression<bool>? dirty,
    Expression<bool>? retired,
    Expression<String>? siteId,
    Expression<String>? code,
    Expression<String>? name,
    Expression<String>? address,
    Expression<String>? buildingType,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orgId != null) 'org_id': orgId,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (dirty != null) 'dirty': dirty,
      if (retired != null) 'retired': retired,
      if (siteId != null) 'site_id': siteId,
      if (code != null) 'code': code,
      if (name != null) 'name': name,
      if (address != null) 'address': address,
      if (buildingType != null) 'building_type': buildingType,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BuildingsCompanion copyWith({
    Value<String>? id,
    Value<String>? orgId,
    Value<DateTime>? updatedAt,
    Value<String?>? deviceId,
    Value<bool>? dirty,
    Value<bool>? retired,
    Value<String>? siteId,
    Value<String>? code,
    Value<String>? name,
    Value<String?>? address,
    Value<String?>? buildingType,
    Value<int>? rowid,
  }) {
    return BuildingsCompanion(
      id: id ?? this.id,
      orgId: orgId ?? this.orgId,
      updatedAt: updatedAt ?? this.updatedAt,
      deviceId: deviceId ?? this.deviceId,
      dirty: dirty ?? this.dirty,
      retired: retired ?? this.retired,
      siteId: siteId ?? this.siteId,
      code: code ?? this.code,
      name: name ?? this.name,
      address: address ?? this.address,
      buildingType: buildingType ?? this.buildingType,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (orgId.present) {
      map['org_id'] = Variable<String>(orgId.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (dirty.present) {
      map['dirty'] = Variable<bool>(dirty.value);
    }
    if (retired.present) {
      map['retired'] = Variable<bool>(retired.value);
    }
    if (siteId.present) {
      map['site_id'] = Variable<String>(siteId.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (buildingType.present) {
      map['building_type'] = Variable<String>(buildingType.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BuildingsCompanion(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('siteId: $siteId, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('address: $address, ')
          ..write('buildingType: $buildingType, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FloorsTable extends Floors with TableInfo<$FloorsTable, Floor> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FloorsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orgIdMeta = const VerificationMeta('orgId');
  @override
  late final GeneratedColumn<String> orgId = GeneratedColumn<String>(
    'org_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dirtyMeta = const VerificationMeta('dirty');
  @override
  late final GeneratedColumn<bool> dirty = GeneratedColumn<bool>(
    'dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _retiredMeta = const VerificationMeta(
    'retired',
  );
  @override
  late final GeneratedColumn<bool> retired = GeneratedColumn<bool>(
    'retired',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("retired" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _buildingIdMeta = const VerificationMeta(
    'buildingId',
  );
  @override
  late final GeneratedColumn<String> buildingId = GeneratedColumn<String>(
    'building_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES buildings (id)',
    ),
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    buildingId,
    code,
    name,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'floors';
  @override
  VerificationContext validateIntegrity(
    Insertable<Floor> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('org_id')) {
      context.handle(
        _orgIdMeta,
        orgId.isAcceptableOrUnknown(data['org_id']!, _orgIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orgIdMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('dirty')) {
      context.handle(
        _dirtyMeta,
        dirty.isAcceptableOrUnknown(data['dirty']!, _dirtyMeta),
      );
    }
    if (data.containsKey('retired')) {
      context.handle(
        _retiredMeta,
        retired.isAcceptableOrUnknown(data['retired']!, _retiredMeta),
      );
    }
    if (data.containsKey('building_id')) {
      context.handle(
        _buildingIdMeta,
        buildingId.isAcceptableOrUnknown(data['building_id']!, _buildingIdMeta),
      );
    } else if (isInserting) {
      context.missing(_buildingIdMeta);
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Floor map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Floor(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      orgId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}org_id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      dirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}dirty'],
      )!,
      retired: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}retired'],
      )!,
      buildingId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}building_id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
    );
  }

  @override
  $FloorsTable createAlias(String alias) {
    return $FloorsTable(attachedDatabase, alias);
  }
}

class Floor extends DataClass implements Insertable<Floor> {
  final String id;
  final String orgId;
  final DateTime updatedAt;
  final String? deviceId;
  final bool dirty;
  final bool retired;
  final String buildingId;
  final String code;
  final String name;
  const Floor({
    required this.id,
    required this.orgId,
    required this.updatedAt,
    this.deviceId,
    required this.dirty,
    required this.retired,
    required this.buildingId,
    required this.code,
    required this.name,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['org_id'] = Variable<String>(orgId);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['dirty'] = Variable<bool>(dirty);
    map['retired'] = Variable<bool>(retired);
    map['building_id'] = Variable<String>(buildingId);
    map['code'] = Variable<String>(code);
    map['name'] = Variable<String>(name);
    return map;
  }

  FloorsCompanion toCompanion(bool nullToAbsent) {
    return FloorsCompanion(
      id: Value(id),
      orgId: Value(orgId),
      updatedAt: Value(updatedAt),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      dirty: Value(dirty),
      retired: Value(retired),
      buildingId: Value(buildingId),
      code: Value(code),
      name: Value(name),
    );
  }

  factory Floor.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Floor(
      id: serializer.fromJson<String>(json['id']),
      orgId: serializer.fromJson<String>(json['orgId']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      dirty: serializer.fromJson<bool>(json['dirty']),
      retired: serializer.fromJson<bool>(json['retired']),
      buildingId: serializer.fromJson<String>(json['buildingId']),
      code: serializer.fromJson<String>(json['code']),
      name: serializer.fromJson<String>(json['name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'orgId': serializer.toJson<String>(orgId),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deviceId': serializer.toJson<String?>(deviceId),
      'dirty': serializer.toJson<bool>(dirty),
      'retired': serializer.toJson<bool>(retired),
      'buildingId': serializer.toJson<String>(buildingId),
      'code': serializer.toJson<String>(code),
      'name': serializer.toJson<String>(name),
    };
  }

  Floor copyWith({
    String? id,
    String? orgId,
    DateTime? updatedAt,
    Value<String?> deviceId = const Value.absent(),
    bool? dirty,
    bool? retired,
    String? buildingId,
    String? code,
    String? name,
  }) => Floor(
    id: id ?? this.id,
    orgId: orgId ?? this.orgId,
    updatedAt: updatedAt ?? this.updatedAt,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    dirty: dirty ?? this.dirty,
    retired: retired ?? this.retired,
    buildingId: buildingId ?? this.buildingId,
    code: code ?? this.code,
    name: name ?? this.name,
  );
  Floor copyWithCompanion(FloorsCompanion data) {
    return Floor(
      id: data.id.present ? data.id.value : this.id,
      orgId: data.orgId.present ? data.orgId.value : this.orgId,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      dirty: data.dirty.present ? data.dirty.value : this.dirty,
      retired: data.retired.present ? data.retired.value : this.retired,
      buildingId: data.buildingId.present
          ? data.buildingId.value
          : this.buildingId,
      code: data.code.present ? data.code.value : this.code,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Floor(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('buildingId: $buildingId, ')
          ..write('code: $code, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    buildingId,
    code,
    name,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Floor &&
          other.id == this.id &&
          other.orgId == this.orgId &&
          other.updatedAt == this.updatedAt &&
          other.deviceId == this.deviceId &&
          other.dirty == this.dirty &&
          other.retired == this.retired &&
          other.buildingId == this.buildingId &&
          other.code == this.code &&
          other.name == this.name);
}

class FloorsCompanion extends UpdateCompanion<Floor> {
  final Value<String> id;
  final Value<String> orgId;
  final Value<DateTime> updatedAt;
  final Value<String?> deviceId;
  final Value<bool> dirty;
  final Value<bool> retired;
  final Value<String> buildingId;
  final Value<String> code;
  final Value<String> name;
  final Value<int> rowid;
  const FloorsCompanion({
    this.id = const Value.absent(),
    this.orgId = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    this.buildingId = const Value.absent(),
    this.code = const Value.absent(),
    this.name = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FloorsCompanion.insert({
    required String id,
    required String orgId,
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    required String buildingId,
    required String code,
    required String name,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       orgId = Value(orgId),
       buildingId = Value(buildingId),
       code = Value(code),
       name = Value(name);
  static Insertable<Floor> custom({
    Expression<String>? id,
    Expression<String>? orgId,
    Expression<DateTime>? updatedAt,
    Expression<String>? deviceId,
    Expression<bool>? dirty,
    Expression<bool>? retired,
    Expression<String>? buildingId,
    Expression<String>? code,
    Expression<String>? name,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orgId != null) 'org_id': orgId,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (dirty != null) 'dirty': dirty,
      if (retired != null) 'retired': retired,
      if (buildingId != null) 'building_id': buildingId,
      if (code != null) 'code': code,
      if (name != null) 'name': name,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FloorsCompanion copyWith({
    Value<String>? id,
    Value<String>? orgId,
    Value<DateTime>? updatedAt,
    Value<String?>? deviceId,
    Value<bool>? dirty,
    Value<bool>? retired,
    Value<String>? buildingId,
    Value<String>? code,
    Value<String>? name,
    Value<int>? rowid,
  }) {
    return FloorsCompanion(
      id: id ?? this.id,
      orgId: orgId ?? this.orgId,
      updatedAt: updatedAt ?? this.updatedAt,
      deviceId: deviceId ?? this.deviceId,
      dirty: dirty ?? this.dirty,
      retired: retired ?? this.retired,
      buildingId: buildingId ?? this.buildingId,
      code: code ?? this.code,
      name: name ?? this.name,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (orgId.present) {
      map['org_id'] = Variable<String>(orgId.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (dirty.present) {
      map['dirty'] = Variable<bool>(dirty.value);
    }
    if (retired.present) {
      map['retired'] = Variable<bool>(retired.value);
    }
    if (buildingId.present) {
      map['building_id'] = Variable<String>(buildingId.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FloorsCompanion(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('buildingId: $buildingId, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UnitsTable extends Units with TableInfo<$UnitsTable, Unit> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UnitsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orgIdMeta = const VerificationMeta('orgId');
  @override
  late final GeneratedColumn<String> orgId = GeneratedColumn<String>(
    'org_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dirtyMeta = const VerificationMeta('dirty');
  @override
  late final GeneratedColumn<bool> dirty = GeneratedColumn<bool>(
    'dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _retiredMeta = const VerificationMeta(
    'retired',
  );
  @override
  late final GeneratedColumn<bool> retired = GeneratedColumn<bool>(
    'retired',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("retired" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _buildingIdMeta = const VerificationMeta(
    'buildingId',
  );
  @override
  late final GeneratedColumn<String> buildingId = GeneratedColumn<String>(
    'building_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES buildings (id)',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeOfCareMeta = const VerificationMeta(
    'typeOfCare',
  );
  @override
  late final GeneratedColumn<String> typeOfCare = GeneratedColumn<String>(
    'type_of_care',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    buildingId,
    name,
    typeOfCare,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'units';
  @override
  VerificationContext validateIntegrity(
    Insertable<Unit> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('org_id')) {
      context.handle(
        _orgIdMeta,
        orgId.isAcceptableOrUnknown(data['org_id']!, _orgIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orgIdMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('dirty')) {
      context.handle(
        _dirtyMeta,
        dirty.isAcceptableOrUnknown(data['dirty']!, _dirtyMeta),
      );
    }
    if (data.containsKey('retired')) {
      context.handle(
        _retiredMeta,
        retired.isAcceptableOrUnknown(data['retired']!, _retiredMeta),
      );
    }
    if (data.containsKey('building_id')) {
      context.handle(
        _buildingIdMeta,
        buildingId.isAcceptableOrUnknown(data['building_id']!, _buildingIdMeta),
      );
    } else if (isInserting) {
      context.missing(_buildingIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('type_of_care')) {
      context.handle(
        _typeOfCareMeta,
        typeOfCare.isAcceptableOrUnknown(
          data['type_of_care']!,
          _typeOfCareMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Unit map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Unit(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      orgId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}org_id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      dirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}dirty'],
      )!,
      retired: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}retired'],
      )!,
      buildingId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}building_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      typeOfCare: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type_of_care'],
      ),
    );
  }

  @override
  $UnitsTable createAlias(String alias) {
    return $UnitsTable(attachedDatabase, alias);
  }
}

class Unit extends DataClass implements Insertable<Unit> {
  final String id;
  final String orgId;
  final DateTime updatedAt;
  final String? deviceId;
  final bool dirty;
  final bool retired;
  final String buildingId;
  final String name;
  final String? typeOfCare;
  const Unit({
    required this.id,
    required this.orgId,
    required this.updatedAt,
    this.deviceId,
    required this.dirty,
    required this.retired,
    required this.buildingId,
    required this.name,
    this.typeOfCare,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['org_id'] = Variable<String>(orgId);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['dirty'] = Variable<bool>(dirty);
    map['retired'] = Variable<bool>(retired);
    map['building_id'] = Variable<String>(buildingId);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || typeOfCare != null) {
      map['type_of_care'] = Variable<String>(typeOfCare);
    }
    return map;
  }

  UnitsCompanion toCompanion(bool nullToAbsent) {
    return UnitsCompanion(
      id: Value(id),
      orgId: Value(orgId),
      updatedAt: Value(updatedAt),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      dirty: Value(dirty),
      retired: Value(retired),
      buildingId: Value(buildingId),
      name: Value(name),
      typeOfCare: typeOfCare == null && nullToAbsent
          ? const Value.absent()
          : Value(typeOfCare),
    );
  }

  factory Unit.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Unit(
      id: serializer.fromJson<String>(json['id']),
      orgId: serializer.fromJson<String>(json['orgId']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      dirty: serializer.fromJson<bool>(json['dirty']),
      retired: serializer.fromJson<bool>(json['retired']),
      buildingId: serializer.fromJson<String>(json['buildingId']),
      name: serializer.fromJson<String>(json['name']),
      typeOfCare: serializer.fromJson<String?>(json['typeOfCare']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'orgId': serializer.toJson<String>(orgId),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deviceId': serializer.toJson<String?>(deviceId),
      'dirty': serializer.toJson<bool>(dirty),
      'retired': serializer.toJson<bool>(retired),
      'buildingId': serializer.toJson<String>(buildingId),
      'name': serializer.toJson<String>(name),
      'typeOfCare': serializer.toJson<String?>(typeOfCare),
    };
  }

  Unit copyWith({
    String? id,
    String? orgId,
    DateTime? updatedAt,
    Value<String?> deviceId = const Value.absent(),
    bool? dirty,
    bool? retired,
    String? buildingId,
    String? name,
    Value<String?> typeOfCare = const Value.absent(),
  }) => Unit(
    id: id ?? this.id,
    orgId: orgId ?? this.orgId,
    updatedAt: updatedAt ?? this.updatedAt,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    dirty: dirty ?? this.dirty,
    retired: retired ?? this.retired,
    buildingId: buildingId ?? this.buildingId,
    name: name ?? this.name,
    typeOfCare: typeOfCare.present ? typeOfCare.value : this.typeOfCare,
  );
  Unit copyWithCompanion(UnitsCompanion data) {
    return Unit(
      id: data.id.present ? data.id.value : this.id,
      orgId: data.orgId.present ? data.orgId.value : this.orgId,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      dirty: data.dirty.present ? data.dirty.value : this.dirty,
      retired: data.retired.present ? data.retired.value : this.retired,
      buildingId: data.buildingId.present
          ? data.buildingId.value
          : this.buildingId,
      name: data.name.present ? data.name.value : this.name,
      typeOfCare: data.typeOfCare.present
          ? data.typeOfCare.value
          : this.typeOfCare,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Unit(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('buildingId: $buildingId, ')
          ..write('name: $name, ')
          ..write('typeOfCare: $typeOfCare')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    buildingId,
    name,
    typeOfCare,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Unit &&
          other.id == this.id &&
          other.orgId == this.orgId &&
          other.updatedAt == this.updatedAt &&
          other.deviceId == this.deviceId &&
          other.dirty == this.dirty &&
          other.retired == this.retired &&
          other.buildingId == this.buildingId &&
          other.name == this.name &&
          other.typeOfCare == this.typeOfCare);
}

class UnitsCompanion extends UpdateCompanion<Unit> {
  final Value<String> id;
  final Value<String> orgId;
  final Value<DateTime> updatedAt;
  final Value<String?> deviceId;
  final Value<bool> dirty;
  final Value<bool> retired;
  final Value<String> buildingId;
  final Value<String> name;
  final Value<String?> typeOfCare;
  final Value<int> rowid;
  const UnitsCompanion({
    this.id = const Value.absent(),
    this.orgId = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    this.buildingId = const Value.absent(),
    this.name = const Value.absent(),
    this.typeOfCare = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UnitsCompanion.insert({
    required String id,
    required String orgId,
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    required String buildingId,
    required String name,
    this.typeOfCare = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       orgId = Value(orgId),
       buildingId = Value(buildingId),
       name = Value(name);
  static Insertable<Unit> custom({
    Expression<String>? id,
    Expression<String>? orgId,
    Expression<DateTime>? updatedAt,
    Expression<String>? deviceId,
    Expression<bool>? dirty,
    Expression<bool>? retired,
    Expression<String>? buildingId,
    Expression<String>? name,
    Expression<String>? typeOfCare,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orgId != null) 'org_id': orgId,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (dirty != null) 'dirty': dirty,
      if (retired != null) 'retired': retired,
      if (buildingId != null) 'building_id': buildingId,
      if (name != null) 'name': name,
      if (typeOfCare != null) 'type_of_care': typeOfCare,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UnitsCompanion copyWith({
    Value<String>? id,
    Value<String>? orgId,
    Value<DateTime>? updatedAt,
    Value<String?>? deviceId,
    Value<bool>? dirty,
    Value<bool>? retired,
    Value<String>? buildingId,
    Value<String>? name,
    Value<String?>? typeOfCare,
    Value<int>? rowid,
  }) {
    return UnitsCompanion(
      id: id ?? this.id,
      orgId: orgId ?? this.orgId,
      updatedAt: updatedAt ?? this.updatedAt,
      deviceId: deviceId ?? this.deviceId,
      dirty: dirty ?? this.dirty,
      retired: retired ?? this.retired,
      buildingId: buildingId ?? this.buildingId,
      name: name ?? this.name,
      typeOfCare: typeOfCare ?? this.typeOfCare,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (orgId.present) {
      map['org_id'] = Variable<String>(orgId.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (dirty.present) {
      map['dirty'] = Variable<bool>(dirty.value);
    }
    if (retired.present) {
      map['retired'] = Variable<bool>(retired.value);
    }
    if (buildingId.present) {
      map['building_id'] = Variable<String>(buildingId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (typeOfCare.present) {
      map['type_of_care'] = Variable<String>(typeOfCare.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UnitsCompanion(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('buildingId: $buildingId, ')
          ..write('name: $name, ')
          ..write('typeOfCare: $typeOfCare, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RoomsTable extends Rooms with TableInfo<$RoomsTable, Room> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RoomsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orgIdMeta = const VerificationMeta('orgId');
  @override
  late final GeneratedColumn<String> orgId = GeneratedColumn<String>(
    'org_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dirtyMeta = const VerificationMeta('dirty');
  @override
  late final GeneratedColumn<bool> dirty = GeneratedColumn<bool>(
    'dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _retiredMeta = const VerificationMeta(
    'retired',
  );
  @override
  late final GeneratedColumn<bool> retired = GeneratedColumn<bool>(
    'retired',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("retired" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _sourceRoomIdMeta = const VerificationMeta(
    'sourceRoomId',
  );
  @override
  late final GeneratedColumn<int> sourceRoomId = GeneratedColumn<int>(
    'source_room_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _floorIdMeta = const VerificationMeta(
    'floorId',
  );
  @override
  late final GeneratedColumn<String> floorId = GeneratedColumn<String>(
    'floor_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES floors (id)',
    ),
  );
  static const VerificationMeta _unitIdMeta = const VerificationMeta('unitId');
  @override
  late final GeneratedColumn<String> unitId = GeneratedColumn<String>(
    'unit_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES units (id)',
    ),
  );
  static const VerificationMeta _numberMeta = const VerificationMeta('number');
  @override
  late final GeneratedColumn<String> number = GeneratedColumn<String>(
    'number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roomTypeMeta = const VerificationMeta(
    'roomType',
  );
  @override
  late final GeneratedColumn<String> roomType = GeneratedColumn<String>(
    'room_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _areaNsfMeta = const VerificationMeta(
    'areaNsf',
  );
  @override
  late final GeneratedColumn<double> areaNsf = GeneratedColumn<double>(
    'area_nsf',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _zoneMeta = const VerificationMeta('zone');
  @override
  late final GeneratedColumn<String> zone = GeneratedColumn<String>(
    'zone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _subBuildingIdMeta = const VerificationMeta(
    'subBuildingId',
  );
  @override
  late final GeneratedColumn<String> subBuildingId = GeneratedColumn<String>(
    'sub_building_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _extraJsonMeta = const VerificationMeta(
    'extraJson',
  );
  @override
  late final GeneratedColumn<String> extraJson = GeneratedColumn<String>(
    'extra_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    sourceRoomId,
    floorId,
    unitId,
    number,
    name,
    roomType,
    status,
    areaNsf,
    zone,
    subBuildingId,
    extraJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'rooms';
  @override
  VerificationContext validateIntegrity(
    Insertable<Room> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('org_id')) {
      context.handle(
        _orgIdMeta,
        orgId.isAcceptableOrUnknown(data['org_id']!, _orgIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orgIdMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('dirty')) {
      context.handle(
        _dirtyMeta,
        dirty.isAcceptableOrUnknown(data['dirty']!, _dirtyMeta),
      );
    }
    if (data.containsKey('retired')) {
      context.handle(
        _retiredMeta,
        retired.isAcceptableOrUnknown(data['retired']!, _retiredMeta),
      );
    }
    if (data.containsKey('source_room_id')) {
      context.handle(
        _sourceRoomIdMeta,
        sourceRoomId.isAcceptableOrUnknown(
          data['source_room_id']!,
          _sourceRoomIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceRoomIdMeta);
    }
    if (data.containsKey('floor_id')) {
      context.handle(
        _floorIdMeta,
        floorId.isAcceptableOrUnknown(data['floor_id']!, _floorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_floorIdMeta);
    }
    if (data.containsKey('unit_id')) {
      context.handle(
        _unitIdMeta,
        unitId.isAcceptableOrUnknown(data['unit_id']!, _unitIdMeta),
      );
    }
    if (data.containsKey('number')) {
      context.handle(
        _numberMeta,
        number.isAcceptableOrUnknown(data['number']!, _numberMeta),
      );
    } else if (isInserting) {
      context.missing(_numberMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('room_type')) {
      context.handle(
        _roomTypeMeta,
        roomType.isAcceptableOrUnknown(data['room_type']!, _roomTypeMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('area_nsf')) {
      context.handle(
        _areaNsfMeta,
        areaNsf.isAcceptableOrUnknown(data['area_nsf']!, _areaNsfMeta),
      );
    }
    if (data.containsKey('zone')) {
      context.handle(
        _zoneMeta,
        zone.isAcceptableOrUnknown(data['zone']!, _zoneMeta),
      );
    }
    if (data.containsKey('sub_building_id')) {
      context.handle(
        _subBuildingIdMeta,
        subBuildingId.isAcceptableOrUnknown(
          data['sub_building_id']!,
          _subBuildingIdMeta,
        ),
      );
    }
    if (data.containsKey('extra_json')) {
      context.handle(
        _extraJsonMeta,
        extraJson.isAcceptableOrUnknown(data['extra_json']!, _extraJsonMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Room map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Room(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      orgId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}org_id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      dirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}dirty'],
      )!,
      retired: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}retired'],
      )!,
      sourceRoomId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_room_id'],
      )!,
      floorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}floor_id'],
      )!,
      unitId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit_id'],
      ),
      number: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}number'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      roomType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room_type'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      ),
      areaNsf: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}area_nsf'],
      ),
      zone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}zone'],
      ),
      subBuildingId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sub_building_id'],
      ),
      extraJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}extra_json'],
      ),
    );
  }

  @override
  $RoomsTable createAlias(String alias) {
    return $RoomsTable(attachedDatabase, alias);
  }
}

class Room extends DataClass implements Insertable<Room> {
  final String id;
  final String orgId;
  final DateTime updatedAt;
  final String? deviceId;
  final bool dirty;
  final bool retired;

  /// Starfish "Room ID": the stable key for re-imports, surveys and plans.
  final int sourceRoomId;
  final String floorId;
  final String? unitId;
  final String number;
  final String name;
  final String? roomType;
  final String? status;
  final double? areaNsf;
  final String? zone;
  final String? subBuildingId;
  final String? extraJson;
  const Room({
    required this.id,
    required this.orgId,
    required this.updatedAt,
    this.deviceId,
    required this.dirty,
    required this.retired,
    required this.sourceRoomId,
    required this.floorId,
    this.unitId,
    required this.number,
    required this.name,
    this.roomType,
    this.status,
    this.areaNsf,
    this.zone,
    this.subBuildingId,
    this.extraJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['org_id'] = Variable<String>(orgId);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['dirty'] = Variable<bool>(dirty);
    map['retired'] = Variable<bool>(retired);
    map['source_room_id'] = Variable<int>(sourceRoomId);
    map['floor_id'] = Variable<String>(floorId);
    if (!nullToAbsent || unitId != null) {
      map['unit_id'] = Variable<String>(unitId);
    }
    map['number'] = Variable<String>(number);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || roomType != null) {
      map['room_type'] = Variable<String>(roomType);
    }
    if (!nullToAbsent || status != null) {
      map['status'] = Variable<String>(status);
    }
    if (!nullToAbsent || areaNsf != null) {
      map['area_nsf'] = Variable<double>(areaNsf);
    }
    if (!nullToAbsent || zone != null) {
      map['zone'] = Variable<String>(zone);
    }
    if (!nullToAbsent || subBuildingId != null) {
      map['sub_building_id'] = Variable<String>(subBuildingId);
    }
    if (!nullToAbsent || extraJson != null) {
      map['extra_json'] = Variable<String>(extraJson);
    }
    return map;
  }

  RoomsCompanion toCompanion(bool nullToAbsent) {
    return RoomsCompanion(
      id: Value(id),
      orgId: Value(orgId),
      updatedAt: Value(updatedAt),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      dirty: Value(dirty),
      retired: Value(retired),
      sourceRoomId: Value(sourceRoomId),
      floorId: Value(floorId),
      unitId: unitId == null && nullToAbsent
          ? const Value.absent()
          : Value(unitId),
      number: Value(number),
      name: Value(name),
      roomType: roomType == null && nullToAbsent
          ? const Value.absent()
          : Value(roomType),
      status: status == null && nullToAbsent
          ? const Value.absent()
          : Value(status),
      areaNsf: areaNsf == null && nullToAbsent
          ? const Value.absent()
          : Value(areaNsf),
      zone: zone == null && nullToAbsent ? const Value.absent() : Value(zone),
      subBuildingId: subBuildingId == null && nullToAbsent
          ? const Value.absent()
          : Value(subBuildingId),
      extraJson: extraJson == null && nullToAbsent
          ? const Value.absent()
          : Value(extraJson),
    );
  }

  factory Room.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Room(
      id: serializer.fromJson<String>(json['id']),
      orgId: serializer.fromJson<String>(json['orgId']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      dirty: serializer.fromJson<bool>(json['dirty']),
      retired: serializer.fromJson<bool>(json['retired']),
      sourceRoomId: serializer.fromJson<int>(json['sourceRoomId']),
      floorId: serializer.fromJson<String>(json['floorId']),
      unitId: serializer.fromJson<String?>(json['unitId']),
      number: serializer.fromJson<String>(json['number']),
      name: serializer.fromJson<String>(json['name']),
      roomType: serializer.fromJson<String?>(json['roomType']),
      status: serializer.fromJson<String?>(json['status']),
      areaNsf: serializer.fromJson<double?>(json['areaNsf']),
      zone: serializer.fromJson<String?>(json['zone']),
      subBuildingId: serializer.fromJson<String?>(json['subBuildingId']),
      extraJson: serializer.fromJson<String?>(json['extraJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'orgId': serializer.toJson<String>(orgId),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deviceId': serializer.toJson<String?>(deviceId),
      'dirty': serializer.toJson<bool>(dirty),
      'retired': serializer.toJson<bool>(retired),
      'sourceRoomId': serializer.toJson<int>(sourceRoomId),
      'floorId': serializer.toJson<String>(floorId),
      'unitId': serializer.toJson<String?>(unitId),
      'number': serializer.toJson<String>(number),
      'name': serializer.toJson<String>(name),
      'roomType': serializer.toJson<String?>(roomType),
      'status': serializer.toJson<String?>(status),
      'areaNsf': serializer.toJson<double?>(areaNsf),
      'zone': serializer.toJson<String?>(zone),
      'subBuildingId': serializer.toJson<String?>(subBuildingId),
      'extraJson': serializer.toJson<String?>(extraJson),
    };
  }

  Room copyWith({
    String? id,
    String? orgId,
    DateTime? updatedAt,
    Value<String?> deviceId = const Value.absent(),
    bool? dirty,
    bool? retired,
    int? sourceRoomId,
    String? floorId,
    Value<String?> unitId = const Value.absent(),
    String? number,
    String? name,
    Value<String?> roomType = const Value.absent(),
    Value<String?> status = const Value.absent(),
    Value<double?> areaNsf = const Value.absent(),
    Value<String?> zone = const Value.absent(),
    Value<String?> subBuildingId = const Value.absent(),
    Value<String?> extraJson = const Value.absent(),
  }) => Room(
    id: id ?? this.id,
    orgId: orgId ?? this.orgId,
    updatedAt: updatedAt ?? this.updatedAt,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    dirty: dirty ?? this.dirty,
    retired: retired ?? this.retired,
    sourceRoomId: sourceRoomId ?? this.sourceRoomId,
    floorId: floorId ?? this.floorId,
    unitId: unitId.present ? unitId.value : this.unitId,
    number: number ?? this.number,
    name: name ?? this.name,
    roomType: roomType.present ? roomType.value : this.roomType,
    status: status.present ? status.value : this.status,
    areaNsf: areaNsf.present ? areaNsf.value : this.areaNsf,
    zone: zone.present ? zone.value : this.zone,
    subBuildingId: subBuildingId.present
        ? subBuildingId.value
        : this.subBuildingId,
    extraJson: extraJson.present ? extraJson.value : this.extraJson,
  );
  Room copyWithCompanion(RoomsCompanion data) {
    return Room(
      id: data.id.present ? data.id.value : this.id,
      orgId: data.orgId.present ? data.orgId.value : this.orgId,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      dirty: data.dirty.present ? data.dirty.value : this.dirty,
      retired: data.retired.present ? data.retired.value : this.retired,
      sourceRoomId: data.sourceRoomId.present
          ? data.sourceRoomId.value
          : this.sourceRoomId,
      floorId: data.floorId.present ? data.floorId.value : this.floorId,
      unitId: data.unitId.present ? data.unitId.value : this.unitId,
      number: data.number.present ? data.number.value : this.number,
      name: data.name.present ? data.name.value : this.name,
      roomType: data.roomType.present ? data.roomType.value : this.roomType,
      status: data.status.present ? data.status.value : this.status,
      areaNsf: data.areaNsf.present ? data.areaNsf.value : this.areaNsf,
      zone: data.zone.present ? data.zone.value : this.zone,
      subBuildingId: data.subBuildingId.present
          ? data.subBuildingId.value
          : this.subBuildingId,
      extraJson: data.extraJson.present ? data.extraJson.value : this.extraJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Room(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('sourceRoomId: $sourceRoomId, ')
          ..write('floorId: $floorId, ')
          ..write('unitId: $unitId, ')
          ..write('number: $number, ')
          ..write('name: $name, ')
          ..write('roomType: $roomType, ')
          ..write('status: $status, ')
          ..write('areaNsf: $areaNsf, ')
          ..write('zone: $zone, ')
          ..write('subBuildingId: $subBuildingId, ')
          ..write('extraJson: $extraJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    sourceRoomId,
    floorId,
    unitId,
    number,
    name,
    roomType,
    status,
    areaNsf,
    zone,
    subBuildingId,
    extraJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Room &&
          other.id == this.id &&
          other.orgId == this.orgId &&
          other.updatedAt == this.updatedAt &&
          other.deviceId == this.deviceId &&
          other.dirty == this.dirty &&
          other.retired == this.retired &&
          other.sourceRoomId == this.sourceRoomId &&
          other.floorId == this.floorId &&
          other.unitId == this.unitId &&
          other.number == this.number &&
          other.name == this.name &&
          other.roomType == this.roomType &&
          other.status == this.status &&
          other.areaNsf == this.areaNsf &&
          other.zone == this.zone &&
          other.subBuildingId == this.subBuildingId &&
          other.extraJson == this.extraJson);
}

class RoomsCompanion extends UpdateCompanion<Room> {
  final Value<String> id;
  final Value<String> orgId;
  final Value<DateTime> updatedAt;
  final Value<String?> deviceId;
  final Value<bool> dirty;
  final Value<bool> retired;
  final Value<int> sourceRoomId;
  final Value<String> floorId;
  final Value<String?> unitId;
  final Value<String> number;
  final Value<String> name;
  final Value<String?> roomType;
  final Value<String?> status;
  final Value<double?> areaNsf;
  final Value<String?> zone;
  final Value<String?> subBuildingId;
  final Value<String?> extraJson;
  final Value<int> rowid;
  const RoomsCompanion({
    this.id = const Value.absent(),
    this.orgId = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    this.sourceRoomId = const Value.absent(),
    this.floorId = const Value.absent(),
    this.unitId = const Value.absent(),
    this.number = const Value.absent(),
    this.name = const Value.absent(),
    this.roomType = const Value.absent(),
    this.status = const Value.absent(),
    this.areaNsf = const Value.absent(),
    this.zone = const Value.absent(),
    this.subBuildingId = const Value.absent(),
    this.extraJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RoomsCompanion.insert({
    required String id,
    required String orgId,
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    required int sourceRoomId,
    required String floorId,
    this.unitId = const Value.absent(),
    required String number,
    required String name,
    this.roomType = const Value.absent(),
    this.status = const Value.absent(),
    this.areaNsf = const Value.absent(),
    this.zone = const Value.absent(),
    this.subBuildingId = const Value.absent(),
    this.extraJson = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       orgId = Value(orgId),
       sourceRoomId = Value(sourceRoomId),
       floorId = Value(floorId),
       number = Value(number),
       name = Value(name);
  static Insertable<Room> custom({
    Expression<String>? id,
    Expression<String>? orgId,
    Expression<DateTime>? updatedAt,
    Expression<String>? deviceId,
    Expression<bool>? dirty,
    Expression<bool>? retired,
    Expression<int>? sourceRoomId,
    Expression<String>? floorId,
    Expression<String>? unitId,
    Expression<String>? number,
    Expression<String>? name,
    Expression<String>? roomType,
    Expression<String>? status,
    Expression<double>? areaNsf,
    Expression<String>? zone,
    Expression<String>? subBuildingId,
    Expression<String>? extraJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orgId != null) 'org_id': orgId,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (dirty != null) 'dirty': dirty,
      if (retired != null) 'retired': retired,
      if (sourceRoomId != null) 'source_room_id': sourceRoomId,
      if (floorId != null) 'floor_id': floorId,
      if (unitId != null) 'unit_id': unitId,
      if (number != null) 'number': number,
      if (name != null) 'name': name,
      if (roomType != null) 'room_type': roomType,
      if (status != null) 'status': status,
      if (areaNsf != null) 'area_nsf': areaNsf,
      if (zone != null) 'zone': zone,
      if (subBuildingId != null) 'sub_building_id': subBuildingId,
      if (extraJson != null) 'extra_json': extraJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RoomsCompanion copyWith({
    Value<String>? id,
    Value<String>? orgId,
    Value<DateTime>? updatedAt,
    Value<String?>? deviceId,
    Value<bool>? dirty,
    Value<bool>? retired,
    Value<int>? sourceRoomId,
    Value<String>? floorId,
    Value<String?>? unitId,
    Value<String>? number,
    Value<String>? name,
    Value<String?>? roomType,
    Value<String?>? status,
    Value<double?>? areaNsf,
    Value<String?>? zone,
    Value<String?>? subBuildingId,
    Value<String?>? extraJson,
    Value<int>? rowid,
  }) {
    return RoomsCompanion(
      id: id ?? this.id,
      orgId: orgId ?? this.orgId,
      updatedAt: updatedAt ?? this.updatedAt,
      deviceId: deviceId ?? this.deviceId,
      dirty: dirty ?? this.dirty,
      retired: retired ?? this.retired,
      sourceRoomId: sourceRoomId ?? this.sourceRoomId,
      floorId: floorId ?? this.floorId,
      unitId: unitId ?? this.unitId,
      number: number ?? this.number,
      name: name ?? this.name,
      roomType: roomType ?? this.roomType,
      status: status ?? this.status,
      areaNsf: areaNsf ?? this.areaNsf,
      zone: zone ?? this.zone,
      subBuildingId: subBuildingId ?? this.subBuildingId,
      extraJson: extraJson ?? this.extraJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (orgId.present) {
      map['org_id'] = Variable<String>(orgId.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (dirty.present) {
      map['dirty'] = Variable<bool>(dirty.value);
    }
    if (retired.present) {
      map['retired'] = Variable<bool>(retired.value);
    }
    if (sourceRoomId.present) {
      map['source_room_id'] = Variable<int>(sourceRoomId.value);
    }
    if (floorId.present) {
      map['floor_id'] = Variable<String>(floorId.value);
    }
    if (unitId.present) {
      map['unit_id'] = Variable<String>(unitId.value);
    }
    if (number.present) {
      map['number'] = Variable<String>(number.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (roomType.present) {
      map['room_type'] = Variable<String>(roomType.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (areaNsf.present) {
      map['area_nsf'] = Variable<double>(areaNsf.value);
    }
    if (zone.present) {
      map['zone'] = Variable<String>(zone.value);
    }
    if (subBuildingId.present) {
      map['sub_building_id'] = Variable<String>(subBuildingId.value);
    }
    if (extraJson.present) {
      map['extra_json'] = Variable<String>(extraJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoomsCompanion(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('sourceRoomId: $sourceRoomId, ')
          ..write('floorId: $floorId, ')
          ..write('unitId: $unitId, ')
          ..write('number: $number, ')
          ..write('name: $name, ')
          ..write('roomType: $roomType, ')
          ..write('status: $status, ')
          ..write('areaNsf: $areaNsf, ')
          ..write('zone: $zone, ')
          ..write('subBuildingId: $subBuildingId, ')
          ..write('extraJson: $extraJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ImportBatchesTable extends ImportBatches
    with TableInfo<$ImportBatchesTable, ImportBatch> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ImportBatchesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orgIdMeta = const VerificationMeta('orgId');
  @override
  late final GeneratedColumn<String> orgId = GeneratedColumn<String>(
    'org_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dirtyMeta = const VerificationMeta('dirty');
  @override
  late final GeneratedColumn<bool> dirty = GeneratedColumn<bool>(
    'dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _retiredMeta = const VerificationMeta(
    'retired',
  );
  @override
  late final GeneratedColumn<bool> retired = GeneratedColumn<bool>(
    'retired',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("retired" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fileNameMeta = const VerificationMeta(
    'fileName',
  );
  @override
  late final GeneratedColumn<String> fileName = GeneratedColumn<String>(
    'file_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _importedByMeta = const VerificationMeta(
    'importedBy',
  );
  @override
  late final GeneratedColumn<String> importedBy = GeneratedColumn<String>(
    'imported_by',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _importedAtMeta = const VerificationMeta(
    'importedAt',
  );
  @override
  late final GeneratedColumn<DateTime> importedAt = GeneratedColumn<DateTime>(
    'imported_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _addedMeta = const VerificationMeta('added');
  @override
  late final GeneratedColumn<int> added = GeneratedColumn<int>(
    'added',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _changedMeta = const VerificationMeta(
    'changed',
  );
  @override
  late final GeneratedColumn<int> changed = GeneratedColumn<int>(
    'changed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _retiredCountMeta = const VerificationMeta(
    'retiredCount',
  );
  @override
  late final GeneratedColumn<int> retiredCount = GeneratedColumn<int>(
    'retired_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _rejectedMeta = const VerificationMeta(
    'rejected',
  );
  @override
  late final GeneratedColumn<int> rejected = GeneratedColumn<int>(
    'rejected',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    kind,
    fileName,
    importedBy,
    importedAt,
    added,
    changed,
    retiredCount,
    rejected,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'import_batches';
  @override
  VerificationContext validateIntegrity(
    Insertable<ImportBatch> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('org_id')) {
      context.handle(
        _orgIdMeta,
        orgId.isAcceptableOrUnknown(data['org_id']!, _orgIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orgIdMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('dirty')) {
      context.handle(
        _dirtyMeta,
        dirty.isAcceptableOrUnknown(data['dirty']!, _dirtyMeta),
      );
    }
    if (data.containsKey('retired')) {
      context.handle(
        _retiredMeta,
        retired.isAcceptableOrUnknown(data['retired']!, _retiredMeta),
      );
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('file_name')) {
      context.handle(
        _fileNameMeta,
        fileName.isAcceptableOrUnknown(data['file_name']!, _fileNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fileNameMeta);
    }
    if (data.containsKey('imported_by')) {
      context.handle(
        _importedByMeta,
        importedBy.isAcceptableOrUnknown(data['imported_by']!, _importedByMeta),
      );
    } else if (isInserting) {
      context.missing(_importedByMeta);
    }
    if (data.containsKey('imported_at')) {
      context.handle(
        _importedAtMeta,
        importedAt.isAcceptableOrUnknown(data['imported_at']!, _importedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_importedAtMeta);
    }
    if (data.containsKey('added')) {
      context.handle(
        _addedMeta,
        added.isAcceptableOrUnknown(data['added']!, _addedMeta),
      );
    }
    if (data.containsKey('changed')) {
      context.handle(
        _changedMeta,
        changed.isAcceptableOrUnknown(data['changed']!, _changedMeta),
      );
    }
    if (data.containsKey('retired_count')) {
      context.handle(
        _retiredCountMeta,
        retiredCount.isAcceptableOrUnknown(
          data['retired_count']!,
          _retiredCountMeta,
        ),
      );
    }
    if (data.containsKey('rejected')) {
      context.handle(
        _rejectedMeta,
        rejected.isAcceptableOrUnknown(data['rejected']!, _rejectedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ImportBatch map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ImportBatch(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      orgId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}org_id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      dirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}dirty'],
      )!,
      retired: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}retired'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      fileName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_name'],
      )!,
      importedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}imported_by'],
      )!,
      importedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}imported_at'],
      )!,
      added: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}added'],
      )!,
      changed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}changed'],
      )!,
      retiredCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}retired_count'],
      )!,
      rejected: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rejected'],
      )!,
    );
  }

  @override
  $ImportBatchesTable createAlias(String alias) {
    return $ImportBatchesTable(attachedDatabase, alias);
  }
}

class ImportBatch extends DataClass implements Insertable<ImportBatch> {
  final String id;
  final String orgId;
  final DateTime updatedAt;
  final String? deviceId;
  final bool dirty;
  final bool retired;
  final String kind;
  final String fileName;
  final String importedBy;
  final DateTime importedAt;
  final int added;
  final int changed;
  final int retiredCount;
  final int rejected;
  const ImportBatch({
    required this.id,
    required this.orgId,
    required this.updatedAt,
    this.deviceId,
    required this.dirty,
    required this.retired,
    required this.kind,
    required this.fileName,
    required this.importedBy,
    required this.importedAt,
    required this.added,
    required this.changed,
    required this.retiredCount,
    required this.rejected,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['org_id'] = Variable<String>(orgId);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['dirty'] = Variable<bool>(dirty);
    map['retired'] = Variable<bool>(retired);
    map['kind'] = Variable<String>(kind);
    map['file_name'] = Variable<String>(fileName);
    map['imported_by'] = Variable<String>(importedBy);
    map['imported_at'] = Variable<DateTime>(importedAt);
    map['added'] = Variable<int>(added);
    map['changed'] = Variable<int>(changed);
    map['retired_count'] = Variable<int>(retiredCount);
    map['rejected'] = Variable<int>(rejected);
    return map;
  }

  ImportBatchesCompanion toCompanion(bool nullToAbsent) {
    return ImportBatchesCompanion(
      id: Value(id),
      orgId: Value(orgId),
      updatedAt: Value(updatedAt),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      dirty: Value(dirty),
      retired: Value(retired),
      kind: Value(kind),
      fileName: Value(fileName),
      importedBy: Value(importedBy),
      importedAt: Value(importedAt),
      added: Value(added),
      changed: Value(changed),
      retiredCount: Value(retiredCount),
      rejected: Value(rejected),
    );
  }

  factory ImportBatch.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ImportBatch(
      id: serializer.fromJson<String>(json['id']),
      orgId: serializer.fromJson<String>(json['orgId']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      dirty: serializer.fromJson<bool>(json['dirty']),
      retired: serializer.fromJson<bool>(json['retired']),
      kind: serializer.fromJson<String>(json['kind']),
      fileName: serializer.fromJson<String>(json['fileName']),
      importedBy: serializer.fromJson<String>(json['importedBy']),
      importedAt: serializer.fromJson<DateTime>(json['importedAt']),
      added: serializer.fromJson<int>(json['added']),
      changed: serializer.fromJson<int>(json['changed']),
      retiredCount: serializer.fromJson<int>(json['retiredCount']),
      rejected: serializer.fromJson<int>(json['rejected']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'orgId': serializer.toJson<String>(orgId),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deviceId': serializer.toJson<String?>(deviceId),
      'dirty': serializer.toJson<bool>(dirty),
      'retired': serializer.toJson<bool>(retired),
      'kind': serializer.toJson<String>(kind),
      'fileName': serializer.toJson<String>(fileName),
      'importedBy': serializer.toJson<String>(importedBy),
      'importedAt': serializer.toJson<DateTime>(importedAt),
      'added': serializer.toJson<int>(added),
      'changed': serializer.toJson<int>(changed),
      'retiredCount': serializer.toJson<int>(retiredCount),
      'rejected': serializer.toJson<int>(rejected),
    };
  }

  ImportBatch copyWith({
    String? id,
    String? orgId,
    DateTime? updatedAt,
    Value<String?> deviceId = const Value.absent(),
    bool? dirty,
    bool? retired,
    String? kind,
    String? fileName,
    String? importedBy,
    DateTime? importedAt,
    int? added,
    int? changed,
    int? retiredCount,
    int? rejected,
  }) => ImportBatch(
    id: id ?? this.id,
    orgId: orgId ?? this.orgId,
    updatedAt: updatedAt ?? this.updatedAt,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    dirty: dirty ?? this.dirty,
    retired: retired ?? this.retired,
    kind: kind ?? this.kind,
    fileName: fileName ?? this.fileName,
    importedBy: importedBy ?? this.importedBy,
    importedAt: importedAt ?? this.importedAt,
    added: added ?? this.added,
    changed: changed ?? this.changed,
    retiredCount: retiredCount ?? this.retiredCount,
    rejected: rejected ?? this.rejected,
  );
  ImportBatch copyWithCompanion(ImportBatchesCompanion data) {
    return ImportBatch(
      id: data.id.present ? data.id.value : this.id,
      orgId: data.orgId.present ? data.orgId.value : this.orgId,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      dirty: data.dirty.present ? data.dirty.value : this.dirty,
      retired: data.retired.present ? data.retired.value : this.retired,
      kind: data.kind.present ? data.kind.value : this.kind,
      fileName: data.fileName.present ? data.fileName.value : this.fileName,
      importedBy: data.importedBy.present
          ? data.importedBy.value
          : this.importedBy,
      importedAt: data.importedAt.present
          ? data.importedAt.value
          : this.importedAt,
      added: data.added.present ? data.added.value : this.added,
      changed: data.changed.present ? data.changed.value : this.changed,
      retiredCount: data.retiredCount.present
          ? data.retiredCount.value
          : this.retiredCount,
      rejected: data.rejected.present ? data.rejected.value : this.rejected,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ImportBatch(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('kind: $kind, ')
          ..write('fileName: $fileName, ')
          ..write('importedBy: $importedBy, ')
          ..write('importedAt: $importedAt, ')
          ..write('added: $added, ')
          ..write('changed: $changed, ')
          ..write('retiredCount: $retiredCount, ')
          ..write('rejected: $rejected')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    kind,
    fileName,
    importedBy,
    importedAt,
    added,
    changed,
    retiredCount,
    rejected,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ImportBatch &&
          other.id == this.id &&
          other.orgId == this.orgId &&
          other.updatedAt == this.updatedAt &&
          other.deviceId == this.deviceId &&
          other.dirty == this.dirty &&
          other.retired == this.retired &&
          other.kind == this.kind &&
          other.fileName == this.fileName &&
          other.importedBy == this.importedBy &&
          other.importedAt == this.importedAt &&
          other.added == this.added &&
          other.changed == this.changed &&
          other.retiredCount == this.retiredCount &&
          other.rejected == this.rejected);
}

class ImportBatchesCompanion extends UpdateCompanion<ImportBatch> {
  final Value<String> id;
  final Value<String> orgId;
  final Value<DateTime> updatedAt;
  final Value<String?> deviceId;
  final Value<bool> dirty;
  final Value<bool> retired;
  final Value<String> kind;
  final Value<String> fileName;
  final Value<String> importedBy;
  final Value<DateTime> importedAt;
  final Value<int> added;
  final Value<int> changed;
  final Value<int> retiredCount;
  final Value<int> rejected;
  final Value<int> rowid;
  const ImportBatchesCompanion({
    this.id = const Value.absent(),
    this.orgId = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    this.kind = const Value.absent(),
    this.fileName = const Value.absent(),
    this.importedBy = const Value.absent(),
    this.importedAt = const Value.absent(),
    this.added = const Value.absent(),
    this.changed = const Value.absent(),
    this.retiredCount = const Value.absent(),
    this.rejected = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ImportBatchesCompanion.insert({
    required String id,
    required String orgId,
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    required String kind,
    required String fileName,
    required String importedBy,
    required DateTime importedAt,
    this.added = const Value.absent(),
    this.changed = const Value.absent(),
    this.retiredCount = const Value.absent(),
    this.rejected = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       orgId = Value(orgId),
       kind = Value(kind),
       fileName = Value(fileName),
       importedBy = Value(importedBy),
       importedAt = Value(importedAt);
  static Insertable<ImportBatch> custom({
    Expression<String>? id,
    Expression<String>? orgId,
    Expression<DateTime>? updatedAt,
    Expression<String>? deviceId,
    Expression<bool>? dirty,
    Expression<bool>? retired,
    Expression<String>? kind,
    Expression<String>? fileName,
    Expression<String>? importedBy,
    Expression<DateTime>? importedAt,
    Expression<int>? added,
    Expression<int>? changed,
    Expression<int>? retiredCount,
    Expression<int>? rejected,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orgId != null) 'org_id': orgId,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (dirty != null) 'dirty': dirty,
      if (retired != null) 'retired': retired,
      if (kind != null) 'kind': kind,
      if (fileName != null) 'file_name': fileName,
      if (importedBy != null) 'imported_by': importedBy,
      if (importedAt != null) 'imported_at': importedAt,
      if (added != null) 'added': added,
      if (changed != null) 'changed': changed,
      if (retiredCount != null) 'retired_count': retiredCount,
      if (rejected != null) 'rejected': rejected,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ImportBatchesCompanion copyWith({
    Value<String>? id,
    Value<String>? orgId,
    Value<DateTime>? updatedAt,
    Value<String?>? deviceId,
    Value<bool>? dirty,
    Value<bool>? retired,
    Value<String>? kind,
    Value<String>? fileName,
    Value<String>? importedBy,
    Value<DateTime>? importedAt,
    Value<int>? added,
    Value<int>? changed,
    Value<int>? retiredCount,
    Value<int>? rejected,
    Value<int>? rowid,
  }) {
    return ImportBatchesCompanion(
      id: id ?? this.id,
      orgId: orgId ?? this.orgId,
      updatedAt: updatedAt ?? this.updatedAt,
      deviceId: deviceId ?? this.deviceId,
      dirty: dirty ?? this.dirty,
      retired: retired ?? this.retired,
      kind: kind ?? this.kind,
      fileName: fileName ?? this.fileName,
      importedBy: importedBy ?? this.importedBy,
      importedAt: importedAt ?? this.importedAt,
      added: added ?? this.added,
      changed: changed ?? this.changed,
      retiredCount: retiredCount ?? this.retiredCount,
      rejected: rejected ?? this.rejected,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (orgId.present) {
      map['org_id'] = Variable<String>(orgId.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (dirty.present) {
      map['dirty'] = Variable<bool>(dirty.value);
    }
    if (retired.present) {
      map['retired'] = Variable<bool>(retired.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (fileName.present) {
      map['file_name'] = Variable<String>(fileName.value);
    }
    if (importedBy.present) {
      map['imported_by'] = Variable<String>(importedBy.value);
    }
    if (importedAt.present) {
      map['imported_at'] = Variable<DateTime>(importedAt.value);
    }
    if (added.present) {
      map['added'] = Variable<int>(added.value);
    }
    if (changed.present) {
      map['changed'] = Variable<int>(changed.value);
    }
    if (retiredCount.present) {
      map['retired_count'] = Variable<int>(retiredCount.value);
    }
    if (rejected.present) {
      map['rejected'] = Variable<int>(rejected.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ImportBatchesCompanion(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('kind: $kind, ')
          ..write('fileName: $fileName, ')
          ..write('importedBy: $importedBy, ')
          ..write('importedAt: $importedAt, ')
          ..write('added: $added, ')
          ..write('changed: $changed, ')
          ..write('retiredCount: $retiredCount, ')
          ..write('rejected: $rejected, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RatingScalesTable extends RatingScales
    with TableInfo<$RatingScalesTable, RatingScale> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RatingScalesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orgIdMeta = const VerificationMeta('orgId');
  @override
  late final GeneratedColumn<String> orgId = GeneratedColumn<String>(
    'org_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dirtyMeta = const VerificationMeta('dirty');
  @override
  late final GeneratedColumn<bool> dirty = GeneratedColumn<bool>(
    'dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _retiredMeta = const VerificationMeta(
    'retired',
  );
  @override
  late final GeneratedColumn<bool> retired = GeneratedColumn<bool>(
    'retired',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("retired" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valuesJsonMeta = const VerificationMeta(
    'valuesJson',
  );
  @override
  late final GeneratedColumn<String> valuesJson = GeneratedColumn<String>(
    'values_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    name,
    valuesJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'rating_scales';
  @override
  VerificationContext validateIntegrity(
    Insertable<RatingScale> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('org_id')) {
      context.handle(
        _orgIdMeta,
        orgId.isAcceptableOrUnknown(data['org_id']!, _orgIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orgIdMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('dirty')) {
      context.handle(
        _dirtyMeta,
        dirty.isAcceptableOrUnknown(data['dirty']!, _dirtyMeta),
      );
    }
    if (data.containsKey('retired')) {
      context.handle(
        _retiredMeta,
        retired.isAcceptableOrUnknown(data['retired']!, _retiredMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('values_json')) {
      context.handle(
        _valuesJsonMeta,
        valuesJson.isAcceptableOrUnknown(data['values_json']!, _valuesJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_valuesJsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RatingScale map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RatingScale(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      orgId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}org_id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      dirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}dirty'],
      )!,
      retired: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}retired'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      valuesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}values_json'],
      )!,
    );
  }

  @override
  $RatingScalesTable createAlias(String alias) {
    return $RatingScalesTable(attachedDatabase, alias);
  }
}

class RatingScale extends DataClass implements Insertable<RatingScale> {
  final String id;
  final String orgId;
  final DateTime updatedAt;
  final String? deviceId;
  final bool dirty;
  final bool retired;
  final String name;

  /// JSON list of {value, label, color, score}; see domain/rating_scale.dart
  final String valuesJson;
  const RatingScale({
    required this.id,
    required this.orgId,
    required this.updatedAt,
    this.deviceId,
    required this.dirty,
    required this.retired,
    required this.name,
    required this.valuesJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['org_id'] = Variable<String>(orgId);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['dirty'] = Variable<bool>(dirty);
    map['retired'] = Variable<bool>(retired);
    map['name'] = Variable<String>(name);
    map['values_json'] = Variable<String>(valuesJson);
    return map;
  }

  RatingScalesCompanion toCompanion(bool nullToAbsent) {
    return RatingScalesCompanion(
      id: Value(id),
      orgId: Value(orgId),
      updatedAt: Value(updatedAt),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      dirty: Value(dirty),
      retired: Value(retired),
      name: Value(name),
      valuesJson: Value(valuesJson),
    );
  }

  factory RatingScale.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RatingScale(
      id: serializer.fromJson<String>(json['id']),
      orgId: serializer.fromJson<String>(json['orgId']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      dirty: serializer.fromJson<bool>(json['dirty']),
      retired: serializer.fromJson<bool>(json['retired']),
      name: serializer.fromJson<String>(json['name']),
      valuesJson: serializer.fromJson<String>(json['valuesJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'orgId': serializer.toJson<String>(orgId),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deviceId': serializer.toJson<String?>(deviceId),
      'dirty': serializer.toJson<bool>(dirty),
      'retired': serializer.toJson<bool>(retired),
      'name': serializer.toJson<String>(name),
      'valuesJson': serializer.toJson<String>(valuesJson),
    };
  }

  RatingScale copyWith({
    String? id,
    String? orgId,
    DateTime? updatedAt,
    Value<String?> deviceId = const Value.absent(),
    bool? dirty,
    bool? retired,
    String? name,
    String? valuesJson,
  }) => RatingScale(
    id: id ?? this.id,
    orgId: orgId ?? this.orgId,
    updatedAt: updatedAt ?? this.updatedAt,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    dirty: dirty ?? this.dirty,
    retired: retired ?? this.retired,
    name: name ?? this.name,
    valuesJson: valuesJson ?? this.valuesJson,
  );
  RatingScale copyWithCompanion(RatingScalesCompanion data) {
    return RatingScale(
      id: data.id.present ? data.id.value : this.id,
      orgId: data.orgId.present ? data.orgId.value : this.orgId,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      dirty: data.dirty.present ? data.dirty.value : this.dirty,
      retired: data.retired.present ? data.retired.value : this.retired,
      name: data.name.present ? data.name.value : this.name,
      valuesJson: data.valuesJson.present
          ? data.valuesJson.value
          : this.valuesJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RatingScale(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('name: $name, ')
          ..write('valuesJson: $valuesJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    name,
    valuesJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RatingScale &&
          other.id == this.id &&
          other.orgId == this.orgId &&
          other.updatedAt == this.updatedAt &&
          other.deviceId == this.deviceId &&
          other.dirty == this.dirty &&
          other.retired == this.retired &&
          other.name == this.name &&
          other.valuesJson == this.valuesJson);
}

class RatingScalesCompanion extends UpdateCompanion<RatingScale> {
  final Value<String> id;
  final Value<String> orgId;
  final Value<DateTime> updatedAt;
  final Value<String?> deviceId;
  final Value<bool> dirty;
  final Value<bool> retired;
  final Value<String> name;
  final Value<String> valuesJson;
  final Value<int> rowid;
  const RatingScalesCompanion({
    this.id = const Value.absent(),
    this.orgId = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    this.name = const Value.absent(),
    this.valuesJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RatingScalesCompanion.insert({
    required String id,
    required String orgId,
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    required String name,
    required String valuesJson,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       orgId = Value(orgId),
       name = Value(name),
       valuesJson = Value(valuesJson);
  static Insertable<RatingScale> custom({
    Expression<String>? id,
    Expression<String>? orgId,
    Expression<DateTime>? updatedAt,
    Expression<String>? deviceId,
    Expression<bool>? dirty,
    Expression<bool>? retired,
    Expression<String>? name,
    Expression<String>? valuesJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orgId != null) 'org_id': orgId,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (dirty != null) 'dirty': dirty,
      if (retired != null) 'retired': retired,
      if (name != null) 'name': name,
      if (valuesJson != null) 'values_json': valuesJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RatingScalesCompanion copyWith({
    Value<String>? id,
    Value<String>? orgId,
    Value<DateTime>? updatedAt,
    Value<String?>? deviceId,
    Value<bool>? dirty,
    Value<bool>? retired,
    Value<String>? name,
    Value<String>? valuesJson,
    Value<int>? rowid,
  }) {
    return RatingScalesCompanion(
      id: id ?? this.id,
      orgId: orgId ?? this.orgId,
      updatedAt: updatedAt ?? this.updatedAt,
      deviceId: deviceId ?? this.deviceId,
      dirty: dirty ?? this.dirty,
      retired: retired ?? this.retired,
      name: name ?? this.name,
      valuesJson: valuesJson ?? this.valuesJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (orgId.present) {
      map['org_id'] = Variable<String>(orgId.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (dirty.present) {
      map['dirty'] = Variable<bool>(dirty.value);
    }
    if (retired.present) {
      map['retired'] = Variable<bool>(retired.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (valuesJson.present) {
      map['values_json'] = Variable<String>(valuesJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RatingScalesCompanion(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('name: $name, ')
          ..write('valuesJson: $valuesJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TemplatesTable extends Templates
    with TableInfo<$TemplatesTable, Template> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TemplatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orgIdMeta = const VerificationMeta('orgId');
  @override
  late final GeneratedColumn<String> orgId = GeneratedColumn<String>(
    'org_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dirtyMeta = const VerificationMeta('dirty');
  @override
  late final GeneratedColumn<bool> dirty = GeneratedColumn<bool>(
    'dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _retiredMeta = const VerificationMeta(
    'retired',
  );
  @override
  late final GeneratedColumn<bool> retired = GeneratedColumn<bool>(
    'retired',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("retired" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _templateKeyMeta = const VerificationMeta(
    'templateKey',
  );
  @override
  late final GeneratedColumn<String> templateKey = GeneratedColumn<String>(
    'template_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _disciplineMeta = const VerificationMeta(
    'discipline',
  );
  @override
  late final GeneratedColumn<String> discipline = GeneratedColumn<String>(
    'discipline',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scaleIdMeta = const VerificationMeta(
    'scaleId',
  );
  @override
  late final GeneratedColumn<String> scaleId = GeneratedColumn<String>(
    'scale_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES rating_scales (id)',
    ),
  );
  static const VerificationMeta _publishedMeta = const VerificationMeta(
    'published',
  );
  @override
  late final GeneratedColumn<bool> published = GeneratedColumn<bool>(
    'published',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("published" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _optionalPackMeta = const VerificationMeta(
    'optionalPack',
  );
  @override
  late final GeneratedColumn<bool> optionalPack = GeneratedColumn<bool>(
    'optional_pack',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("optional_pack" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _subjectTypeMeta = const VerificationMeta(
    'subjectType',
  );
  @override
  late final GeneratedColumn<String> subjectType = GeneratedColumn<String>(
    'subject_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('room'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    templateKey,
    version,
    name,
    discipline,
    scaleId,
    published,
    optionalPack,
    subjectType,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'templates';
  @override
  VerificationContext validateIntegrity(
    Insertable<Template> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('org_id')) {
      context.handle(
        _orgIdMeta,
        orgId.isAcceptableOrUnknown(data['org_id']!, _orgIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orgIdMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('dirty')) {
      context.handle(
        _dirtyMeta,
        dirty.isAcceptableOrUnknown(data['dirty']!, _dirtyMeta),
      );
    }
    if (data.containsKey('retired')) {
      context.handle(
        _retiredMeta,
        retired.isAcceptableOrUnknown(data['retired']!, _retiredMeta),
      );
    }
    if (data.containsKey('template_key')) {
      context.handle(
        _templateKeyMeta,
        templateKey.isAcceptableOrUnknown(
          data['template_key']!,
          _templateKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_templateKeyMeta);
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    } else if (isInserting) {
      context.missing(_versionMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('discipline')) {
      context.handle(
        _disciplineMeta,
        discipline.isAcceptableOrUnknown(data['discipline']!, _disciplineMeta),
      );
    } else if (isInserting) {
      context.missing(_disciplineMeta);
    }
    if (data.containsKey('scale_id')) {
      context.handle(
        _scaleIdMeta,
        scaleId.isAcceptableOrUnknown(data['scale_id']!, _scaleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_scaleIdMeta);
    }
    if (data.containsKey('published')) {
      context.handle(
        _publishedMeta,
        published.isAcceptableOrUnknown(data['published']!, _publishedMeta),
      );
    }
    if (data.containsKey('optional_pack')) {
      context.handle(
        _optionalPackMeta,
        optionalPack.isAcceptableOrUnknown(
          data['optional_pack']!,
          _optionalPackMeta,
        ),
      );
    }
    if (data.containsKey('subject_type')) {
      context.handle(
        _subjectTypeMeta,
        subjectType.isAcceptableOrUnknown(
          data['subject_type']!,
          _subjectTypeMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Template map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Template(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      orgId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}org_id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      dirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}dirty'],
      )!,
      retired: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}retired'],
      )!,
      templateKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}template_key'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      discipline: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}discipline'],
      )!,
      scaleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scale_id'],
      )!,
      published: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}published'],
      )!,
      optionalPack: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}optional_pack'],
      )!,
      subjectType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subject_type'],
      )!,
    );
  }

  @override
  $TemplatesTable createAlias(String alias) {
    return $TemplatesTable(attachedDatabase, alias);
  }
}

class Template extends DataClass implements Insertable<Template> {
  final String id;
  final String orgId;
  final DateTime updatedAt;
  final String? deviceId;
  final bool dirty;
  final bool retired;
  final String templateKey;
  final int version;
  final String name;
  final String discipline;
  final String scaleId;
  final bool published;
  final bool optionalPack;

  /// What the template rates: 'room' now; 'asset' (pins on the plan) in phase 2.
  /// See docs/assets-phase2.md.
  final String subjectType;
  const Template({
    required this.id,
    required this.orgId,
    required this.updatedAt,
    this.deviceId,
    required this.dirty,
    required this.retired,
    required this.templateKey,
    required this.version,
    required this.name,
    required this.discipline,
    required this.scaleId,
    required this.published,
    required this.optionalPack,
    required this.subjectType,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['org_id'] = Variable<String>(orgId);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['dirty'] = Variable<bool>(dirty);
    map['retired'] = Variable<bool>(retired);
    map['template_key'] = Variable<String>(templateKey);
    map['version'] = Variable<int>(version);
    map['name'] = Variable<String>(name);
    map['discipline'] = Variable<String>(discipline);
    map['scale_id'] = Variable<String>(scaleId);
    map['published'] = Variable<bool>(published);
    map['optional_pack'] = Variable<bool>(optionalPack);
    map['subject_type'] = Variable<String>(subjectType);
    return map;
  }

  TemplatesCompanion toCompanion(bool nullToAbsent) {
    return TemplatesCompanion(
      id: Value(id),
      orgId: Value(orgId),
      updatedAt: Value(updatedAt),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      dirty: Value(dirty),
      retired: Value(retired),
      templateKey: Value(templateKey),
      version: Value(version),
      name: Value(name),
      discipline: Value(discipline),
      scaleId: Value(scaleId),
      published: Value(published),
      optionalPack: Value(optionalPack),
      subjectType: Value(subjectType),
    );
  }

  factory Template.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Template(
      id: serializer.fromJson<String>(json['id']),
      orgId: serializer.fromJson<String>(json['orgId']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      dirty: serializer.fromJson<bool>(json['dirty']),
      retired: serializer.fromJson<bool>(json['retired']),
      templateKey: serializer.fromJson<String>(json['templateKey']),
      version: serializer.fromJson<int>(json['version']),
      name: serializer.fromJson<String>(json['name']),
      discipline: serializer.fromJson<String>(json['discipline']),
      scaleId: serializer.fromJson<String>(json['scaleId']),
      published: serializer.fromJson<bool>(json['published']),
      optionalPack: serializer.fromJson<bool>(json['optionalPack']),
      subjectType: serializer.fromJson<String>(json['subjectType']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'orgId': serializer.toJson<String>(orgId),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deviceId': serializer.toJson<String?>(deviceId),
      'dirty': serializer.toJson<bool>(dirty),
      'retired': serializer.toJson<bool>(retired),
      'templateKey': serializer.toJson<String>(templateKey),
      'version': serializer.toJson<int>(version),
      'name': serializer.toJson<String>(name),
      'discipline': serializer.toJson<String>(discipline),
      'scaleId': serializer.toJson<String>(scaleId),
      'published': serializer.toJson<bool>(published),
      'optionalPack': serializer.toJson<bool>(optionalPack),
      'subjectType': serializer.toJson<String>(subjectType),
    };
  }

  Template copyWith({
    String? id,
    String? orgId,
    DateTime? updatedAt,
    Value<String?> deviceId = const Value.absent(),
    bool? dirty,
    bool? retired,
    String? templateKey,
    int? version,
    String? name,
    String? discipline,
    String? scaleId,
    bool? published,
    bool? optionalPack,
    String? subjectType,
  }) => Template(
    id: id ?? this.id,
    orgId: orgId ?? this.orgId,
    updatedAt: updatedAt ?? this.updatedAt,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    dirty: dirty ?? this.dirty,
    retired: retired ?? this.retired,
    templateKey: templateKey ?? this.templateKey,
    version: version ?? this.version,
    name: name ?? this.name,
    discipline: discipline ?? this.discipline,
    scaleId: scaleId ?? this.scaleId,
    published: published ?? this.published,
    optionalPack: optionalPack ?? this.optionalPack,
    subjectType: subjectType ?? this.subjectType,
  );
  Template copyWithCompanion(TemplatesCompanion data) {
    return Template(
      id: data.id.present ? data.id.value : this.id,
      orgId: data.orgId.present ? data.orgId.value : this.orgId,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      dirty: data.dirty.present ? data.dirty.value : this.dirty,
      retired: data.retired.present ? data.retired.value : this.retired,
      templateKey: data.templateKey.present
          ? data.templateKey.value
          : this.templateKey,
      version: data.version.present ? data.version.value : this.version,
      name: data.name.present ? data.name.value : this.name,
      discipline: data.discipline.present
          ? data.discipline.value
          : this.discipline,
      scaleId: data.scaleId.present ? data.scaleId.value : this.scaleId,
      published: data.published.present ? data.published.value : this.published,
      optionalPack: data.optionalPack.present
          ? data.optionalPack.value
          : this.optionalPack,
      subjectType: data.subjectType.present
          ? data.subjectType.value
          : this.subjectType,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Template(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('templateKey: $templateKey, ')
          ..write('version: $version, ')
          ..write('name: $name, ')
          ..write('discipline: $discipline, ')
          ..write('scaleId: $scaleId, ')
          ..write('published: $published, ')
          ..write('optionalPack: $optionalPack, ')
          ..write('subjectType: $subjectType')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    templateKey,
    version,
    name,
    discipline,
    scaleId,
    published,
    optionalPack,
    subjectType,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Template &&
          other.id == this.id &&
          other.orgId == this.orgId &&
          other.updatedAt == this.updatedAt &&
          other.deviceId == this.deviceId &&
          other.dirty == this.dirty &&
          other.retired == this.retired &&
          other.templateKey == this.templateKey &&
          other.version == this.version &&
          other.name == this.name &&
          other.discipline == this.discipline &&
          other.scaleId == this.scaleId &&
          other.published == this.published &&
          other.optionalPack == this.optionalPack &&
          other.subjectType == this.subjectType);
}

class TemplatesCompanion extends UpdateCompanion<Template> {
  final Value<String> id;
  final Value<String> orgId;
  final Value<DateTime> updatedAt;
  final Value<String?> deviceId;
  final Value<bool> dirty;
  final Value<bool> retired;
  final Value<String> templateKey;
  final Value<int> version;
  final Value<String> name;
  final Value<String> discipline;
  final Value<String> scaleId;
  final Value<bool> published;
  final Value<bool> optionalPack;
  final Value<String> subjectType;
  final Value<int> rowid;
  const TemplatesCompanion({
    this.id = const Value.absent(),
    this.orgId = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    this.templateKey = const Value.absent(),
    this.version = const Value.absent(),
    this.name = const Value.absent(),
    this.discipline = const Value.absent(),
    this.scaleId = const Value.absent(),
    this.published = const Value.absent(),
    this.optionalPack = const Value.absent(),
    this.subjectType = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TemplatesCompanion.insert({
    required String id,
    required String orgId,
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    required String templateKey,
    required int version,
    required String name,
    required String discipline,
    required String scaleId,
    this.published = const Value.absent(),
    this.optionalPack = const Value.absent(),
    this.subjectType = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       orgId = Value(orgId),
       templateKey = Value(templateKey),
       version = Value(version),
       name = Value(name),
       discipline = Value(discipline),
       scaleId = Value(scaleId);
  static Insertable<Template> custom({
    Expression<String>? id,
    Expression<String>? orgId,
    Expression<DateTime>? updatedAt,
    Expression<String>? deviceId,
    Expression<bool>? dirty,
    Expression<bool>? retired,
    Expression<String>? templateKey,
    Expression<int>? version,
    Expression<String>? name,
    Expression<String>? discipline,
    Expression<String>? scaleId,
    Expression<bool>? published,
    Expression<bool>? optionalPack,
    Expression<String>? subjectType,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orgId != null) 'org_id': orgId,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (dirty != null) 'dirty': dirty,
      if (retired != null) 'retired': retired,
      if (templateKey != null) 'template_key': templateKey,
      if (version != null) 'version': version,
      if (name != null) 'name': name,
      if (discipline != null) 'discipline': discipline,
      if (scaleId != null) 'scale_id': scaleId,
      if (published != null) 'published': published,
      if (optionalPack != null) 'optional_pack': optionalPack,
      if (subjectType != null) 'subject_type': subjectType,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TemplatesCompanion copyWith({
    Value<String>? id,
    Value<String>? orgId,
    Value<DateTime>? updatedAt,
    Value<String?>? deviceId,
    Value<bool>? dirty,
    Value<bool>? retired,
    Value<String>? templateKey,
    Value<int>? version,
    Value<String>? name,
    Value<String>? discipline,
    Value<String>? scaleId,
    Value<bool>? published,
    Value<bool>? optionalPack,
    Value<String>? subjectType,
    Value<int>? rowid,
  }) {
    return TemplatesCompanion(
      id: id ?? this.id,
      orgId: orgId ?? this.orgId,
      updatedAt: updatedAt ?? this.updatedAt,
      deviceId: deviceId ?? this.deviceId,
      dirty: dirty ?? this.dirty,
      retired: retired ?? this.retired,
      templateKey: templateKey ?? this.templateKey,
      version: version ?? this.version,
      name: name ?? this.name,
      discipline: discipline ?? this.discipline,
      scaleId: scaleId ?? this.scaleId,
      published: published ?? this.published,
      optionalPack: optionalPack ?? this.optionalPack,
      subjectType: subjectType ?? this.subjectType,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (orgId.present) {
      map['org_id'] = Variable<String>(orgId.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (dirty.present) {
      map['dirty'] = Variable<bool>(dirty.value);
    }
    if (retired.present) {
      map['retired'] = Variable<bool>(retired.value);
    }
    if (templateKey.present) {
      map['template_key'] = Variable<String>(templateKey.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (discipline.present) {
      map['discipline'] = Variable<String>(discipline.value);
    }
    if (scaleId.present) {
      map['scale_id'] = Variable<String>(scaleId.value);
    }
    if (published.present) {
      map['published'] = Variable<bool>(published.value);
    }
    if (optionalPack.present) {
      map['optional_pack'] = Variable<bool>(optionalPack.value);
    }
    if (subjectType.present) {
      map['subject_type'] = Variable<String>(subjectType.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TemplatesCompanion(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('templateKey: $templateKey, ')
          ..write('version: $version, ')
          ..write('name: $name, ')
          ..write('discipline: $discipline, ')
          ..write('scaleId: $scaleId, ')
          ..write('published: $published, ')
          ..write('optionalPack: $optionalPack, ')
          ..write('subjectType: $subjectType, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TemplateCategoriesTable extends TemplateCategories
    with TableInfo<$TemplateCategoriesTable, TemplateCategory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TemplateCategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orgIdMeta = const VerificationMeta('orgId');
  @override
  late final GeneratedColumn<String> orgId = GeneratedColumn<String>(
    'org_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dirtyMeta = const VerificationMeta('dirty');
  @override
  late final GeneratedColumn<bool> dirty = GeneratedColumn<bool>(
    'dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _retiredMeta = const VerificationMeta(
    'retired',
  );
  @override
  late final GeneratedColumn<bool> retired = GeneratedColumn<bool>(
    'retired',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("retired" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _templateIdMeta = const VerificationMeta(
    'templateId',
  );
  @override
  late final GeneratedColumn<String> templateId = GeneratedColumn<String>(
    'template_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES templates (id)',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    templateId,
    name,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'template_categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<TemplateCategory> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('org_id')) {
      context.handle(
        _orgIdMeta,
        orgId.isAcceptableOrUnknown(data['org_id']!, _orgIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orgIdMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('dirty')) {
      context.handle(
        _dirtyMeta,
        dirty.isAcceptableOrUnknown(data['dirty']!, _dirtyMeta),
      );
    }
    if (data.containsKey('retired')) {
      context.handle(
        _retiredMeta,
        retired.isAcceptableOrUnknown(data['retired']!, _retiredMeta),
      );
    }
    if (data.containsKey('template_id')) {
      context.handle(
        _templateIdMeta,
        templateId.isAcceptableOrUnknown(data['template_id']!, _templateIdMeta),
      );
    } else if (isInserting) {
      context.missing(_templateIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TemplateCategory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TemplateCategory(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      orgId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}org_id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      dirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}dirty'],
      )!,
      retired: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}retired'],
      )!,
      templateId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}template_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $TemplateCategoriesTable createAlias(String alias) {
    return $TemplateCategoriesTable(attachedDatabase, alias);
  }
}

class TemplateCategory extends DataClass
    implements Insertable<TemplateCategory> {
  final String id;
  final String orgId;
  final DateTime updatedAt;
  final String? deviceId;
  final bool dirty;
  final bool retired;
  final String templateId;
  final String name;
  final int sortOrder;
  const TemplateCategory({
    required this.id,
    required this.orgId,
    required this.updatedAt,
    this.deviceId,
    required this.dirty,
    required this.retired,
    required this.templateId,
    required this.name,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['org_id'] = Variable<String>(orgId);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['dirty'] = Variable<bool>(dirty);
    map['retired'] = Variable<bool>(retired);
    map['template_id'] = Variable<String>(templateId);
    map['name'] = Variable<String>(name);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  TemplateCategoriesCompanion toCompanion(bool nullToAbsent) {
    return TemplateCategoriesCompanion(
      id: Value(id),
      orgId: Value(orgId),
      updatedAt: Value(updatedAt),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      dirty: Value(dirty),
      retired: Value(retired),
      templateId: Value(templateId),
      name: Value(name),
      sortOrder: Value(sortOrder),
    );
  }

  factory TemplateCategory.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TemplateCategory(
      id: serializer.fromJson<String>(json['id']),
      orgId: serializer.fromJson<String>(json['orgId']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      dirty: serializer.fromJson<bool>(json['dirty']),
      retired: serializer.fromJson<bool>(json['retired']),
      templateId: serializer.fromJson<String>(json['templateId']),
      name: serializer.fromJson<String>(json['name']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'orgId': serializer.toJson<String>(orgId),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deviceId': serializer.toJson<String?>(deviceId),
      'dirty': serializer.toJson<bool>(dirty),
      'retired': serializer.toJson<bool>(retired),
      'templateId': serializer.toJson<String>(templateId),
      'name': serializer.toJson<String>(name),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  TemplateCategory copyWith({
    String? id,
    String? orgId,
    DateTime? updatedAt,
    Value<String?> deviceId = const Value.absent(),
    bool? dirty,
    bool? retired,
    String? templateId,
    String? name,
    int? sortOrder,
  }) => TemplateCategory(
    id: id ?? this.id,
    orgId: orgId ?? this.orgId,
    updatedAt: updatedAt ?? this.updatedAt,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    dirty: dirty ?? this.dirty,
    retired: retired ?? this.retired,
    templateId: templateId ?? this.templateId,
    name: name ?? this.name,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  TemplateCategory copyWithCompanion(TemplateCategoriesCompanion data) {
    return TemplateCategory(
      id: data.id.present ? data.id.value : this.id,
      orgId: data.orgId.present ? data.orgId.value : this.orgId,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      dirty: data.dirty.present ? data.dirty.value : this.dirty,
      retired: data.retired.present ? data.retired.value : this.retired,
      templateId: data.templateId.present
          ? data.templateId.value
          : this.templateId,
      name: data.name.present ? data.name.value : this.name,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TemplateCategory(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('templateId: $templateId, ')
          ..write('name: $name, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    templateId,
    name,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TemplateCategory &&
          other.id == this.id &&
          other.orgId == this.orgId &&
          other.updatedAt == this.updatedAt &&
          other.deviceId == this.deviceId &&
          other.dirty == this.dirty &&
          other.retired == this.retired &&
          other.templateId == this.templateId &&
          other.name == this.name &&
          other.sortOrder == this.sortOrder);
}

class TemplateCategoriesCompanion extends UpdateCompanion<TemplateCategory> {
  final Value<String> id;
  final Value<String> orgId;
  final Value<DateTime> updatedAt;
  final Value<String?> deviceId;
  final Value<bool> dirty;
  final Value<bool> retired;
  final Value<String> templateId;
  final Value<String> name;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const TemplateCategoriesCompanion({
    this.id = const Value.absent(),
    this.orgId = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    this.templateId = const Value.absent(),
    this.name = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TemplateCategoriesCompanion.insert({
    required String id,
    required String orgId,
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    required String templateId,
    required String name,
    required int sortOrder,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       orgId = Value(orgId),
       templateId = Value(templateId),
       name = Value(name),
       sortOrder = Value(sortOrder);
  static Insertable<TemplateCategory> custom({
    Expression<String>? id,
    Expression<String>? orgId,
    Expression<DateTime>? updatedAt,
    Expression<String>? deviceId,
    Expression<bool>? dirty,
    Expression<bool>? retired,
    Expression<String>? templateId,
    Expression<String>? name,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orgId != null) 'org_id': orgId,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (dirty != null) 'dirty': dirty,
      if (retired != null) 'retired': retired,
      if (templateId != null) 'template_id': templateId,
      if (name != null) 'name': name,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TemplateCategoriesCompanion copyWith({
    Value<String>? id,
    Value<String>? orgId,
    Value<DateTime>? updatedAt,
    Value<String?>? deviceId,
    Value<bool>? dirty,
    Value<bool>? retired,
    Value<String>? templateId,
    Value<String>? name,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return TemplateCategoriesCompanion(
      id: id ?? this.id,
      orgId: orgId ?? this.orgId,
      updatedAt: updatedAt ?? this.updatedAt,
      deviceId: deviceId ?? this.deviceId,
      dirty: dirty ?? this.dirty,
      retired: retired ?? this.retired,
      templateId: templateId ?? this.templateId,
      name: name ?? this.name,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (orgId.present) {
      map['org_id'] = Variable<String>(orgId.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (dirty.present) {
      map['dirty'] = Variable<bool>(dirty.value);
    }
    if (retired.present) {
      map['retired'] = Variable<bool>(retired.value);
    }
    if (templateId.present) {
      map['template_id'] = Variable<String>(templateId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TemplateCategoriesCompanion(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('templateId: $templateId, ')
          ..write('name: $name, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TemplateItemsTable extends TemplateItems
    with TableInfo<$TemplateItemsTable, TemplateItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TemplateItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orgIdMeta = const VerificationMeta('orgId');
  @override
  late final GeneratedColumn<String> orgId = GeneratedColumn<String>(
    'org_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dirtyMeta = const VerificationMeta('dirty');
  @override
  late final GeneratedColumn<bool> dirty = GeneratedColumn<bool>(
    'dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _retiredMeta = const VerificationMeta(
    'retired',
  );
  @override
  late final GeneratedColumn<bool> retired = GeneratedColumn<bool>(
    'retired',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("retired" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES template_categories (id)',
    ),
  );
  static const VerificationMeta _itemKeyMeta = const VerificationMeta(
    'itemKey',
  );
  @override
  late final GeneratedColumn<String> itemKey = GeneratedColumn<String>(
    'item_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uniformatMeta = const VerificationMeta(
    'uniformat',
  );
  @override
  late final GeneratedColumn<String> uniformat = GeneratedColumn<String>(
    'uniformat',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _helpTextMeta = const VerificationMeta(
    'helpText',
  );
  @override
  late final GeneratedColumn<String> helpText = GeneratedColumn<String>(
    'help_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteRequiredAtOrBelowMeta =
      const VerificationMeta('noteRequiredAtOrBelow');
  @override
  late final GeneratedColumn<int> noteRequiredAtOrBelow = GeneratedColumn<int>(
    'note_required_at_or_below',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(2),
  );
  static const VerificationMeta _defaultCostMeta = const VerificationMeta(
    'defaultCost',
  );
  @override
  late final GeneratedColumn<double> defaultCost = GeneratedColumn<double>(
    'default_cost',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weightMeta = const VerificationMeta('weight');
  @override
  late final GeneratedColumn<double> weight = GeneratedColumn<double>(
    'weight',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    categoryId,
    itemKey,
    name,
    uniformat,
    helpText,
    noteRequiredAtOrBelow,
    defaultCost,
    weight,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'template_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<TemplateItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('org_id')) {
      context.handle(
        _orgIdMeta,
        orgId.isAcceptableOrUnknown(data['org_id']!, _orgIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orgIdMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('dirty')) {
      context.handle(
        _dirtyMeta,
        dirty.isAcceptableOrUnknown(data['dirty']!, _dirtyMeta),
      );
    }
    if (data.containsKey('retired')) {
      context.handle(
        _retiredMeta,
        retired.isAcceptableOrUnknown(data['retired']!, _retiredMeta),
      );
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('item_key')) {
      context.handle(
        _itemKeyMeta,
        itemKey.isAcceptableOrUnknown(data['item_key']!, _itemKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_itemKeyMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('uniformat')) {
      context.handle(
        _uniformatMeta,
        uniformat.isAcceptableOrUnknown(data['uniformat']!, _uniformatMeta),
      );
    }
    if (data.containsKey('help_text')) {
      context.handle(
        _helpTextMeta,
        helpText.isAcceptableOrUnknown(data['help_text']!, _helpTextMeta),
      );
    }
    if (data.containsKey('note_required_at_or_below')) {
      context.handle(
        _noteRequiredAtOrBelowMeta,
        noteRequiredAtOrBelow.isAcceptableOrUnknown(
          data['note_required_at_or_below']!,
          _noteRequiredAtOrBelowMeta,
        ),
      );
    }
    if (data.containsKey('default_cost')) {
      context.handle(
        _defaultCostMeta,
        defaultCost.isAcceptableOrUnknown(
          data['default_cost']!,
          _defaultCostMeta,
        ),
      );
    }
    if (data.containsKey('weight')) {
      context.handle(
        _weightMeta,
        weight.isAcceptableOrUnknown(data['weight']!, _weightMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TemplateItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TemplateItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      orgId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}org_id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      dirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}dirty'],
      )!,
      retired: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}retired'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_id'],
      )!,
      itemKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_key'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      uniformat: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uniformat'],
      ),
      helpText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}help_text'],
      ),
      noteRequiredAtOrBelow: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}note_required_at_or_below'],
      )!,
      defaultCost: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}default_cost'],
      ),
      weight: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $TemplateItemsTable createAlias(String alias) {
    return $TemplateItemsTable(attachedDatabase, alias);
  }
}

class TemplateItem extends DataClass implements Insertable<TemplateItem> {
  final String id;
  final String orgId;
  final DateTime updatedAt;
  final String? deviceId;
  final bool dirty;
  final bool retired;
  final String categoryId;
  final String itemKey;
  final String name;
  final String? uniformat;
  final String? helpText;

  /// Ratings at or below this score require a note or photo.
  final int noteRequiredAtOrBelow;
  final double? defaultCost;

  /// Relative weight in the room's overall rating (weighted average). Any
  /// positive number; shares are normalised over the rated items.
  final double weight;
  final int sortOrder;
  const TemplateItem({
    required this.id,
    required this.orgId,
    required this.updatedAt,
    this.deviceId,
    required this.dirty,
    required this.retired,
    required this.categoryId,
    required this.itemKey,
    required this.name,
    this.uniformat,
    this.helpText,
    required this.noteRequiredAtOrBelow,
    this.defaultCost,
    required this.weight,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['org_id'] = Variable<String>(orgId);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['dirty'] = Variable<bool>(dirty);
    map['retired'] = Variable<bool>(retired);
    map['category_id'] = Variable<String>(categoryId);
    map['item_key'] = Variable<String>(itemKey);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || uniformat != null) {
      map['uniformat'] = Variable<String>(uniformat);
    }
    if (!nullToAbsent || helpText != null) {
      map['help_text'] = Variable<String>(helpText);
    }
    map['note_required_at_or_below'] = Variable<int>(noteRequiredAtOrBelow);
    if (!nullToAbsent || defaultCost != null) {
      map['default_cost'] = Variable<double>(defaultCost);
    }
    map['weight'] = Variable<double>(weight);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  TemplateItemsCompanion toCompanion(bool nullToAbsent) {
    return TemplateItemsCompanion(
      id: Value(id),
      orgId: Value(orgId),
      updatedAt: Value(updatedAt),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      dirty: Value(dirty),
      retired: Value(retired),
      categoryId: Value(categoryId),
      itemKey: Value(itemKey),
      name: Value(name),
      uniformat: uniformat == null && nullToAbsent
          ? const Value.absent()
          : Value(uniformat),
      helpText: helpText == null && nullToAbsent
          ? const Value.absent()
          : Value(helpText),
      noteRequiredAtOrBelow: Value(noteRequiredAtOrBelow),
      defaultCost: defaultCost == null && nullToAbsent
          ? const Value.absent()
          : Value(defaultCost),
      weight: Value(weight),
      sortOrder: Value(sortOrder),
    );
  }

  factory TemplateItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TemplateItem(
      id: serializer.fromJson<String>(json['id']),
      orgId: serializer.fromJson<String>(json['orgId']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      dirty: serializer.fromJson<bool>(json['dirty']),
      retired: serializer.fromJson<bool>(json['retired']),
      categoryId: serializer.fromJson<String>(json['categoryId']),
      itemKey: serializer.fromJson<String>(json['itemKey']),
      name: serializer.fromJson<String>(json['name']),
      uniformat: serializer.fromJson<String?>(json['uniformat']),
      helpText: serializer.fromJson<String?>(json['helpText']),
      noteRequiredAtOrBelow: serializer.fromJson<int>(
        json['noteRequiredAtOrBelow'],
      ),
      defaultCost: serializer.fromJson<double?>(json['defaultCost']),
      weight: serializer.fromJson<double>(json['weight']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'orgId': serializer.toJson<String>(orgId),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deviceId': serializer.toJson<String?>(deviceId),
      'dirty': serializer.toJson<bool>(dirty),
      'retired': serializer.toJson<bool>(retired),
      'categoryId': serializer.toJson<String>(categoryId),
      'itemKey': serializer.toJson<String>(itemKey),
      'name': serializer.toJson<String>(name),
      'uniformat': serializer.toJson<String?>(uniformat),
      'helpText': serializer.toJson<String?>(helpText),
      'noteRequiredAtOrBelow': serializer.toJson<int>(noteRequiredAtOrBelow),
      'defaultCost': serializer.toJson<double?>(defaultCost),
      'weight': serializer.toJson<double>(weight),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  TemplateItem copyWith({
    String? id,
    String? orgId,
    DateTime? updatedAt,
    Value<String?> deviceId = const Value.absent(),
    bool? dirty,
    bool? retired,
    String? categoryId,
    String? itemKey,
    String? name,
    Value<String?> uniformat = const Value.absent(),
    Value<String?> helpText = const Value.absent(),
    int? noteRequiredAtOrBelow,
    Value<double?> defaultCost = const Value.absent(),
    double? weight,
    int? sortOrder,
  }) => TemplateItem(
    id: id ?? this.id,
    orgId: orgId ?? this.orgId,
    updatedAt: updatedAt ?? this.updatedAt,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    dirty: dirty ?? this.dirty,
    retired: retired ?? this.retired,
    categoryId: categoryId ?? this.categoryId,
    itemKey: itemKey ?? this.itemKey,
    name: name ?? this.name,
    uniformat: uniformat.present ? uniformat.value : this.uniformat,
    helpText: helpText.present ? helpText.value : this.helpText,
    noteRequiredAtOrBelow: noteRequiredAtOrBelow ?? this.noteRequiredAtOrBelow,
    defaultCost: defaultCost.present ? defaultCost.value : this.defaultCost,
    weight: weight ?? this.weight,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  TemplateItem copyWithCompanion(TemplateItemsCompanion data) {
    return TemplateItem(
      id: data.id.present ? data.id.value : this.id,
      orgId: data.orgId.present ? data.orgId.value : this.orgId,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      dirty: data.dirty.present ? data.dirty.value : this.dirty,
      retired: data.retired.present ? data.retired.value : this.retired,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      itemKey: data.itemKey.present ? data.itemKey.value : this.itemKey,
      name: data.name.present ? data.name.value : this.name,
      uniformat: data.uniformat.present ? data.uniformat.value : this.uniformat,
      helpText: data.helpText.present ? data.helpText.value : this.helpText,
      noteRequiredAtOrBelow: data.noteRequiredAtOrBelow.present
          ? data.noteRequiredAtOrBelow.value
          : this.noteRequiredAtOrBelow,
      defaultCost: data.defaultCost.present
          ? data.defaultCost.value
          : this.defaultCost,
      weight: data.weight.present ? data.weight.value : this.weight,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TemplateItem(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('categoryId: $categoryId, ')
          ..write('itemKey: $itemKey, ')
          ..write('name: $name, ')
          ..write('uniformat: $uniformat, ')
          ..write('helpText: $helpText, ')
          ..write('noteRequiredAtOrBelow: $noteRequiredAtOrBelow, ')
          ..write('defaultCost: $defaultCost, ')
          ..write('weight: $weight, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    categoryId,
    itemKey,
    name,
    uniformat,
    helpText,
    noteRequiredAtOrBelow,
    defaultCost,
    weight,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TemplateItem &&
          other.id == this.id &&
          other.orgId == this.orgId &&
          other.updatedAt == this.updatedAt &&
          other.deviceId == this.deviceId &&
          other.dirty == this.dirty &&
          other.retired == this.retired &&
          other.categoryId == this.categoryId &&
          other.itemKey == this.itemKey &&
          other.name == this.name &&
          other.uniformat == this.uniformat &&
          other.helpText == this.helpText &&
          other.noteRequiredAtOrBelow == this.noteRequiredAtOrBelow &&
          other.defaultCost == this.defaultCost &&
          other.weight == this.weight &&
          other.sortOrder == this.sortOrder);
}

class TemplateItemsCompanion extends UpdateCompanion<TemplateItem> {
  final Value<String> id;
  final Value<String> orgId;
  final Value<DateTime> updatedAt;
  final Value<String?> deviceId;
  final Value<bool> dirty;
  final Value<bool> retired;
  final Value<String> categoryId;
  final Value<String> itemKey;
  final Value<String> name;
  final Value<String?> uniformat;
  final Value<String?> helpText;
  final Value<int> noteRequiredAtOrBelow;
  final Value<double?> defaultCost;
  final Value<double> weight;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const TemplateItemsCompanion({
    this.id = const Value.absent(),
    this.orgId = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.itemKey = const Value.absent(),
    this.name = const Value.absent(),
    this.uniformat = const Value.absent(),
    this.helpText = const Value.absent(),
    this.noteRequiredAtOrBelow = const Value.absent(),
    this.defaultCost = const Value.absent(),
    this.weight = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TemplateItemsCompanion.insert({
    required String id,
    required String orgId,
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    required String categoryId,
    required String itemKey,
    required String name,
    this.uniformat = const Value.absent(),
    this.helpText = const Value.absent(),
    this.noteRequiredAtOrBelow = const Value.absent(),
    this.defaultCost = const Value.absent(),
    this.weight = const Value.absent(),
    required int sortOrder,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       orgId = Value(orgId),
       categoryId = Value(categoryId),
       itemKey = Value(itemKey),
       name = Value(name),
       sortOrder = Value(sortOrder);
  static Insertable<TemplateItem> custom({
    Expression<String>? id,
    Expression<String>? orgId,
    Expression<DateTime>? updatedAt,
    Expression<String>? deviceId,
    Expression<bool>? dirty,
    Expression<bool>? retired,
    Expression<String>? categoryId,
    Expression<String>? itemKey,
    Expression<String>? name,
    Expression<String>? uniformat,
    Expression<String>? helpText,
    Expression<int>? noteRequiredAtOrBelow,
    Expression<double>? defaultCost,
    Expression<double>? weight,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orgId != null) 'org_id': orgId,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (dirty != null) 'dirty': dirty,
      if (retired != null) 'retired': retired,
      if (categoryId != null) 'category_id': categoryId,
      if (itemKey != null) 'item_key': itemKey,
      if (name != null) 'name': name,
      if (uniformat != null) 'uniformat': uniformat,
      if (helpText != null) 'help_text': helpText,
      if (noteRequiredAtOrBelow != null)
        'note_required_at_or_below': noteRequiredAtOrBelow,
      if (defaultCost != null) 'default_cost': defaultCost,
      if (weight != null) 'weight': weight,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TemplateItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? orgId,
    Value<DateTime>? updatedAt,
    Value<String?>? deviceId,
    Value<bool>? dirty,
    Value<bool>? retired,
    Value<String>? categoryId,
    Value<String>? itemKey,
    Value<String>? name,
    Value<String?>? uniformat,
    Value<String?>? helpText,
    Value<int>? noteRequiredAtOrBelow,
    Value<double?>? defaultCost,
    Value<double>? weight,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return TemplateItemsCompanion(
      id: id ?? this.id,
      orgId: orgId ?? this.orgId,
      updatedAt: updatedAt ?? this.updatedAt,
      deviceId: deviceId ?? this.deviceId,
      dirty: dirty ?? this.dirty,
      retired: retired ?? this.retired,
      categoryId: categoryId ?? this.categoryId,
      itemKey: itemKey ?? this.itemKey,
      name: name ?? this.name,
      uniformat: uniformat ?? this.uniformat,
      helpText: helpText ?? this.helpText,
      noteRequiredAtOrBelow:
          noteRequiredAtOrBelow ?? this.noteRequiredAtOrBelow,
      defaultCost: defaultCost ?? this.defaultCost,
      weight: weight ?? this.weight,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (orgId.present) {
      map['org_id'] = Variable<String>(orgId.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (dirty.present) {
      map['dirty'] = Variable<bool>(dirty.value);
    }
    if (retired.present) {
      map['retired'] = Variable<bool>(retired.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (itemKey.present) {
      map['item_key'] = Variable<String>(itemKey.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (uniformat.present) {
      map['uniformat'] = Variable<String>(uniformat.value);
    }
    if (helpText.present) {
      map['help_text'] = Variable<String>(helpText.value);
    }
    if (noteRequiredAtOrBelow.present) {
      map['note_required_at_or_below'] = Variable<int>(
        noteRequiredAtOrBelow.value,
      );
    }
    if (defaultCost.present) {
      map['default_cost'] = Variable<double>(defaultCost.value);
    }
    if (weight.present) {
      map['weight'] = Variable<double>(weight.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TemplateItemsCompanion(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('categoryId: $categoryId, ')
          ..write('itemKey: $itemKey, ')
          ..write('name: $name, ')
          ..write('uniformat: $uniformat, ')
          ..write('helpText: $helpText, ')
          ..write('noteRequiredAtOrBelow: $noteRequiredAtOrBelow, ')
          ..write('defaultCost: $defaultCost, ')
          ..write('weight: $weight, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ParameterAssignmentsTable extends ParameterAssignments
    with TableInfo<$ParameterAssignmentsTable, ParameterAssignment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ParameterAssignmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orgIdMeta = const VerificationMeta('orgId');
  @override
  late final GeneratedColumn<String> orgId = GeneratedColumn<String>(
    'org_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dirtyMeta = const VerificationMeta('dirty');
  @override
  late final GeneratedColumn<bool> dirty = GeneratedColumn<bool>(
    'dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _retiredMeta = const VerificationMeta(
    'retired',
  );
  @override
  late final GeneratedColumn<bool> retired = GeneratedColumn<bool>(
    'retired',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("retired" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  @override
  late final GeneratedColumn<String> level = GeneratedColumn<String>(
    'level',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetIdMeta = const VerificationMeta(
    'targetId',
  );
  @override
  late final GeneratedColumn<String> targetId = GeneratedColumn<String>(
    'target_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _templateKeyMeta = const VerificationMeta(
    'templateKey',
  );
  @override
  late final GeneratedColumn<String> templateKey = GeneratedColumn<String>(
    'template_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _requiredFlagMeta = const VerificationMeta(
    'requiredFlag',
  );
  @override
  late final GeneratedColumn<bool> requiredFlag = GeneratedColumn<bool>(
    'required_flag',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("required_flag" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _inheritMeta = const VerificationMeta(
    'inherit',
  );
  @override
  late final GeneratedColumn<bool> inherit = GeneratedColumn<bool>(
    'inherit',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("inherit" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    level,
    targetId,
    templateKey,
    requiredFlag,
    inherit,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'parameter_assignments';
  @override
  VerificationContext validateIntegrity(
    Insertable<ParameterAssignment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('org_id')) {
      context.handle(
        _orgIdMeta,
        orgId.isAcceptableOrUnknown(data['org_id']!, _orgIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orgIdMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('dirty')) {
      context.handle(
        _dirtyMeta,
        dirty.isAcceptableOrUnknown(data['dirty']!, _dirtyMeta),
      );
    }
    if (data.containsKey('retired')) {
      context.handle(
        _retiredMeta,
        retired.isAcceptableOrUnknown(data['retired']!, _retiredMeta),
      );
    }
    if (data.containsKey('level')) {
      context.handle(
        _levelMeta,
        level.isAcceptableOrUnknown(data['level']!, _levelMeta),
      );
    } else if (isInserting) {
      context.missing(_levelMeta);
    }
    if (data.containsKey('target_id')) {
      context.handle(
        _targetIdMeta,
        targetId.isAcceptableOrUnknown(data['target_id']!, _targetIdMeta),
      );
    } else if (isInserting) {
      context.missing(_targetIdMeta);
    }
    if (data.containsKey('template_key')) {
      context.handle(
        _templateKeyMeta,
        templateKey.isAcceptableOrUnknown(
          data['template_key']!,
          _templateKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_templateKeyMeta);
    }
    if (data.containsKey('required_flag')) {
      context.handle(
        _requiredFlagMeta,
        requiredFlag.isAcceptableOrUnknown(
          data['required_flag']!,
          _requiredFlagMeta,
        ),
      );
    }
    if (data.containsKey('inherit')) {
      context.handle(
        _inheritMeta,
        inherit.isAcceptableOrUnknown(data['inherit']!, _inheritMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ParameterAssignment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ParameterAssignment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      orgId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}org_id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      dirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}dirty'],
      )!,
      retired: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}retired'],
      )!,
      level: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}level'],
      )!,
      targetId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_id'],
      )!,
      templateKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}template_key'],
      )!,
      requiredFlag: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}required_flag'],
      )!,
      inherit: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}inherit'],
      )!,
    );
  }

  @override
  $ParameterAssignmentsTable createAlias(String alias) {
    return $ParameterAssignmentsTable(attachedDatabase, alias);
  }
}

class ParameterAssignment extends DataClass
    implements Insertable<ParameterAssignment> {
  final String id;
  final String orgId;
  final DateTime updatedAt;
  final String? deviceId;
  final bool dirty;
  final bool retired;
  final String level;
  final String targetId;
  final String templateKey;
  final bool requiredFlag;
  final bool inherit;
  const ParameterAssignment({
    required this.id,
    required this.orgId,
    required this.updatedAt,
    this.deviceId,
    required this.dirty,
    required this.retired,
    required this.level,
    required this.targetId,
    required this.templateKey,
    required this.requiredFlag,
    required this.inherit,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['org_id'] = Variable<String>(orgId);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['dirty'] = Variable<bool>(dirty);
    map['retired'] = Variable<bool>(retired);
    map['level'] = Variable<String>(level);
    map['target_id'] = Variable<String>(targetId);
    map['template_key'] = Variable<String>(templateKey);
    map['required_flag'] = Variable<bool>(requiredFlag);
    map['inherit'] = Variable<bool>(inherit);
    return map;
  }

  ParameterAssignmentsCompanion toCompanion(bool nullToAbsent) {
    return ParameterAssignmentsCompanion(
      id: Value(id),
      orgId: Value(orgId),
      updatedAt: Value(updatedAt),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      dirty: Value(dirty),
      retired: Value(retired),
      level: Value(level),
      targetId: Value(targetId),
      templateKey: Value(templateKey),
      requiredFlag: Value(requiredFlag),
      inherit: Value(inherit),
    );
  }

  factory ParameterAssignment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ParameterAssignment(
      id: serializer.fromJson<String>(json['id']),
      orgId: serializer.fromJson<String>(json['orgId']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      dirty: serializer.fromJson<bool>(json['dirty']),
      retired: serializer.fromJson<bool>(json['retired']),
      level: serializer.fromJson<String>(json['level']),
      targetId: serializer.fromJson<String>(json['targetId']),
      templateKey: serializer.fromJson<String>(json['templateKey']),
      requiredFlag: serializer.fromJson<bool>(json['requiredFlag']),
      inherit: serializer.fromJson<bool>(json['inherit']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'orgId': serializer.toJson<String>(orgId),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deviceId': serializer.toJson<String?>(deviceId),
      'dirty': serializer.toJson<bool>(dirty),
      'retired': serializer.toJson<bool>(retired),
      'level': serializer.toJson<String>(level),
      'targetId': serializer.toJson<String>(targetId),
      'templateKey': serializer.toJson<String>(templateKey),
      'requiredFlag': serializer.toJson<bool>(requiredFlag),
      'inherit': serializer.toJson<bool>(inherit),
    };
  }

  ParameterAssignment copyWith({
    String? id,
    String? orgId,
    DateTime? updatedAt,
    Value<String?> deviceId = const Value.absent(),
    bool? dirty,
    bool? retired,
    String? level,
    String? targetId,
    String? templateKey,
    bool? requiredFlag,
    bool? inherit,
  }) => ParameterAssignment(
    id: id ?? this.id,
    orgId: orgId ?? this.orgId,
    updatedAt: updatedAt ?? this.updatedAt,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    dirty: dirty ?? this.dirty,
    retired: retired ?? this.retired,
    level: level ?? this.level,
    targetId: targetId ?? this.targetId,
    templateKey: templateKey ?? this.templateKey,
    requiredFlag: requiredFlag ?? this.requiredFlag,
    inherit: inherit ?? this.inherit,
  );
  ParameterAssignment copyWithCompanion(ParameterAssignmentsCompanion data) {
    return ParameterAssignment(
      id: data.id.present ? data.id.value : this.id,
      orgId: data.orgId.present ? data.orgId.value : this.orgId,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      dirty: data.dirty.present ? data.dirty.value : this.dirty,
      retired: data.retired.present ? data.retired.value : this.retired,
      level: data.level.present ? data.level.value : this.level,
      targetId: data.targetId.present ? data.targetId.value : this.targetId,
      templateKey: data.templateKey.present
          ? data.templateKey.value
          : this.templateKey,
      requiredFlag: data.requiredFlag.present
          ? data.requiredFlag.value
          : this.requiredFlag,
      inherit: data.inherit.present ? data.inherit.value : this.inherit,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ParameterAssignment(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('level: $level, ')
          ..write('targetId: $targetId, ')
          ..write('templateKey: $templateKey, ')
          ..write('requiredFlag: $requiredFlag, ')
          ..write('inherit: $inherit')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    level,
    targetId,
    templateKey,
    requiredFlag,
    inherit,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ParameterAssignment &&
          other.id == this.id &&
          other.orgId == this.orgId &&
          other.updatedAt == this.updatedAt &&
          other.deviceId == this.deviceId &&
          other.dirty == this.dirty &&
          other.retired == this.retired &&
          other.level == this.level &&
          other.targetId == this.targetId &&
          other.templateKey == this.templateKey &&
          other.requiredFlag == this.requiredFlag &&
          other.inherit == this.inherit);
}

class ParameterAssignmentsCompanion
    extends UpdateCompanion<ParameterAssignment> {
  final Value<String> id;
  final Value<String> orgId;
  final Value<DateTime> updatedAt;
  final Value<String?> deviceId;
  final Value<bool> dirty;
  final Value<bool> retired;
  final Value<String> level;
  final Value<String> targetId;
  final Value<String> templateKey;
  final Value<bool> requiredFlag;
  final Value<bool> inherit;
  final Value<int> rowid;
  const ParameterAssignmentsCompanion({
    this.id = const Value.absent(),
    this.orgId = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    this.level = const Value.absent(),
    this.targetId = const Value.absent(),
    this.templateKey = const Value.absent(),
    this.requiredFlag = const Value.absent(),
    this.inherit = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ParameterAssignmentsCompanion.insert({
    required String id,
    required String orgId,
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    required String level,
    required String targetId,
    required String templateKey,
    this.requiredFlag = const Value.absent(),
    this.inherit = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       orgId = Value(orgId),
       level = Value(level),
       targetId = Value(targetId),
       templateKey = Value(templateKey);
  static Insertable<ParameterAssignment> custom({
    Expression<String>? id,
    Expression<String>? orgId,
    Expression<DateTime>? updatedAt,
    Expression<String>? deviceId,
    Expression<bool>? dirty,
    Expression<bool>? retired,
    Expression<String>? level,
    Expression<String>? targetId,
    Expression<String>? templateKey,
    Expression<bool>? requiredFlag,
    Expression<bool>? inherit,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orgId != null) 'org_id': orgId,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (dirty != null) 'dirty': dirty,
      if (retired != null) 'retired': retired,
      if (level != null) 'level': level,
      if (targetId != null) 'target_id': targetId,
      if (templateKey != null) 'template_key': templateKey,
      if (requiredFlag != null) 'required_flag': requiredFlag,
      if (inherit != null) 'inherit': inherit,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ParameterAssignmentsCompanion copyWith({
    Value<String>? id,
    Value<String>? orgId,
    Value<DateTime>? updatedAt,
    Value<String?>? deviceId,
    Value<bool>? dirty,
    Value<bool>? retired,
    Value<String>? level,
    Value<String>? targetId,
    Value<String>? templateKey,
    Value<bool>? requiredFlag,
    Value<bool>? inherit,
    Value<int>? rowid,
  }) {
    return ParameterAssignmentsCompanion(
      id: id ?? this.id,
      orgId: orgId ?? this.orgId,
      updatedAt: updatedAt ?? this.updatedAt,
      deviceId: deviceId ?? this.deviceId,
      dirty: dirty ?? this.dirty,
      retired: retired ?? this.retired,
      level: level ?? this.level,
      targetId: targetId ?? this.targetId,
      templateKey: templateKey ?? this.templateKey,
      requiredFlag: requiredFlag ?? this.requiredFlag,
      inherit: inherit ?? this.inherit,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (orgId.present) {
      map['org_id'] = Variable<String>(orgId.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (dirty.present) {
      map['dirty'] = Variable<bool>(dirty.value);
    }
    if (retired.present) {
      map['retired'] = Variable<bool>(retired.value);
    }
    if (level.present) {
      map['level'] = Variable<String>(level.value);
    }
    if (targetId.present) {
      map['target_id'] = Variable<String>(targetId.value);
    }
    if (templateKey.present) {
      map['template_key'] = Variable<String>(templateKey.value);
    }
    if (requiredFlag.present) {
      map['required_flag'] = Variable<bool>(requiredFlag.value);
    }
    if (inherit.present) {
      map['inherit'] = Variable<bool>(inherit.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ParameterAssignmentsCompanion(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('level: $level, ')
          ..write('targetId: $targetId, ')
          ..write('templateKey: $templateKey, ')
          ..write('requiredFlag: $requiredFlag, ')
          ..write('inherit: $inherit, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SurveysTable extends Surveys with TableInfo<$SurveysTable, Survey> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SurveysTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orgIdMeta = const VerificationMeta('orgId');
  @override
  late final GeneratedColumn<String> orgId = GeneratedColumn<String>(
    'org_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dirtyMeta = const VerificationMeta('dirty');
  @override
  late final GeneratedColumn<bool> dirty = GeneratedColumn<bool>(
    'dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _retiredMeta = const VerificationMeta(
    'retired',
  );
  @override
  late final GeneratedColumn<bool> retired = GeneratedColumn<bool>(
    'retired',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("retired" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _projectIdMeta = const VerificationMeta(
    'projectId',
  );
  @override
  late final GeneratedColumn<String> projectId = GeneratedColumn<String>(
    'project_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _scopeLevelMeta = const VerificationMeta(
    'scopeLevel',
  );
  @override
  late final GeneratedColumn<String> scopeLevel = GeneratedColumn<String>(
    'scope_level',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scopeIdMeta = const VerificationMeta(
    'scopeId',
  );
  @override
  late final GeneratedColumn<String> scopeId = GeneratedColumn<String>(
    'scope_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _surveyorIdMeta = const VerificationMeta(
    'surveyorId',
  );
  @override
  late final GeneratedColumn<String> surveyorId = GeneratedColumn<String>(
    'surveyor_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('draft'),
  );
  static const VerificationMeta _surveyDateMeta = const VerificationMeta(
    'surveyDate',
  );
  @override
  late final GeneratedColumn<DateTime> surveyDate = GeneratedColumn<DateTime>(
    'survey_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    projectId,
    scopeLevel,
    scopeId,
    name,
    surveyorId,
    status,
    surveyDate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'surveys';
  @override
  VerificationContext validateIntegrity(
    Insertable<Survey> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('org_id')) {
      context.handle(
        _orgIdMeta,
        orgId.isAcceptableOrUnknown(data['org_id']!, _orgIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orgIdMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('dirty')) {
      context.handle(
        _dirtyMeta,
        dirty.isAcceptableOrUnknown(data['dirty']!, _dirtyMeta),
      );
    }
    if (data.containsKey('retired')) {
      context.handle(
        _retiredMeta,
        retired.isAcceptableOrUnknown(data['retired']!, _retiredMeta),
      );
    }
    if (data.containsKey('project_id')) {
      context.handle(
        _projectIdMeta,
        projectId.isAcceptableOrUnknown(data['project_id']!, _projectIdMeta),
      );
    }
    if (data.containsKey('scope_level')) {
      context.handle(
        _scopeLevelMeta,
        scopeLevel.isAcceptableOrUnknown(data['scope_level']!, _scopeLevelMeta),
      );
    } else if (isInserting) {
      context.missing(_scopeLevelMeta);
    }
    if (data.containsKey('scope_id')) {
      context.handle(
        _scopeIdMeta,
        scopeId.isAcceptableOrUnknown(data['scope_id']!, _scopeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_scopeIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('surveyor_id')) {
      context.handle(
        _surveyorIdMeta,
        surveyorId.isAcceptableOrUnknown(data['surveyor_id']!, _surveyorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_surveyorIdMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('survey_date')) {
      context.handle(
        _surveyDateMeta,
        surveyDate.isAcceptableOrUnknown(data['survey_date']!, _surveyDateMeta),
      );
    } else if (isInserting) {
      context.missing(_surveyDateMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Survey map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Survey(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      orgId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}org_id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      dirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}dirty'],
      )!,
      retired: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}retired'],
      )!,
      projectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_id'],
      ),
      scopeLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scope_level'],
      )!,
      scopeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scope_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      surveyorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}surveyor_id'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      surveyDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}survey_date'],
      )!,
    );
  }

  @override
  $SurveysTable createAlias(String alias) {
    return $SurveysTable(attachedDatabase, alias);
  }
}

class Survey extends DataClass implements Insertable<Survey> {
  final String id;
  final String orgId;
  final DateTime updatedAt;
  final String? deviceId;
  final bool dirty;
  final bool retired;
  final String? projectId;
  final String scopeLevel;
  final String scopeId;
  final String name;
  final String surveyorId;
  final String status;
  final DateTime surveyDate;
  const Survey({
    required this.id,
    required this.orgId,
    required this.updatedAt,
    this.deviceId,
    required this.dirty,
    required this.retired,
    this.projectId,
    required this.scopeLevel,
    required this.scopeId,
    required this.name,
    required this.surveyorId,
    required this.status,
    required this.surveyDate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['org_id'] = Variable<String>(orgId);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['dirty'] = Variable<bool>(dirty);
    map['retired'] = Variable<bool>(retired);
    if (!nullToAbsent || projectId != null) {
      map['project_id'] = Variable<String>(projectId);
    }
    map['scope_level'] = Variable<String>(scopeLevel);
    map['scope_id'] = Variable<String>(scopeId);
    map['name'] = Variable<String>(name);
    map['surveyor_id'] = Variable<String>(surveyorId);
    map['status'] = Variable<String>(status);
    map['survey_date'] = Variable<DateTime>(surveyDate);
    return map;
  }

  SurveysCompanion toCompanion(bool nullToAbsent) {
    return SurveysCompanion(
      id: Value(id),
      orgId: Value(orgId),
      updatedAt: Value(updatedAt),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      dirty: Value(dirty),
      retired: Value(retired),
      projectId: projectId == null && nullToAbsent
          ? const Value.absent()
          : Value(projectId),
      scopeLevel: Value(scopeLevel),
      scopeId: Value(scopeId),
      name: Value(name),
      surveyorId: Value(surveyorId),
      status: Value(status),
      surveyDate: Value(surveyDate),
    );
  }

  factory Survey.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Survey(
      id: serializer.fromJson<String>(json['id']),
      orgId: serializer.fromJson<String>(json['orgId']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      dirty: serializer.fromJson<bool>(json['dirty']),
      retired: serializer.fromJson<bool>(json['retired']),
      projectId: serializer.fromJson<String?>(json['projectId']),
      scopeLevel: serializer.fromJson<String>(json['scopeLevel']),
      scopeId: serializer.fromJson<String>(json['scopeId']),
      name: serializer.fromJson<String>(json['name']),
      surveyorId: serializer.fromJson<String>(json['surveyorId']),
      status: serializer.fromJson<String>(json['status']),
      surveyDate: serializer.fromJson<DateTime>(json['surveyDate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'orgId': serializer.toJson<String>(orgId),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deviceId': serializer.toJson<String?>(deviceId),
      'dirty': serializer.toJson<bool>(dirty),
      'retired': serializer.toJson<bool>(retired),
      'projectId': serializer.toJson<String?>(projectId),
      'scopeLevel': serializer.toJson<String>(scopeLevel),
      'scopeId': serializer.toJson<String>(scopeId),
      'name': serializer.toJson<String>(name),
      'surveyorId': serializer.toJson<String>(surveyorId),
      'status': serializer.toJson<String>(status),
      'surveyDate': serializer.toJson<DateTime>(surveyDate),
    };
  }

  Survey copyWith({
    String? id,
    String? orgId,
    DateTime? updatedAt,
    Value<String?> deviceId = const Value.absent(),
    bool? dirty,
    bool? retired,
    Value<String?> projectId = const Value.absent(),
    String? scopeLevel,
    String? scopeId,
    String? name,
    String? surveyorId,
    String? status,
    DateTime? surveyDate,
  }) => Survey(
    id: id ?? this.id,
    orgId: orgId ?? this.orgId,
    updatedAt: updatedAt ?? this.updatedAt,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    dirty: dirty ?? this.dirty,
    retired: retired ?? this.retired,
    projectId: projectId.present ? projectId.value : this.projectId,
    scopeLevel: scopeLevel ?? this.scopeLevel,
    scopeId: scopeId ?? this.scopeId,
    name: name ?? this.name,
    surveyorId: surveyorId ?? this.surveyorId,
    status: status ?? this.status,
    surveyDate: surveyDate ?? this.surveyDate,
  );
  Survey copyWithCompanion(SurveysCompanion data) {
    return Survey(
      id: data.id.present ? data.id.value : this.id,
      orgId: data.orgId.present ? data.orgId.value : this.orgId,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      dirty: data.dirty.present ? data.dirty.value : this.dirty,
      retired: data.retired.present ? data.retired.value : this.retired,
      projectId: data.projectId.present ? data.projectId.value : this.projectId,
      scopeLevel: data.scopeLevel.present
          ? data.scopeLevel.value
          : this.scopeLevel,
      scopeId: data.scopeId.present ? data.scopeId.value : this.scopeId,
      name: data.name.present ? data.name.value : this.name,
      surveyorId: data.surveyorId.present
          ? data.surveyorId.value
          : this.surveyorId,
      status: data.status.present ? data.status.value : this.status,
      surveyDate: data.surveyDate.present
          ? data.surveyDate.value
          : this.surveyDate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Survey(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('projectId: $projectId, ')
          ..write('scopeLevel: $scopeLevel, ')
          ..write('scopeId: $scopeId, ')
          ..write('name: $name, ')
          ..write('surveyorId: $surveyorId, ')
          ..write('status: $status, ')
          ..write('surveyDate: $surveyDate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    projectId,
    scopeLevel,
    scopeId,
    name,
    surveyorId,
    status,
    surveyDate,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Survey &&
          other.id == this.id &&
          other.orgId == this.orgId &&
          other.updatedAt == this.updatedAt &&
          other.deviceId == this.deviceId &&
          other.dirty == this.dirty &&
          other.retired == this.retired &&
          other.projectId == this.projectId &&
          other.scopeLevel == this.scopeLevel &&
          other.scopeId == this.scopeId &&
          other.name == this.name &&
          other.surveyorId == this.surveyorId &&
          other.status == this.status &&
          other.surveyDate == this.surveyDate);
}

class SurveysCompanion extends UpdateCompanion<Survey> {
  final Value<String> id;
  final Value<String> orgId;
  final Value<DateTime> updatedAt;
  final Value<String?> deviceId;
  final Value<bool> dirty;
  final Value<bool> retired;
  final Value<String?> projectId;
  final Value<String> scopeLevel;
  final Value<String> scopeId;
  final Value<String> name;
  final Value<String> surveyorId;
  final Value<String> status;
  final Value<DateTime> surveyDate;
  final Value<int> rowid;
  const SurveysCompanion({
    this.id = const Value.absent(),
    this.orgId = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    this.projectId = const Value.absent(),
    this.scopeLevel = const Value.absent(),
    this.scopeId = const Value.absent(),
    this.name = const Value.absent(),
    this.surveyorId = const Value.absent(),
    this.status = const Value.absent(),
    this.surveyDate = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SurveysCompanion.insert({
    required String id,
    required String orgId,
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    this.projectId = const Value.absent(),
    required String scopeLevel,
    required String scopeId,
    required String name,
    required String surveyorId,
    this.status = const Value.absent(),
    required DateTime surveyDate,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       orgId = Value(orgId),
       scopeLevel = Value(scopeLevel),
       scopeId = Value(scopeId),
       name = Value(name),
       surveyorId = Value(surveyorId),
       surveyDate = Value(surveyDate);
  static Insertable<Survey> custom({
    Expression<String>? id,
    Expression<String>? orgId,
    Expression<DateTime>? updatedAt,
    Expression<String>? deviceId,
    Expression<bool>? dirty,
    Expression<bool>? retired,
    Expression<String>? projectId,
    Expression<String>? scopeLevel,
    Expression<String>? scopeId,
    Expression<String>? name,
    Expression<String>? surveyorId,
    Expression<String>? status,
    Expression<DateTime>? surveyDate,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orgId != null) 'org_id': orgId,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (dirty != null) 'dirty': dirty,
      if (retired != null) 'retired': retired,
      if (projectId != null) 'project_id': projectId,
      if (scopeLevel != null) 'scope_level': scopeLevel,
      if (scopeId != null) 'scope_id': scopeId,
      if (name != null) 'name': name,
      if (surveyorId != null) 'surveyor_id': surveyorId,
      if (status != null) 'status': status,
      if (surveyDate != null) 'survey_date': surveyDate,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SurveysCompanion copyWith({
    Value<String>? id,
    Value<String>? orgId,
    Value<DateTime>? updatedAt,
    Value<String?>? deviceId,
    Value<bool>? dirty,
    Value<bool>? retired,
    Value<String?>? projectId,
    Value<String>? scopeLevel,
    Value<String>? scopeId,
    Value<String>? name,
    Value<String>? surveyorId,
    Value<String>? status,
    Value<DateTime>? surveyDate,
    Value<int>? rowid,
  }) {
    return SurveysCompanion(
      id: id ?? this.id,
      orgId: orgId ?? this.orgId,
      updatedAt: updatedAt ?? this.updatedAt,
      deviceId: deviceId ?? this.deviceId,
      dirty: dirty ?? this.dirty,
      retired: retired ?? this.retired,
      projectId: projectId ?? this.projectId,
      scopeLevel: scopeLevel ?? this.scopeLevel,
      scopeId: scopeId ?? this.scopeId,
      name: name ?? this.name,
      surveyorId: surveyorId ?? this.surveyorId,
      status: status ?? this.status,
      surveyDate: surveyDate ?? this.surveyDate,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (orgId.present) {
      map['org_id'] = Variable<String>(orgId.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (dirty.present) {
      map['dirty'] = Variable<bool>(dirty.value);
    }
    if (retired.present) {
      map['retired'] = Variable<bool>(retired.value);
    }
    if (projectId.present) {
      map['project_id'] = Variable<String>(projectId.value);
    }
    if (scopeLevel.present) {
      map['scope_level'] = Variable<String>(scopeLevel.value);
    }
    if (scopeId.present) {
      map['scope_id'] = Variable<String>(scopeId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (surveyorId.present) {
      map['surveyor_id'] = Variable<String>(surveyorId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (surveyDate.present) {
      map['survey_date'] = Variable<DateTime>(surveyDate.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SurveysCompanion(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('projectId: $projectId, ')
          ..write('scopeLevel: $scopeLevel, ')
          ..write('scopeId: $scopeId, ')
          ..write('name: $name, ')
          ..write('surveyorId: $surveyorId, ')
          ..write('status: $status, ')
          ..write('surveyDate: $surveyDate, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ObservationsTable extends Observations
    with TableInfo<$ObservationsTable, Observation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ObservationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orgIdMeta = const VerificationMeta('orgId');
  @override
  late final GeneratedColumn<String> orgId = GeneratedColumn<String>(
    'org_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dirtyMeta = const VerificationMeta('dirty');
  @override
  late final GeneratedColumn<bool> dirty = GeneratedColumn<bool>(
    'dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _retiredMeta = const VerificationMeta(
    'retired',
  );
  @override
  late final GeneratedColumn<bool> retired = GeneratedColumn<bool>(
    'retired',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("retired" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _surveyIdMeta = const VerificationMeta(
    'surveyId',
  );
  @override
  late final GeneratedColumn<String> surveyId = GeneratedColumn<String>(
    'survey_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES surveys (id)',
    ),
  );
  static const VerificationMeta _locationLevelMeta = const VerificationMeta(
    'locationLevel',
  );
  @override
  late final GeneratedColumn<String> locationLevel = GeneratedColumn<String>(
    'location_level',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _locationIdMeta = const VerificationMeta(
    'locationId',
  );
  @override
  late final GeneratedColumn<String> locationId = GeneratedColumn<String>(
    'location_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _templateIdMeta = const VerificationMeta(
    'templateId',
  );
  @override
  late final GeneratedColumn<String> templateId = GeneratedColumn<String>(
    'template_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES templates (id)',
    ),
  );
  static const VerificationMeta _itemKeyMeta = const VerificationMeta(
    'itemKey',
  );
  @override
  late final GeneratedColumn<String> itemKey = GeneratedColumn<String>(
    'item_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  @override
  late final GeneratedColumn<int> rating = GeneratedColumn<int>(
    'rating',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<double> quantity = GeneratedColumn<double>(
    'quantity',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _priorityMeta = const VerificationMeta(
    'priority',
  );
  @override
  late final GeneratedColumn<String> priority = GeneratedColumn<String>(
    'priority',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _actionMeta = const VerificationMeta('action');
  @override
  late final GeneratedColumn<String> action = GeneratedColumn<String>(
    'action',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _costMeta = const VerificationMeta('cost');
  @override
  late final GeneratedColumn<double> cost = GeneratedColumn<double>(
    'cost',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    surveyId,
    locationLevel,
    locationId,
    templateId,
    itemKey,
    rating,
    quantity,
    priority,
    action,
    cost,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'observations';
  @override
  VerificationContext validateIntegrity(
    Insertable<Observation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('org_id')) {
      context.handle(
        _orgIdMeta,
        orgId.isAcceptableOrUnknown(data['org_id']!, _orgIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orgIdMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('dirty')) {
      context.handle(
        _dirtyMeta,
        dirty.isAcceptableOrUnknown(data['dirty']!, _dirtyMeta),
      );
    }
    if (data.containsKey('retired')) {
      context.handle(
        _retiredMeta,
        retired.isAcceptableOrUnknown(data['retired']!, _retiredMeta),
      );
    }
    if (data.containsKey('survey_id')) {
      context.handle(
        _surveyIdMeta,
        surveyId.isAcceptableOrUnknown(data['survey_id']!, _surveyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_surveyIdMeta);
    }
    if (data.containsKey('location_level')) {
      context.handle(
        _locationLevelMeta,
        locationLevel.isAcceptableOrUnknown(
          data['location_level']!,
          _locationLevelMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_locationLevelMeta);
    }
    if (data.containsKey('location_id')) {
      context.handle(
        _locationIdMeta,
        locationId.isAcceptableOrUnknown(data['location_id']!, _locationIdMeta),
      );
    } else if (isInserting) {
      context.missing(_locationIdMeta);
    }
    if (data.containsKey('template_id')) {
      context.handle(
        _templateIdMeta,
        templateId.isAcceptableOrUnknown(data['template_id']!, _templateIdMeta),
      );
    } else if (isInserting) {
      context.missing(_templateIdMeta);
    }
    if (data.containsKey('item_key')) {
      context.handle(
        _itemKeyMeta,
        itemKey.isAcceptableOrUnknown(data['item_key']!, _itemKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_itemKeyMeta);
    }
    if (data.containsKey('rating')) {
      context.handle(
        _ratingMeta,
        rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta),
      );
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    }
    if (data.containsKey('priority')) {
      context.handle(
        _priorityMeta,
        priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta),
      );
    }
    if (data.containsKey('action')) {
      context.handle(
        _actionMeta,
        action.isAcceptableOrUnknown(data['action']!, _actionMeta),
      );
    }
    if (data.containsKey('cost')) {
      context.handle(
        _costMeta,
        cost.isAcceptableOrUnknown(data['cost']!, _costMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {surveyId, locationId, templateId, itemKey},
  ];
  @override
  Observation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Observation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      orgId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}org_id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      dirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}dirty'],
      )!,
      retired: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}retired'],
      )!,
      surveyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}survey_id'],
      )!,
      locationLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}location_level'],
      )!,
      locationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}location_id'],
      )!,
      templateId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}template_id'],
      )!,
      itemKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_key'],
      )!,
      rating: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rating'],
      ),
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}quantity'],
      ),
      priority: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}priority'],
      ),
      action: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}action'],
      ),
      cost: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}cost'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
    );
  }

  @override
  $ObservationsTable createAlias(String alias) {
    return $ObservationsTable(attachedDatabase, alias);
  }
}

class Observation extends DataClass implements Insertable<Observation> {
  final String id;
  final String orgId;
  final DateTime updatedAt;
  final String? deviceId;
  final bool dirty;
  final bool retired;
  final String surveyId;
  final String locationLevel;
  final String locationId;
  final String templateId;
  final String itemKey;
  final int? rating;
  final double? quantity;
  final String? priority;
  final String? action;
  final double? cost;
  final String? note;
  const Observation({
    required this.id,
    required this.orgId,
    required this.updatedAt,
    this.deviceId,
    required this.dirty,
    required this.retired,
    required this.surveyId,
    required this.locationLevel,
    required this.locationId,
    required this.templateId,
    required this.itemKey,
    this.rating,
    this.quantity,
    this.priority,
    this.action,
    this.cost,
    this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['org_id'] = Variable<String>(orgId);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['dirty'] = Variable<bool>(dirty);
    map['retired'] = Variable<bool>(retired);
    map['survey_id'] = Variable<String>(surveyId);
    map['location_level'] = Variable<String>(locationLevel);
    map['location_id'] = Variable<String>(locationId);
    map['template_id'] = Variable<String>(templateId);
    map['item_key'] = Variable<String>(itemKey);
    if (!nullToAbsent || rating != null) {
      map['rating'] = Variable<int>(rating);
    }
    if (!nullToAbsent || quantity != null) {
      map['quantity'] = Variable<double>(quantity);
    }
    if (!nullToAbsent || priority != null) {
      map['priority'] = Variable<String>(priority);
    }
    if (!nullToAbsent || action != null) {
      map['action'] = Variable<String>(action);
    }
    if (!nullToAbsent || cost != null) {
      map['cost'] = Variable<double>(cost);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  ObservationsCompanion toCompanion(bool nullToAbsent) {
    return ObservationsCompanion(
      id: Value(id),
      orgId: Value(orgId),
      updatedAt: Value(updatedAt),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      dirty: Value(dirty),
      retired: Value(retired),
      surveyId: Value(surveyId),
      locationLevel: Value(locationLevel),
      locationId: Value(locationId),
      templateId: Value(templateId),
      itemKey: Value(itemKey),
      rating: rating == null && nullToAbsent
          ? const Value.absent()
          : Value(rating),
      quantity: quantity == null && nullToAbsent
          ? const Value.absent()
          : Value(quantity),
      priority: priority == null && nullToAbsent
          ? const Value.absent()
          : Value(priority),
      action: action == null && nullToAbsent
          ? const Value.absent()
          : Value(action),
      cost: cost == null && nullToAbsent ? const Value.absent() : Value(cost),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory Observation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Observation(
      id: serializer.fromJson<String>(json['id']),
      orgId: serializer.fromJson<String>(json['orgId']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      dirty: serializer.fromJson<bool>(json['dirty']),
      retired: serializer.fromJson<bool>(json['retired']),
      surveyId: serializer.fromJson<String>(json['surveyId']),
      locationLevel: serializer.fromJson<String>(json['locationLevel']),
      locationId: serializer.fromJson<String>(json['locationId']),
      templateId: serializer.fromJson<String>(json['templateId']),
      itemKey: serializer.fromJson<String>(json['itemKey']),
      rating: serializer.fromJson<int?>(json['rating']),
      quantity: serializer.fromJson<double?>(json['quantity']),
      priority: serializer.fromJson<String?>(json['priority']),
      action: serializer.fromJson<String?>(json['action']),
      cost: serializer.fromJson<double?>(json['cost']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'orgId': serializer.toJson<String>(orgId),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deviceId': serializer.toJson<String?>(deviceId),
      'dirty': serializer.toJson<bool>(dirty),
      'retired': serializer.toJson<bool>(retired),
      'surveyId': serializer.toJson<String>(surveyId),
      'locationLevel': serializer.toJson<String>(locationLevel),
      'locationId': serializer.toJson<String>(locationId),
      'templateId': serializer.toJson<String>(templateId),
      'itemKey': serializer.toJson<String>(itemKey),
      'rating': serializer.toJson<int?>(rating),
      'quantity': serializer.toJson<double?>(quantity),
      'priority': serializer.toJson<String?>(priority),
      'action': serializer.toJson<String?>(action),
      'cost': serializer.toJson<double?>(cost),
      'note': serializer.toJson<String?>(note),
    };
  }

  Observation copyWith({
    String? id,
    String? orgId,
    DateTime? updatedAt,
    Value<String?> deviceId = const Value.absent(),
    bool? dirty,
    bool? retired,
    String? surveyId,
    String? locationLevel,
    String? locationId,
    String? templateId,
    String? itemKey,
    Value<int?> rating = const Value.absent(),
    Value<double?> quantity = const Value.absent(),
    Value<String?> priority = const Value.absent(),
    Value<String?> action = const Value.absent(),
    Value<double?> cost = const Value.absent(),
    Value<String?> note = const Value.absent(),
  }) => Observation(
    id: id ?? this.id,
    orgId: orgId ?? this.orgId,
    updatedAt: updatedAt ?? this.updatedAt,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    dirty: dirty ?? this.dirty,
    retired: retired ?? this.retired,
    surveyId: surveyId ?? this.surveyId,
    locationLevel: locationLevel ?? this.locationLevel,
    locationId: locationId ?? this.locationId,
    templateId: templateId ?? this.templateId,
    itemKey: itemKey ?? this.itemKey,
    rating: rating.present ? rating.value : this.rating,
    quantity: quantity.present ? quantity.value : this.quantity,
    priority: priority.present ? priority.value : this.priority,
    action: action.present ? action.value : this.action,
    cost: cost.present ? cost.value : this.cost,
    note: note.present ? note.value : this.note,
  );
  Observation copyWithCompanion(ObservationsCompanion data) {
    return Observation(
      id: data.id.present ? data.id.value : this.id,
      orgId: data.orgId.present ? data.orgId.value : this.orgId,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      dirty: data.dirty.present ? data.dirty.value : this.dirty,
      retired: data.retired.present ? data.retired.value : this.retired,
      surveyId: data.surveyId.present ? data.surveyId.value : this.surveyId,
      locationLevel: data.locationLevel.present
          ? data.locationLevel.value
          : this.locationLevel,
      locationId: data.locationId.present
          ? data.locationId.value
          : this.locationId,
      templateId: data.templateId.present
          ? data.templateId.value
          : this.templateId,
      itemKey: data.itemKey.present ? data.itemKey.value : this.itemKey,
      rating: data.rating.present ? data.rating.value : this.rating,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      priority: data.priority.present ? data.priority.value : this.priority,
      action: data.action.present ? data.action.value : this.action,
      cost: data.cost.present ? data.cost.value : this.cost,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Observation(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('surveyId: $surveyId, ')
          ..write('locationLevel: $locationLevel, ')
          ..write('locationId: $locationId, ')
          ..write('templateId: $templateId, ')
          ..write('itemKey: $itemKey, ')
          ..write('rating: $rating, ')
          ..write('quantity: $quantity, ')
          ..write('priority: $priority, ')
          ..write('action: $action, ')
          ..write('cost: $cost, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    surveyId,
    locationLevel,
    locationId,
    templateId,
    itemKey,
    rating,
    quantity,
    priority,
    action,
    cost,
    note,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Observation &&
          other.id == this.id &&
          other.orgId == this.orgId &&
          other.updatedAt == this.updatedAt &&
          other.deviceId == this.deviceId &&
          other.dirty == this.dirty &&
          other.retired == this.retired &&
          other.surveyId == this.surveyId &&
          other.locationLevel == this.locationLevel &&
          other.locationId == this.locationId &&
          other.templateId == this.templateId &&
          other.itemKey == this.itemKey &&
          other.rating == this.rating &&
          other.quantity == this.quantity &&
          other.priority == this.priority &&
          other.action == this.action &&
          other.cost == this.cost &&
          other.note == this.note);
}

class ObservationsCompanion extends UpdateCompanion<Observation> {
  final Value<String> id;
  final Value<String> orgId;
  final Value<DateTime> updatedAt;
  final Value<String?> deviceId;
  final Value<bool> dirty;
  final Value<bool> retired;
  final Value<String> surveyId;
  final Value<String> locationLevel;
  final Value<String> locationId;
  final Value<String> templateId;
  final Value<String> itemKey;
  final Value<int?> rating;
  final Value<double?> quantity;
  final Value<String?> priority;
  final Value<String?> action;
  final Value<double?> cost;
  final Value<String?> note;
  final Value<int> rowid;
  const ObservationsCompanion({
    this.id = const Value.absent(),
    this.orgId = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    this.surveyId = const Value.absent(),
    this.locationLevel = const Value.absent(),
    this.locationId = const Value.absent(),
    this.templateId = const Value.absent(),
    this.itemKey = const Value.absent(),
    this.rating = const Value.absent(),
    this.quantity = const Value.absent(),
    this.priority = const Value.absent(),
    this.action = const Value.absent(),
    this.cost = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ObservationsCompanion.insert({
    required String id,
    required String orgId,
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    required String surveyId,
    required String locationLevel,
    required String locationId,
    required String templateId,
    required String itemKey,
    this.rating = const Value.absent(),
    this.quantity = const Value.absent(),
    this.priority = const Value.absent(),
    this.action = const Value.absent(),
    this.cost = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       orgId = Value(orgId),
       surveyId = Value(surveyId),
       locationLevel = Value(locationLevel),
       locationId = Value(locationId),
       templateId = Value(templateId),
       itemKey = Value(itemKey);
  static Insertable<Observation> custom({
    Expression<String>? id,
    Expression<String>? orgId,
    Expression<DateTime>? updatedAt,
    Expression<String>? deviceId,
    Expression<bool>? dirty,
    Expression<bool>? retired,
    Expression<String>? surveyId,
    Expression<String>? locationLevel,
    Expression<String>? locationId,
    Expression<String>? templateId,
    Expression<String>? itemKey,
    Expression<int>? rating,
    Expression<double>? quantity,
    Expression<String>? priority,
    Expression<String>? action,
    Expression<double>? cost,
    Expression<String>? note,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orgId != null) 'org_id': orgId,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (dirty != null) 'dirty': dirty,
      if (retired != null) 'retired': retired,
      if (surveyId != null) 'survey_id': surveyId,
      if (locationLevel != null) 'location_level': locationLevel,
      if (locationId != null) 'location_id': locationId,
      if (templateId != null) 'template_id': templateId,
      if (itemKey != null) 'item_key': itemKey,
      if (rating != null) 'rating': rating,
      if (quantity != null) 'quantity': quantity,
      if (priority != null) 'priority': priority,
      if (action != null) 'action': action,
      if (cost != null) 'cost': cost,
      if (note != null) 'note': note,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ObservationsCompanion copyWith({
    Value<String>? id,
    Value<String>? orgId,
    Value<DateTime>? updatedAt,
    Value<String?>? deviceId,
    Value<bool>? dirty,
    Value<bool>? retired,
    Value<String>? surveyId,
    Value<String>? locationLevel,
    Value<String>? locationId,
    Value<String>? templateId,
    Value<String>? itemKey,
    Value<int?>? rating,
    Value<double?>? quantity,
    Value<String?>? priority,
    Value<String?>? action,
    Value<double?>? cost,
    Value<String?>? note,
    Value<int>? rowid,
  }) {
    return ObservationsCompanion(
      id: id ?? this.id,
      orgId: orgId ?? this.orgId,
      updatedAt: updatedAt ?? this.updatedAt,
      deviceId: deviceId ?? this.deviceId,
      dirty: dirty ?? this.dirty,
      retired: retired ?? this.retired,
      surveyId: surveyId ?? this.surveyId,
      locationLevel: locationLevel ?? this.locationLevel,
      locationId: locationId ?? this.locationId,
      templateId: templateId ?? this.templateId,
      itemKey: itemKey ?? this.itemKey,
      rating: rating ?? this.rating,
      quantity: quantity ?? this.quantity,
      priority: priority ?? this.priority,
      action: action ?? this.action,
      cost: cost ?? this.cost,
      note: note ?? this.note,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (orgId.present) {
      map['org_id'] = Variable<String>(orgId.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (dirty.present) {
      map['dirty'] = Variable<bool>(dirty.value);
    }
    if (retired.present) {
      map['retired'] = Variable<bool>(retired.value);
    }
    if (surveyId.present) {
      map['survey_id'] = Variable<String>(surveyId.value);
    }
    if (locationLevel.present) {
      map['location_level'] = Variable<String>(locationLevel.value);
    }
    if (locationId.present) {
      map['location_id'] = Variable<String>(locationId.value);
    }
    if (templateId.present) {
      map['template_id'] = Variable<String>(templateId.value);
    }
    if (itemKey.present) {
      map['item_key'] = Variable<String>(itemKey.value);
    }
    if (rating.present) {
      map['rating'] = Variable<int>(rating.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<double>(quantity.value);
    }
    if (priority.present) {
      map['priority'] = Variable<String>(priority.value);
    }
    if (action.present) {
      map['action'] = Variable<String>(action.value);
    }
    if (cost.present) {
      map['cost'] = Variable<double>(cost.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ObservationsCompanion(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('surveyId: $surveyId, ')
          ..write('locationLevel: $locationLevel, ')
          ..write('locationId: $locationId, ')
          ..write('templateId: $templateId, ')
          ..write('itemKey: $itemKey, ')
          ..write('rating: $rating, ')
          ..write('quantity: $quantity, ')
          ..write('priority: $priority, ')
          ..write('action: $action, ')
          ..write('cost: $cost, ')
          ..write('note: $note, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PhotosTable extends Photos with TableInfo<$PhotosTable, Photo> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PhotosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orgIdMeta = const VerificationMeta('orgId');
  @override
  late final GeneratedColumn<String> orgId = GeneratedColumn<String>(
    'org_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dirtyMeta = const VerificationMeta('dirty');
  @override
  late final GeneratedColumn<bool> dirty = GeneratedColumn<bool>(
    'dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _retiredMeta = const VerificationMeta(
    'retired',
  );
  @override
  late final GeneratedColumn<bool> retired = GeneratedColumn<bool>(
    'retired',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("retired" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _surveyIdMeta = const VerificationMeta(
    'surveyId',
  );
  @override
  late final GeneratedColumn<String> surveyId = GeneratedColumn<String>(
    'survey_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES surveys (id)',
    ),
  );
  static const VerificationMeta _roomIdMeta = const VerificationMeta('roomId');
  @override
  late final GeneratedColumn<String> roomId = GeneratedColumn<String>(
    'room_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES rooms (id)',
    ),
  );
  static const VerificationMeta _templateIdMeta = const VerificationMeta(
    'templateId',
  );
  @override
  late final GeneratedColumn<String> templateId = GeneratedColumn<String>(
    'template_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _itemKeyMeta = const VerificationMeta(
    'itemKey',
  );
  @override
  late final GeneratedColumn<String> itemKey = GeneratedColumn<String>(
    'item_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _assetIdMeta = const VerificationMeta(
    'assetId',
  );
  @override
  late final GeneratedColumn<String> assetId = GeneratedColumn<String>(
    'asset_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _captionMeta = const VerificationMeta(
    'caption',
  );
  @override
  late final GeneratedColumn<String> caption = GeneratedColumn<String>(
    'caption',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _takenByMeta = const VerificationMeta(
    'takenBy',
  );
  @override
  late final GeneratedColumn<String> takenBy = GeneratedColumn<String>(
    'taken_by',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _takenAtMeta = const VerificationMeta(
    'takenAt',
  );
  @override
  late final GeneratedColumn<DateTime> takenAt = GeneratedColumn<DateTime>(
    'taken_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localPathMeta = const VerificationMeta(
    'localPath',
  );
  @override
  late final GeneratedColumn<String> localPath = GeneratedColumn<String>(
    'local_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _remotePathMeta = const VerificationMeta(
    'remotePath',
  );
  @override
  late final GeneratedColumn<String> remotePath = GeneratedColumn<String>(
    'remote_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uploadedMeta = const VerificationMeta(
    'uploaded',
  );
  @override
  late final GeneratedColumn<bool> uploaded = GeneratedColumn<bool>(
    'uploaded',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("uploaded" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _widthMeta = const VerificationMeta('width');
  @override
  late final GeneratedColumn<int> width = GeneratedColumn<int>(
    'width',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _heightMeta = const VerificationMeta('height');
  @override
  late final GeneratedColumn<int> height = GeneratedColumn<int>(
    'height',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    surveyId,
    roomId,
    templateId,
    itemKey,
    assetId,
    caption,
    takenBy,
    takenAt,
    localPath,
    remotePath,
    uploaded,
    width,
    height,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'photos';
  @override
  VerificationContext validateIntegrity(
    Insertable<Photo> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('org_id')) {
      context.handle(
        _orgIdMeta,
        orgId.isAcceptableOrUnknown(data['org_id']!, _orgIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orgIdMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('dirty')) {
      context.handle(
        _dirtyMeta,
        dirty.isAcceptableOrUnknown(data['dirty']!, _dirtyMeta),
      );
    }
    if (data.containsKey('retired')) {
      context.handle(
        _retiredMeta,
        retired.isAcceptableOrUnknown(data['retired']!, _retiredMeta),
      );
    }
    if (data.containsKey('survey_id')) {
      context.handle(
        _surveyIdMeta,
        surveyId.isAcceptableOrUnknown(data['survey_id']!, _surveyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_surveyIdMeta);
    }
    if (data.containsKey('room_id')) {
      context.handle(
        _roomIdMeta,
        roomId.isAcceptableOrUnknown(data['room_id']!, _roomIdMeta),
      );
    } else if (isInserting) {
      context.missing(_roomIdMeta);
    }
    if (data.containsKey('template_id')) {
      context.handle(
        _templateIdMeta,
        templateId.isAcceptableOrUnknown(data['template_id']!, _templateIdMeta),
      );
    }
    if (data.containsKey('item_key')) {
      context.handle(
        _itemKeyMeta,
        itemKey.isAcceptableOrUnknown(data['item_key']!, _itemKeyMeta),
      );
    }
    if (data.containsKey('asset_id')) {
      context.handle(
        _assetIdMeta,
        assetId.isAcceptableOrUnknown(data['asset_id']!, _assetIdMeta),
      );
    }
    if (data.containsKey('caption')) {
      context.handle(
        _captionMeta,
        caption.isAcceptableOrUnknown(data['caption']!, _captionMeta),
      );
    }
    if (data.containsKey('taken_by')) {
      context.handle(
        _takenByMeta,
        takenBy.isAcceptableOrUnknown(data['taken_by']!, _takenByMeta),
      );
    } else if (isInserting) {
      context.missing(_takenByMeta);
    }
    if (data.containsKey('taken_at')) {
      context.handle(
        _takenAtMeta,
        takenAt.isAcceptableOrUnknown(data['taken_at']!, _takenAtMeta),
      );
    } else if (isInserting) {
      context.missing(_takenAtMeta);
    }
    if (data.containsKey('local_path')) {
      context.handle(
        _localPathMeta,
        localPath.isAcceptableOrUnknown(data['local_path']!, _localPathMeta),
      );
    }
    if (data.containsKey('remote_path')) {
      context.handle(
        _remotePathMeta,
        remotePath.isAcceptableOrUnknown(data['remote_path']!, _remotePathMeta),
      );
    } else if (isInserting) {
      context.missing(_remotePathMeta);
    }
    if (data.containsKey('uploaded')) {
      context.handle(
        _uploadedMeta,
        uploaded.isAcceptableOrUnknown(data['uploaded']!, _uploadedMeta),
      );
    }
    if (data.containsKey('width')) {
      context.handle(
        _widthMeta,
        width.isAcceptableOrUnknown(data['width']!, _widthMeta),
      );
    }
    if (data.containsKey('height')) {
      context.handle(
        _heightMeta,
        height.isAcceptableOrUnknown(data['height']!, _heightMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Photo map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Photo(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      orgId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}org_id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      dirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}dirty'],
      )!,
      retired: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}retired'],
      )!,
      surveyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}survey_id'],
      )!,
      roomId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room_id'],
      )!,
      templateId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}template_id'],
      ),
      itemKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_key'],
      ),
      assetId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}asset_id'],
      ),
      caption: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}caption'],
      ),
      takenBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}taken_by'],
      )!,
      takenAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}taken_at'],
      )!,
      localPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_path'],
      )!,
      remotePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remote_path'],
      )!,
      uploaded: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}uploaded'],
      )!,
      width: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}width'],
      ),
      height: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}height'],
      ),
    );
  }

  @override
  $PhotosTable createAlias(String alias) {
    return $PhotosTable(attachedDatabase, alias);
  }
}

class Photo extends DataClass implements Insertable<Photo> {
  final String id;
  final String orgId;
  final DateTime updatedAt;
  final String? deviceId;
  final bool dirty;
  final bool retired;
  final String surveyId;
  final String roomId;
  final String? templateId;
  final String? itemKey;

  /// Phase 2: the asset (pin) the photo shows; roomId stays the room it is in.
  final String? assetId;
  final String? caption;
  final String takenBy;
  final DateTime takenAt;

  /// Device file (app documents/photos/{id}.jpg); empty on devices that only have the server copy.
  final String localPath;

  /// Storage path: {orgId}/{surveyId}/{id}.jpg
  final String remotePath;
  final bool uploaded;
  final int? width;
  final int? height;
  const Photo({
    required this.id,
    required this.orgId,
    required this.updatedAt,
    this.deviceId,
    required this.dirty,
    required this.retired,
    required this.surveyId,
    required this.roomId,
    this.templateId,
    this.itemKey,
    this.assetId,
    this.caption,
    required this.takenBy,
    required this.takenAt,
    required this.localPath,
    required this.remotePath,
    required this.uploaded,
    this.width,
    this.height,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['org_id'] = Variable<String>(orgId);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['dirty'] = Variable<bool>(dirty);
    map['retired'] = Variable<bool>(retired);
    map['survey_id'] = Variable<String>(surveyId);
    map['room_id'] = Variable<String>(roomId);
    if (!nullToAbsent || templateId != null) {
      map['template_id'] = Variable<String>(templateId);
    }
    if (!nullToAbsent || itemKey != null) {
      map['item_key'] = Variable<String>(itemKey);
    }
    if (!nullToAbsent || assetId != null) {
      map['asset_id'] = Variable<String>(assetId);
    }
    if (!nullToAbsent || caption != null) {
      map['caption'] = Variable<String>(caption);
    }
    map['taken_by'] = Variable<String>(takenBy);
    map['taken_at'] = Variable<DateTime>(takenAt);
    map['local_path'] = Variable<String>(localPath);
    map['remote_path'] = Variable<String>(remotePath);
    map['uploaded'] = Variable<bool>(uploaded);
    if (!nullToAbsent || width != null) {
      map['width'] = Variable<int>(width);
    }
    if (!nullToAbsent || height != null) {
      map['height'] = Variable<int>(height);
    }
    return map;
  }

  PhotosCompanion toCompanion(bool nullToAbsent) {
    return PhotosCompanion(
      id: Value(id),
      orgId: Value(orgId),
      updatedAt: Value(updatedAt),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      dirty: Value(dirty),
      retired: Value(retired),
      surveyId: Value(surveyId),
      roomId: Value(roomId),
      templateId: templateId == null && nullToAbsent
          ? const Value.absent()
          : Value(templateId),
      itemKey: itemKey == null && nullToAbsent
          ? const Value.absent()
          : Value(itemKey),
      assetId: assetId == null && nullToAbsent
          ? const Value.absent()
          : Value(assetId),
      caption: caption == null && nullToAbsent
          ? const Value.absent()
          : Value(caption),
      takenBy: Value(takenBy),
      takenAt: Value(takenAt),
      localPath: Value(localPath),
      remotePath: Value(remotePath),
      uploaded: Value(uploaded),
      width: width == null && nullToAbsent
          ? const Value.absent()
          : Value(width),
      height: height == null && nullToAbsent
          ? const Value.absent()
          : Value(height),
    );
  }

  factory Photo.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Photo(
      id: serializer.fromJson<String>(json['id']),
      orgId: serializer.fromJson<String>(json['orgId']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      dirty: serializer.fromJson<bool>(json['dirty']),
      retired: serializer.fromJson<bool>(json['retired']),
      surveyId: serializer.fromJson<String>(json['surveyId']),
      roomId: serializer.fromJson<String>(json['roomId']),
      templateId: serializer.fromJson<String?>(json['templateId']),
      itemKey: serializer.fromJson<String?>(json['itemKey']),
      assetId: serializer.fromJson<String?>(json['assetId']),
      caption: serializer.fromJson<String?>(json['caption']),
      takenBy: serializer.fromJson<String>(json['takenBy']),
      takenAt: serializer.fromJson<DateTime>(json['takenAt']),
      localPath: serializer.fromJson<String>(json['localPath']),
      remotePath: serializer.fromJson<String>(json['remotePath']),
      uploaded: serializer.fromJson<bool>(json['uploaded']),
      width: serializer.fromJson<int?>(json['width']),
      height: serializer.fromJson<int?>(json['height']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'orgId': serializer.toJson<String>(orgId),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deviceId': serializer.toJson<String?>(deviceId),
      'dirty': serializer.toJson<bool>(dirty),
      'retired': serializer.toJson<bool>(retired),
      'surveyId': serializer.toJson<String>(surveyId),
      'roomId': serializer.toJson<String>(roomId),
      'templateId': serializer.toJson<String?>(templateId),
      'itemKey': serializer.toJson<String?>(itemKey),
      'assetId': serializer.toJson<String?>(assetId),
      'caption': serializer.toJson<String?>(caption),
      'takenBy': serializer.toJson<String>(takenBy),
      'takenAt': serializer.toJson<DateTime>(takenAt),
      'localPath': serializer.toJson<String>(localPath),
      'remotePath': serializer.toJson<String>(remotePath),
      'uploaded': serializer.toJson<bool>(uploaded),
      'width': serializer.toJson<int?>(width),
      'height': serializer.toJson<int?>(height),
    };
  }

  Photo copyWith({
    String? id,
    String? orgId,
    DateTime? updatedAt,
    Value<String?> deviceId = const Value.absent(),
    bool? dirty,
    bool? retired,
    String? surveyId,
    String? roomId,
    Value<String?> templateId = const Value.absent(),
    Value<String?> itemKey = const Value.absent(),
    Value<String?> assetId = const Value.absent(),
    Value<String?> caption = const Value.absent(),
    String? takenBy,
    DateTime? takenAt,
    String? localPath,
    String? remotePath,
    bool? uploaded,
    Value<int?> width = const Value.absent(),
    Value<int?> height = const Value.absent(),
  }) => Photo(
    id: id ?? this.id,
    orgId: orgId ?? this.orgId,
    updatedAt: updatedAt ?? this.updatedAt,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    dirty: dirty ?? this.dirty,
    retired: retired ?? this.retired,
    surveyId: surveyId ?? this.surveyId,
    roomId: roomId ?? this.roomId,
    templateId: templateId.present ? templateId.value : this.templateId,
    itemKey: itemKey.present ? itemKey.value : this.itemKey,
    assetId: assetId.present ? assetId.value : this.assetId,
    caption: caption.present ? caption.value : this.caption,
    takenBy: takenBy ?? this.takenBy,
    takenAt: takenAt ?? this.takenAt,
    localPath: localPath ?? this.localPath,
    remotePath: remotePath ?? this.remotePath,
    uploaded: uploaded ?? this.uploaded,
    width: width.present ? width.value : this.width,
    height: height.present ? height.value : this.height,
  );
  Photo copyWithCompanion(PhotosCompanion data) {
    return Photo(
      id: data.id.present ? data.id.value : this.id,
      orgId: data.orgId.present ? data.orgId.value : this.orgId,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      dirty: data.dirty.present ? data.dirty.value : this.dirty,
      retired: data.retired.present ? data.retired.value : this.retired,
      surveyId: data.surveyId.present ? data.surveyId.value : this.surveyId,
      roomId: data.roomId.present ? data.roomId.value : this.roomId,
      templateId: data.templateId.present
          ? data.templateId.value
          : this.templateId,
      itemKey: data.itemKey.present ? data.itemKey.value : this.itemKey,
      assetId: data.assetId.present ? data.assetId.value : this.assetId,
      caption: data.caption.present ? data.caption.value : this.caption,
      takenBy: data.takenBy.present ? data.takenBy.value : this.takenBy,
      takenAt: data.takenAt.present ? data.takenAt.value : this.takenAt,
      localPath: data.localPath.present ? data.localPath.value : this.localPath,
      remotePath: data.remotePath.present
          ? data.remotePath.value
          : this.remotePath,
      uploaded: data.uploaded.present ? data.uploaded.value : this.uploaded,
      width: data.width.present ? data.width.value : this.width,
      height: data.height.present ? data.height.value : this.height,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Photo(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('surveyId: $surveyId, ')
          ..write('roomId: $roomId, ')
          ..write('templateId: $templateId, ')
          ..write('itemKey: $itemKey, ')
          ..write('assetId: $assetId, ')
          ..write('caption: $caption, ')
          ..write('takenBy: $takenBy, ')
          ..write('takenAt: $takenAt, ')
          ..write('localPath: $localPath, ')
          ..write('remotePath: $remotePath, ')
          ..write('uploaded: $uploaded, ')
          ..write('width: $width, ')
          ..write('height: $height')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    surveyId,
    roomId,
    templateId,
    itemKey,
    assetId,
    caption,
    takenBy,
    takenAt,
    localPath,
    remotePath,
    uploaded,
    width,
    height,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Photo &&
          other.id == this.id &&
          other.orgId == this.orgId &&
          other.updatedAt == this.updatedAt &&
          other.deviceId == this.deviceId &&
          other.dirty == this.dirty &&
          other.retired == this.retired &&
          other.surveyId == this.surveyId &&
          other.roomId == this.roomId &&
          other.templateId == this.templateId &&
          other.itemKey == this.itemKey &&
          other.assetId == this.assetId &&
          other.caption == this.caption &&
          other.takenBy == this.takenBy &&
          other.takenAt == this.takenAt &&
          other.localPath == this.localPath &&
          other.remotePath == this.remotePath &&
          other.uploaded == this.uploaded &&
          other.width == this.width &&
          other.height == this.height);
}

class PhotosCompanion extends UpdateCompanion<Photo> {
  final Value<String> id;
  final Value<String> orgId;
  final Value<DateTime> updatedAt;
  final Value<String?> deviceId;
  final Value<bool> dirty;
  final Value<bool> retired;
  final Value<String> surveyId;
  final Value<String> roomId;
  final Value<String?> templateId;
  final Value<String?> itemKey;
  final Value<String?> assetId;
  final Value<String?> caption;
  final Value<String> takenBy;
  final Value<DateTime> takenAt;
  final Value<String> localPath;
  final Value<String> remotePath;
  final Value<bool> uploaded;
  final Value<int?> width;
  final Value<int?> height;
  final Value<int> rowid;
  const PhotosCompanion({
    this.id = const Value.absent(),
    this.orgId = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    this.surveyId = const Value.absent(),
    this.roomId = const Value.absent(),
    this.templateId = const Value.absent(),
    this.itemKey = const Value.absent(),
    this.assetId = const Value.absent(),
    this.caption = const Value.absent(),
    this.takenBy = const Value.absent(),
    this.takenAt = const Value.absent(),
    this.localPath = const Value.absent(),
    this.remotePath = const Value.absent(),
    this.uploaded = const Value.absent(),
    this.width = const Value.absent(),
    this.height = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PhotosCompanion.insert({
    required String id,
    required String orgId,
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    required String surveyId,
    required String roomId,
    this.templateId = const Value.absent(),
    this.itemKey = const Value.absent(),
    this.assetId = const Value.absent(),
    this.caption = const Value.absent(),
    required String takenBy,
    required DateTime takenAt,
    this.localPath = const Value.absent(),
    required String remotePath,
    this.uploaded = const Value.absent(),
    this.width = const Value.absent(),
    this.height = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       orgId = Value(orgId),
       surveyId = Value(surveyId),
       roomId = Value(roomId),
       takenBy = Value(takenBy),
       takenAt = Value(takenAt),
       remotePath = Value(remotePath);
  static Insertable<Photo> custom({
    Expression<String>? id,
    Expression<String>? orgId,
    Expression<DateTime>? updatedAt,
    Expression<String>? deviceId,
    Expression<bool>? dirty,
    Expression<bool>? retired,
    Expression<String>? surveyId,
    Expression<String>? roomId,
    Expression<String>? templateId,
    Expression<String>? itemKey,
    Expression<String>? assetId,
    Expression<String>? caption,
    Expression<String>? takenBy,
    Expression<DateTime>? takenAt,
    Expression<String>? localPath,
    Expression<String>? remotePath,
    Expression<bool>? uploaded,
    Expression<int>? width,
    Expression<int>? height,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orgId != null) 'org_id': orgId,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (dirty != null) 'dirty': dirty,
      if (retired != null) 'retired': retired,
      if (surveyId != null) 'survey_id': surveyId,
      if (roomId != null) 'room_id': roomId,
      if (templateId != null) 'template_id': templateId,
      if (itemKey != null) 'item_key': itemKey,
      if (assetId != null) 'asset_id': assetId,
      if (caption != null) 'caption': caption,
      if (takenBy != null) 'taken_by': takenBy,
      if (takenAt != null) 'taken_at': takenAt,
      if (localPath != null) 'local_path': localPath,
      if (remotePath != null) 'remote_path': remotePath,
      if (uploaded != null) 'uploaded': uploaded,
      if (width != null) 'width': width,
      if (height != null) 'height': height,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PhotosCompanion copyWith({
    Value<String>? id,
    Value<String>? orgId,
    Value<DateTime>? updatedAt,
    Value<String?>? deviceId,
    Value<bool>? dirty,
    Value<bool>? retired,
    Value<String>? surveyId,
    Value<String>? roomId,
    Value<String?>? templateId,
    Value<String?>? itemKey,
    Value<String?>? assetId,
    Value<String?>? caption,
    Value<String>? takenBy,
    Value<DateTime>? takenAt,
    Value<String>? localPath,
    Value<String>? remotePath,
    Value<bool>? uploaded,
    Value<int?>? width,
    Value<int?>? height,
    Value<int>? rowid,
  }) {
    return PhotosCompanion(
      id: id ?? this.id,
      orgId: orgId ?? this.orgId,
      updatedAt: updatedAt ?? this.updatedAt,
      deviceId: deviceId ?? this.deviceId,
      dirty: dirty ?? this.dirty,
      retired: retired ?? this.retired,
      surveyId: surveyId ?? this.surveyId,
      roomId: roomId ?? this.roomId,
      templateId: templateId ?? this.templateId,
      itemKey: itemKey ?? this.itemKey,
      assetId: assetId ?? this.assetId,
      caption: caption ?? this.caption,
      takenBy: takenBy ?? this.takenBy,
      takenAt: takenAt ?? this.takenAt,
      localPath: localPath ?? this.localPath,
      remotePath: remotePath ?? this.remotePath,
      uploaded: uploaded ?? this.uploaded,
      width: width ?? this.width,
      height: height ?? this.height,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (orgId.present) {
      map['org_id'] = Variable<String>(orgId.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (dirty.present) {
      map['dirty'] = Variable<bool>(dirty.value);
    }
    if (retired.present) {
      map['retired'] = Variable<bool>(retired.value);
    }
    if (surveyId.present) {
      map['survey_id'] = Variable<String>(surveyId.value);
    }
    if (roomId.present) {
      map['room_id'] = Variable<String>(roomId.value);
    }
    if (templateId.present) {
      map['template_id'] = Variable<String>(templateId.value);
    }
    if (itemKey.present) {
      map['item_key'] = Variable<String>(itemKey.value);
    }
    if (assetId.present) {
      map['asset_id'] = Variable<String>(assetId.value);
    }
    if (caption.present) {
      map['caption'] = Variable<String>(caption.value);
    }
    if (takenBy.present) {
      map['taken_by'] = Variable<String>(takenBy.value);
    }
    if (takenAt.present) {
      map['taken_at'] = Variable<DateTime>(takenAt.value);
    }
    if (localPath.present) {
      map['local_path'] = Variable<String>(localPath.value);
    }
    if (remotePath.present) {
      map['remote_path'] = Variable<String>(remotePath.value);
    }
    if (uploaded.present) {
      map['uploaded'] = Variable<bool>(uploaded.value);
    }
    if (width.present) {
      map['width'] = Variable<int>(width.value);
    }
    if (height.present) {
      map['height'] = Variable<int>(height.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PhotosCompanion(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('surveyId: $surveyId, ')
          ..write('roomId: $roomId, ')
          ..write('templateId: $templateId, ')
          ..write('itemKey: $itemKey, ')
          ..write('assetId: $assetId, ')
          ..write('caption: $caption, ')
          ..write('takenBy: $takenBy, ')
          ..write('takenAt: $takenAt, ')
          ..write('localPath: $localPath, ')
          ..write('remotePath: $remotePath, ')
          ..write('uploaded: $uploaded, ')
          ..write('width: $width, ')
          ..write('height: $height, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ChangeRequestsTable extends ChangeRequests
    with TableInfo<$ChangeRequestsTable, ChangeRequest> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChangeRequestsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orgIdMeta = const VerificationMeta('orgId');
  @override
  late final GeneratedColumn<String> orgId = GeneratedColumn<String>(
    'org_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dirtyMeta = const VerificationMeta('dirty');
  @override
  late final GeneratedColumn<bool> dirty = GeneratedColumn<bool>(
    'dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _retiredMeta = const VerificationMeta(
    'retired',
  );
  @override
  late final GeneratedColumn<bool> retired = GeneratedColumn<bool>(
    'retired',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("retired" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _roomIdMeta = const VerificationMeta('roomId');
  @override
  late final GeneratedColumn<String> roomId = GeneratedColumn<String>(
    'room_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES rooms (id)',
    ),
  );
  static const VerificationMeta _fieldMeta = const VerificationMeta('field');
  @override
  late final GeneratedColumn<String> field = GeneratedColumn<String>(
    'field',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currentValueMeta = const VerificationMeta(
    'currentValue',
  );
  @override
  late final GeneratedColumn<String> currentValue = GeneratedColumn<String>(
    'current_value',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _proposedValueMeta = const VerificationMeta(
    'proposedValue',
  );
  @override
  late final GeneratedColumn<String> proposedValue = GeneratedColumn<String>(
    'proposed_value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _requestedByMeta = const VerificationMeta(
    'requestedBy',
  );
  @override
  late final GeneratedColumn<String> requestedBy = GeneratedColumn<String>(
    'requested_by',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('open'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    roomId,
    field,
    currentValue,
    proposedValue,
    requestedBy,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'change_requests';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChangeRequest> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('org_id')) {
      context.handle(
        _orgIdMeta,
        orgId.isAcceptableOrUnknown(data['org_id']!, _orgIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orgIdMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('dirty')) {
      context.handle(
        _dirtyMeta,
        dirty.isAcceptableOrUnknown(data['dirty']!, _dirtyMeta),
      );
    }
    if (data.containsKey('retired')) {
      context.handle(
        _retiredMeta,
        retired.isAcceptableOrUnknown(data['retired']!, _retiredMeta),
      );
    }
    if (data.containsKey('room_id')) {
      context.handle(
        _roomIdMeta,
        roomId.isAcceptableOrUnknown(data['room_id']!, _roomIdMeta),
      );
    } else if (isInserting) {
      context.missing(_roomIdMeta);
    }
    if (data.containsKey('field')) {
      context.handle(
        _fieldMeta,
        field.isAcceptableOrUnknown(data['field']!, _fieldMeta),
      );
    } else if (isInserting) {
      context.missing(_fieldMeta);
    }
    if (data.containsKey('current_value')) {
      context.handle(
        _currentValueMeta,
        currentValue.isAcceptableOrUnknown(
          data['current_value']!,
          _currentValueMeta,
        ),
      );
    }
    if (data.containsKey('proposed_value')) {
      context.handle(
        _proposedValueMeta,
        proposedValue.isAcceptableOrUnknown(
          data['proposed_value']!,
          _proposedValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_proposedValueMeta);
    }
    if (data.containsKey('requested_by')) {
      context.handle(
        _requestedByMeta,
        requestedBy.isAcceptableOrUnknown(
          data['requested_by']!,
          _requestedByMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_requestedByMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ChangeRequest map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChangeRequest(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      orgId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}org_id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      dirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}dirty'],
      )!,
      retired: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}retired'],
      )!,
      roomId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room_id'],
      )!,
      field: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}field'],
      )!,
      currentValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}current_value'],
      ),
      proposedValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}proposed_value'],
      )!,
      requestedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}requested_by'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  $ChangeRequestsTable createAlias(String alias) {
    return $ChangeRequestsTable(attachedDatabase, alias);
  }
}

class ChangeRequest extends DataClass implements Insertable<ChangeRequest> {
  final String id;
  final String orgId;
  final DateTime updatedAt;
  final String? deviceId;
  final bool dirty;
  final bool retired;
  final String roomId;
  final String field;
  final String? currentValue;
  final String proposedValue;
  final String requestedBy;
  final String status;
  const ChangeRequest({
    required this.id,
    required this.orgId,
    required this.updatedAt,
    this.deviceId,
    required this.dirty,
    required this.retired,
    required this.roomId,
    required this.field,
    this.currentValue,
    required this.proposedValue,
    required this.requestedBy,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['org_id'] = Variable<String>(orgId);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['dirty'] = Variable<bool>(dirty);
    map['retired'] = Variable<bool>(retired);
    map['room_id'] = Variable<String>(roomId);
    map['field'] = Variable<String>(field);
    if (!nullToAbsent || currentValue != null) {
      map['current_value'] = Variable<String>(currentValue);
    }
    map['proposed_value'] = Variable<String>(proposedValue);
    map['requested_by'] = Variable<String>(requestedBy);
    map['status'] = Variable<String>(status);
    return map;
  }

  ChangeRequestsCompanion toCompanion(bool nullToAbsent) {
    return ChangeRequestsCompanion(
      id: Value(id),
      orgId: Value(orgId),
      updatedAt: Value(updatedAt),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      dirty: Value(dirty),
      retired: Value(retired),
      roomId: Value(roomId),
      field: Value(field),
      currentValue: currentValue == null && nullToAbsent
          ? const Value.absent()
          : Value(currentValue),
      proposedValue: Value(proposedValue),
      requestedBy: Value(requestedBy),
      status: Value(status),
    );
  }

  factory ChangeRequest.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChangeRequest(
      id: serializer.fromJson<String>(json['id']),
      orgId: serializer.fromJson<String>(json['orgId']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      dirty: serializer.fromJson<bool>(json['dirty']),
      retired: serializer.fromJson<bool>(json['retired']),
      roomId: serializer.fromJson<String>(json['roomId']),
      field: serializer.fromJson<String>(json['field']),
      currentValue: serializer.fromJson<String?>(json['currentValue']),
      proposedValue: serializer.fromJson<String>(json['proposedValue']),
      requestedBy: serializer.fromJson<String>(json['requestedBy']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'orgId': serializer.toJson<String>(orgId),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deviceId': serializer.toJson<String?>(deviceId),
      'dirty': serializer.toJson<bool>(dirty),
      'retired': serializer.toJson<bool>(retired),
      'roomId': serializer.toJson<String>(roomId),
      'field': serializer.toJson<String>(field),
      'currentValue': serializer.toJson<String?>(currentValue),
      'proposedValue': serializer.toJson<String>(proposedValue),
      'requestedBy': serializer.toJson<String>(requestedBy),
      'status': serializer.toJson<String>(status),
    };
  }

  ChangeRequest copyWith({
    String? id,
    String? orgId,
    DateTime? updatedAt,
    Value<String?> deviceId = const Value.absent(),
    bool? dirty,
    bool? retired,
    String? roomId,
    String? field,
    Value<String?> currentValue = const Value.absent(),
    String? proposedValue,
    String? requestedBy,
    String? status,
  }) => ChangeRequest(
    id: id ?? this.id,
    orgId: orgId ?? this.orgId,
    updatedAt: updatedAt ?? this.updatedAt,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    dirty: dirty ?? this.dirty,
    retired: retired ?? this.retired,
    roomId: roomId ?? this.roomId,
    field: field ?? this.field,
    currentValue: currentValue.present ? currentValue.value : this.currentValue,
    proposedValue: proposedValue ?? this.proposedValue,
    requestedBy: requestedBy ?? this.requestedBy,
    status: status ?? this.status,
  );
  ChangeRequest copyWithCompanion(ChangeRequestsCompanion data) {
    return ChangeRequest(
      id: data.id.present ? data.id.value : this.id,
      orgId: data.orgId.present ? data.orgId.value : this.orgId,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      dirty: data.dirty.present ? data.dirty.value : this.dirty,
      retired: data.retired.present ? data.retired.value : this.retired,
      roomId: data.roomId.present ? data.roomId.value : this.roomId,
      field: data.field.present ? data.field.value : this.field,
      currentValue: data.currentValue.present
          ? data.currentValue.value
          : this.currentValue,
      proposedValue: data.proposedValue.present
          ? data.proposedValue.value
          : this.proposedValue,
      requestedBy: data.requestedBy.present
          ? data.requestedBy.value
          : this.requestedBy,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChangeRequest(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('roomId: $roomId, ')
          ..write('field: $field, ')
          ..write('currentValue: $currentValue, ')
          ..write('proposedValue: $proposedValue, ')
          ..write('requestedBy: $requestedBy, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    roomId,
    field,
    currentValue,
    proposedValue,
    requestedBy,
    status,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChangeRequest &&
          other.id == this.id &&
          other.orgId == this.orgId &&
          other.updatedAt == this.updatedAt &&
          other.deviceId == this.deviceId &&
          other.dirty == this.dirty &&
          other.retired == this.retired &&
          other.roomId == this.roomId &&
          other.field == this.field &&
          other.currentValue == this.currentValue &&
          other.proposedValue == this.proposedValue &&
          other.requestedBy == this.requestedBy &&
          other.status == this.status);
}

class ChangeRequestsCompanion extends UpdateCompanion<ChangeRequest> {
  final Value<String> id;
  final Value<String> orgId;
  final Value<DateTime> updatedAt;
  final Value<String?> deviceId;
  final Value<bool> dirty;
  final Value<bool> retired;
  final Value<String> roomId;
  final Value<String> field;
  final Value<String?> currentValue;
  final Value<String> proposedValue;
  final Value<String> requestedBy;
  final Value<String> status;
  final Value<int> rowid;
  const ChangeRequestsCompanion({
    this.id = const Value.absent(),
    this.orgId = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    this.roomId = const Value.absent(),
    this.field = const Value.absent(),
    this.currentValue = const Value.absent(),
    this.proposedValue = const Value.absent(),
    this.requestedBy = const Value.absent(),
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChangeRequestsCompanion.insert({
    required String id,
    required String orgId,
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    required String roomId,
    required String field,
    this.currentValue = const Value.absent(),
    required String proposedValue,
    required String requestedBy,
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       orgId = Value(orgId),
       roomId = Value(roomId),
       field = Value(field),
       proposedValue = Value(proposedValue),
       requestedBy = Value(requestedBy);
  static Insertable<ChangeRequest> custom({
    Expression<String>? id,
    Expression<String>? orgId,
    Expression<DateTime>? updatedAt,
    Expression<String>? deviceId,
    Expression<bool>? dirty,
    Expression<bool>? retired,
    Expression<String>? roomId,
    Expression<String>? field,
    Expression<String>? currentValue,
    Expression<String>? proposedValue,
    Expression<String>? requestedBy,
    Expression<String>? status,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orgId != null) 'org_id': orgId,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (dirty != null) 'dirty': dirty,
      if (retired != null) 'retired': retired,
      if (roomId != null) 'room_id': roomId,
      if (field != null) 'field': field,
      if (currentValue != null) 'current_value': currentValue,
      if (proposedValue != null) 'proposed_value': proposedValue,
      if (requestedBy != null) 'requested_by': requestedBy,
      if (status != null) 'status': status,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChangeRequestsCompanion copyWith({
    Value<String>? id,
    Value<String>? orgId,
    Value<DateTime>? updatedAt,
    Value<String?>? deviceId,
    Value<bool>? dirty,
    Value<bool>? retired,
    Value<String>? roomId,
    Value<String>? field,
    Value<String?>? currentValue,
    Value<String>? proposedValue,
    Value<String>? requestedBy,
    Value<String>? status,
    Value<int>? rowid,
  }) {
    return ChangeRequestsCompanion(
      id: id ?? this.id,
      orgId: orgId ?? this.orgId,
      updatedAt: updatedAt ?? this.updatedAt,
      deviceId: deviceId ?? this.deviceId,
      dirty: dirty ?? this.dirty,
      retired: retired ?? this.retired,
      roomId: roomId ?? this.roomId,
      field: field ?? this.field,
      currentValue: currentValue ?? this.currentValue,
      proposedValue: proposedValue ?? this.proposedValue,
      requestedBy: requestedBy ?? this.requestedBy,
      status: status ?? this.status,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (orgId.present) {
      map['org_id'] = Variable<String>(orgId.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (dirty.present) {
      map['dirty'] = Variable<bool>(dirty.value);
    }
    if (retired.present) {
      map['retired'] = Variable<bool>(retired.value);
    }
    if (roomId.present) {
      map['room_id'] = Variable<String>(roomId.value);
    }
    if (field.present) {
      map['field'] = Variable<String>(field.value);
    }
    if (currentValue.present) {
      map['current_value'] = Variable<String>(currentValue.value);
    }
    if (proposedValue.present) {
      map['proposed_value'] = Variable<String>(proposedValue.value);
    }
    if (requestedBy.present) {
      map['requested_by'] = Variable<String>(requestedBy.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChangeRequestsCompanion(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('roomId: $roomId, ')
          ..write('field: $field, ')
          ..write('currentValue: $currentValue, ')
          ..write('proposedValue: $proposedValue, ')
          ..write('requestedBy: $requestedBy, ')
          ..write('status: $status, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FloorPlansTable extends FloorPlans
    with TableInfo<$FloorPlansTable, FloorPlan> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FloorPlansTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orgIdMeta = const VerificationMeta('orgId');
  @override
  late final GeneratedColumn<String> orgId = GeneratedColumn<String>(
    'org_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dirtyMeta = const VerificationMeta('dirty');
  @override
  late final GeneratedColumn<bool> dirty = GeneratedColumn<bool>(
    'dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _retiredMeta = const VerificationMeta(
    'retired',
  );
  @override
  late final GeneratedColumn<bool> retired = GeneratedColumn<bool>(
    'retired',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("retired" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _floorIdsJsonMeta = const VerificationMeta(
    'floorIdsJson',
  );
  @override
  late final GeneratedColumn<String> floorIdsJson = GeneratedColumn<String>(
    'floor_ids_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _planJsonMeta = const VerificationMeta(
    'planJson',
  );
  @override
  late final GeneratedColumn<String> planJson = GeneratedColumn<String>(
    'plan_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    name,
    floorIdsJson,
    version,
    source,
    planJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'floor_plans';
  @override
  VerificationContext validateIntegrity(
    Insertable<FloorPlan> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('org_id')) {
      context.handle(
        _orgIdMeta,
        orgId.isAcceptableOrUnknown(data['org_id']!, _orgIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orgIdMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('dirty')) {
      context.handle(
        _dirtyMeta,
        dirty.isAcceptableOrUnknown(data['dirty']!, _dirtyMeta),
      );
    }
    if (data.containsKey('retired')) {
      context.handle(
        _retiredMeta,
        retired.isAcceptableOrUnknown(data['retired']!, _retiredMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('floor_ids_json')) {
      context.handle(
        _floorIdsJsonMeta,
        floorIdsJson.isAcceptableOrUnknown(
          data['floor_ids_json']!,
          _floorIdsJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_floorIdsJsonMeta);
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    } else if (isInserting) {
      context.missing(_versionMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('plan_json')) {
      context.handle(
        _planJsonMeta,
        planJson.isAcceptableOrUnknown(data['plan_json']!, _planJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_planJsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FloorPlan map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FloorPlan(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      orgId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}org_id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      dirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}dirty'],
      )!,
      retired: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}retired'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      floorIdsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}floor_ids_json'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      planJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plan_json'],
      )!,
    );
  }

  @override
  $FloorPlansTable createAlias(String alias) {
    return $FloorPlansTable(attachedDatabase, alias);
  }
}

class FloorPlan extends DataClass implements Insertable<FloorPlan> {
  final String id;
  final String orgId;
  final DateTime updatedAt;
  final String? deviceId;
  final bool dirty;
  final bool retired;
  final String name;
  final String floorIdsJson;
  final int version;
  final String source;
  final String planJson;
  const FloorPlan({
    required this.id,
    required this.orgId,
    required this.updatedAt,
    this.deviceId,
    required this.dirty,
    required this.retired,
    required this.name,
    required this.floorIdsJson,
    required this.version,
    required this.source,
    required this.planJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['org_id'] = Variable<String>(orgId);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['dirty'] = Variable<bool>(dirty);
    map['retired'] = Variable<bool>(retired);
    map['name'] = Variable<String>(name);
    map['floor_ids_json'] = Variable<String>(floorIdsJson);
    map['version'] = Variable<int>(version);
    map['source'] = Variable<String>(source);
    map['plan_json'] = Variable<String>(planJson);
    return map;
  }

  FloorPlansCompanion toCompanion(bool nullToAbsent) {
    return FloorPlansCompanion(
      id: Value(id),
      orgId: Value(orgId),
      updatedAt: Value(updatedAt),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      dirty: Value(dirty),
      retired: Value(retired),
      name: Value(name),
      floorIdsJson: Value(floorIdsJson),
      version: Value(version),
      source: Value(source),
      planJson: Value(planJson),
    );
  }

  factory FloorPlan.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FloorPlan(
      id: serializer.fromJson<String>(json['id']),
      orgId: serializer.fromJson<String>(json['orgId']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      dirty: serializer.fromJson<bool>(json['dirty']),
      retired: serializer.fromJson<bool>(json['retired']),
      name: serializer.fromJson<String>(json['name']),
      floorIdsJson: serializer.fromJson<String>(json['floorIdsJson']),
      version: serializer.fromJson<int>(json['version']),
      source: serializer.fromJson<String>(json['source']),
      planJson: serializer.fromJson<String>(json['planJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'orgId': serializer.toJson<String>(orgId),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deviceId': serializer.toJson<String?>(deviceId),
      'dirty': serializer.toJson<bool>(dirty),
      'retired': serializer.toJson<bool>(retired),
      'name': serializer.toJson<String>(name),
      'floorIdsJson': serializer.toJson<String>(floorIdsJson),
      'version': serializer.toJson<int>(version),
      'source': serializer.toJson<String>(source),
      'planJson': serializer.toJson<String>(planJson),
    };
  }

  FloorPlan copyWith({
    String? id,
    String? orgId,
    DateTime? updatedAt,
    Value<String?> deviceId = const Value.absent(),
    bool? dirty,
    bool? retired,
    String? name,
    String? floorIdsJson,
    int? version,
    String? source,
    String? planJson,
  }) => FloorPlan(
    id: id ?? this.id,
    orgId: orgId ?? this.orgId,
    updatedAt: updatedAt ?? this.updatedAt,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    dirty: dirty ?? this.dirty,
    retired: retired ?? this.retired,
    name: name ?? this.name,
    floorIdsJson: floorIdsJson ?? this.floorIdsJson,
    version: version ?? this.version,
    source: source ?? this.source,
    planJson: planJson ?? this.planJson,
  );
  FloorPlan copyWithCompanion(FloorPlansCompanion data) {
    return FloorPlan(
      id: data.id.present ? data.id.value : this.id,
      orgId: data.orgId.present ? data.orgId.value : this.orgId,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      dirty: data.dirty.present ? data.dirty.value : this.dirty,
      retired: data.retired.present ? data.retired.value : this.retired,
      name: data.name.present ? data.name.value : this.name,
      floorIdsJson: data.floorIdsJson.present
          ? data.floorIdsJson.value
          : this.floorIdsJson,
      version: data.version.present ? data.version.value : this.version,
      source: data.source.present ? data.source.value : this.source,
      planJson: data.planJson.present ? data.planJson.value : this.planJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FloorPlan(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('name: $name, ')
          ..write('floorIdsJson: $floorIdsJson, ')
          ..write('version: $version, ')
          ..write('source: $source, ')
          ..write('planJson: $planJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    name,
    floorIdsJson,
    version,
    source,
    planJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FloorPlan &&
          other.id == this.id &&
          other.orgId == this.orgId &&
          other.updatedAt == this.updatedAt &&
          other.deviceId == this.deviceId &&
          other.dirty == this.dirty &&
          other.retired == this.retired &&
          other.name == this.name &&
          other.floorIdsJson == this.floorIdsJson &&
          other.version == this.version &&
          other.source == this.source &&
          other.planJson == this.planJson);
}

class FloorPlansCompanion extends UpdateCompanion<FloorPlan> {
  final Value<String> id;
  final Value<String> orgId;
  final Value<DateTime> updatedAt;
  final Value<String?> deviceId;
  final Value<bool> dirty;
  final Value<bool> retired;
  final Value<String> name;
  final Value<String> floorIdsJson;
  final Value<int> version;
  final Value<String> source;
  final Value<String> planJson;
  final Value<int> rowid;
  const FloorPlansCompanion({
    this.id = const Value.absent(),
    this.orgId = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    this.name = const Value.absent(),
    this.floorIdsJson = const Value.absent(),
    this.version = const Value.absent(),
    this.source = const Value.absent(),
    this.planJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FloorPlansCompanion.insert({
    required String id,
    required String orgId,
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    required String name,
    required String floorIdsJson,
    required int version,
    required String source,
    required String planJson,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       orgId = Value(orgId),
       name = Value(name),
       floorIdsJson = Value(floorIdsJson),
       version = Value(version),
       source = Value(source),
       planJson = Value(planJson);
  static Insertable<FloorPlan> custom({
    Expression<String>? id,
    Expression<String>? orgId,
    Expression<DateTime>? updatedAt,
    Expression<String>? deviceId,
    Expression<bool>? dirty,
    Expression<bool>? retired,
    Expression<String>? name,
    Expression<String>? floorIdsJson,
    Expression<int>? version,
    Expression<String>? source,
    Expression<String>? planJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orgId != null) 'org_id': orgId,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (dirty != null) 'dirty': dirty,
      if (retired != null) 'retired': retired,
      if (name != null) 'name': name,
      if (floorIdsJson != null) 'floor_ids_json': floorIdsJson,
      if (version != null) 'version': version,
      if (source != null) 'source': source,
      if (planJson != null) 'plan_json': planJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FloorPlansCompanion copyWith({
    Value<String>? id,
    Value<String>? orgId,
    Value<DateTime>? updatedAt,
    Value<String?>? deviceId,
    Value<bool>? dirty,
    Value<bool>? retired,
    Value<String>? name,
    Value<String>? floorIdsJson,
    Value<int>? version,
    Value<String>? source,
    Value<String>? planJson,
    Value<int>? rowid,
  }) {
    return FloorPlansCompanion(
      id: id ?? this.id,
      orgId: orgId ?? this.orgId,
      updatedAt: updatedAt ?? this.updatedAt,
      deviceId: deviceId ?? this.deviceId,
      dirty: dirty ?? this.dirty,
      retired: retired ?? this.retired,
      name: name ?? this.name,
      floorIdsJson: floorIdsJson ?? this.floorIdsJson,
      version: version ?? this.version,
      source: source ?? this.source,
      planJson: planJson ?? this.planJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (orgId.present) {
      map['org_id'] = Variable<String>(orgId.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (dirty.present) {
      map['dirty'] = Variable<bool>(dirty.value);
    }
    if (retired.present) {
      map['retired'] = Variable<bool>(retired.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (floorIdsJson.present) {
      map['floor_ids_json'] = Variable<String>(floorIdsJson.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (planJson.present) {
      map['plan_json'] = Variable<String>(planJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FloorPlansCompanion(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('name: $name, ')
          ..write('floorIdsJson: $floorIdsJson, ')
          ..write('version: $version, ')
          ..write('source: $source, ')
          ..write('planJson: $planJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SurveyProjectsTable extends SurveyProjects
    with TableInfo<$SurveyProjectsTable, SurveyProject> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SurveyProjectsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orgIdMeta = const VerificationMeta('orgId');
  @override
  late final GeneratedColumn<String> orgId = GeneratedColumn<String>(
    'org_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dirtyMeta = const VerificationMeta('dirty');
  @override
  late final GeneratedColumn<bool> dirty = GeneratedColumn<bool>(
    'dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _retiredMeta = const VerificationMeta(
    'retired',
  );
  @override
  late final GeneratedColumn<bool> retired = GeneratedColumn<bool>(
    'retired',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("retired" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('draft'),
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dueDateMeta = const VerificationMeta(
    'dueDate',
  );
  @override
  late final GeneratedColumn<DateTime> dueDate = GeneratedColumn<DateTime>(
    'due_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _copiedFromMeta = const VerificationMeta(
    'copiedFrom',
  );
  @override
  late final GeneratedColumn<String> copiedFrom = GeneratedColumn<String>(
    'copied_from',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    name,
    description,
    status,
    startDate,
    dueDate,
    createdBy,
    copiedFrom,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'survey_projects';
  @override
  VerificationContext validateIntegrity(
    Insertable<SurveyProject> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('org_id')) {
      context.handle(
        _orgIdMeta,
        orgId.isAcceptableOrUnknown(data['org_id']!, _orgIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orgIdMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('dirty')) {
      context.handle(
        _dirtyMeta,
        dirty.isAcceptableOrUnknown(data['dirty']!, _dirtyMeta),
      );
    }
    if (data.containsKey('retired')) {
      context.handle(
        _retiredMeta,
        retired.isAcceptableOrUnknown(data['retired']!, _retiredMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    }
    if (data.containsKey('due_date')) {
      context.handle(
        _dueDateMeta,
        dueDate.isAcceptableOrUnknown(data['due_date']!, _dueDateMeta),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    } else if (isInserting) {
      context.missing(_createdByMeta);
    }
    if (data.containsKey('copied_from')) {
      context.handle(
        _copiedFromMeta,
        copiedFrom.isAcceptableOrUnknown(data['copied_from']!, _copiedFromMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SurveyProject map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SurveyProject(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      orgId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}org_id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      dirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}dirty'],
      )!,
      retired: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}retired'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      ),
      dueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}due_date'],
      ),
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      )!,
      copiedFrom: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}copied_from'],
      ),
    );
  }

  @override
  $SurveyProjectsTable createAlias(String alias) {
    return $SurveyProjectsTable(attachedDatabase, alias);
  }
}

class SurveyProject extends DataClass implements Insertable<SurveyProject> {
  final String id;
  final String orgId;
  final DateTime updatedAt;
  final String? deviceId;
  final bool dirty;
  final bool retired;
  final String name;
  final String? description;
  final String status;
  final DateTime? startDate;
  final DateTime? dueDate;
  final String createdBy;
  final String? copiedFrom;
  const SurveyProject({
    required this.id,
    required this.orgId,
    required this.updatedAt,
    this.deviceId,
    required this.dirty,
    required this.retired,
    required this.name,
    this.description,
    required this.status,
    this.startDate,
    this.dueDate,
    required this.createdBy,
    this.copiedFrom,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['org_id'] = Variable<String>(orgId);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['dirty'] = Variable<bool>(dirty);
    map['retired'] = Variable<bool>(retired);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || startDate != null) {
      map['start_date'] = Variable<DateTime>(startDate);
    }
    if (!nullToAbsent || dueDate != null) {
      map['due_date'] = Variable<DateTime>(dueDate);
    }
    map['created_by'] = Variable<String>(createdBy);
    if (!nullToAbsent || copiedFrom != null) {
      map['copied_from'] = Variable<String>(copiedFrom);
    }
    return map;
  }

  SurveyProjectsCompanion toCompanion(bool nullToAbsent) {
    return SurveyProjectsCompanion(
      id: Value(id),
      orgId: Value(orgId),
      updatedAt: Value(updatedAt),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      dirty: Value(dirty),
      retired: Value(retired),
      name: Value(name),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      status: Value(status),
      startDate: startDate == null && nullToAbsent
          ? const Value.absent()
          : Value(startDate),
      dueDate: dueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(dueDate),
      createdBy: Value(createdBy),
      copiedFrom: copiedFrom == null && nullToAbsent
          ? const Value.absent()
          : Value(copiedFrom),
    );
  }

  factory SurveyProject.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SurveyProject(
      id: serializer.fromJson<String>(json['id']),
      orgId: serializer.fromJson<String>(json['orgId']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      dirty: serializer.fromJson<bool>(json['dirty']),
      retired: serializer.fromJson<bool>(json['retired']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String?>(json['description']),
      status: serializer.fromJson<String>(json['status']),
      startDate: serializer.fromJson<DateTime?>(json['startDate']),
      dueDate: serializer.fromJson<DateTime?>(json['dueDate']),
      createdBy: serializer.fromJson<String>(json['createdBy']),
      copiedFrom: serializer.fromJson<String?>(json['copiedFrom']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'orgId': serializer.toJson<String>(orgId),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deviceId': serializer.toJson<String?>(deviceId),
      'dirty': serializer.toJson<bool>(dirty),
      'retired': serializer.toJson<bool>(retired),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String?>(description),
      'status': serializer.toJson<String>(status),
      'startDate': serializer.toJson<DateTime?>(startDate),
      'dueDate': serializer.toJson<DateTime?>(dueDate),
      'createdBy': serializer.toJson<String>(createdBy),
      'copiedFrom': serializer.toJson<String?>(copiedFrom),
    };
  }

  SurveyProject copyWith({
    String? id,
    String? orgId,
    DateTime? updatedAt,
    Value<String?> deviceId = const Value.absent(),
    bool? dirty,
    bool? retired,
    String? name,
    Value<String?> description = const Value.absent(),
    String? status,
    Value<DateTime?> startDate = const Value.absent(),
    Value<DateTime?> dueDate = const Value.absent(),
    String? createdBy,
    Value<String?> copiedFrom = const Value.absent(),
  }) => SurveyProject(
    id: id ?? this.id,
    orgId: orgId ?? this.orgId,
    updatedAt: updatedAt ?? this.updatedAt,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    dirty: dirty ?? this.dirty,
    retired: retired ?? this.retired,
    name: name ?? this.name,
    description: description.present ? description.value : this.description,
    status: status ?? this.status,
    startDate: startDate.present ? startDate.value : this.startDate,
    dueDate: dueDate.present ? dueDate.value : this.dueDate,
    createdBy: createdBy ?? this.createdBy,
    copiedFrom: copiedFrom.present ? copiedFrom.value : this.copiedFrom,
  );
  SurveyProject copyWithCompanion(SurveyProjectsCompanion data) {
    return SurveyProject(
      id: data.id.present ? data.id.value : this.id,
      orgId: data.orgId.present ? data.orgId.value : this.orgId,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      dirty: data.dirty.present ? data.dirty.value : this.dirty,
      retired: data.retired.present ? data.retired.value : this.retired,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      status: data.status.present ? data.status.value : this.status,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      copiedFrom: data.copiedFrom.present
          ? data.copiedFrom.value
          : this.copiedFrom,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SurveyProject(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('status: $status, ')
          ..write('startDate: $startDate, ')
          ..write('dueDate: $dueDate, ')
          ..write('createdBy: $createdBy, ')
          ..write('copiedFrom: $copiedFrom')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    name,
    description,
    status,
    startDate,
    dueDate,
    createdBy,
    copiedFrom,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SurveyProject &&
          other.id == this.id &&
          other.orgId == this.orgId &&
          other.updatedAt == this.updatedAt &&
          other.deviceId == this.deviceId &&
          other.dirty == this.dirty &&
          other.retired == this.retired &&
          other.name == this.name &&
          other.description == this.description &&
          other.status == this.status &&
          other.startDate == this.startDate &&
          other.dueDate == this.dueDate &&
          other.createdBy == this.createdBy &&
          other.copiedFrom == this.copiedFrom);
}

class SurveyProjectsCompanion extends UpdateCompanion<SurveyProject> {
  final Value<String> id;
  final Value<String> orgId;
  final Value<DateTime> updatedAt;
  final Value<String?> deviceId;
  final Value<bool> dirty;
  final Value<bool> retired;
  final Value<String> name;
  final Value<String?> description;
  final Value<String> status;
  final Value<DateTime?> startDate;
  final Value<DateTime?> dueDate;
  final Value<String> createdBy;
  final Value<String?> copiedFrom;
  final Value<int> rowid;
  const SurveyProjectsCompanion({
    this.id = const Value.absent(),
    this.orgId = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.status = const Value.absent(),
    this.startDate = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.copiedFrom = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SurveyProjectsCompanion.insert({
    required String id,
    required String orgId,
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    required String name,
    this.description = const Value.absent(),
    this.status = const Value.absent(),
    this.startDate = const Value.absent(),
    this.dueDate = const Value.absent(),
    required String createdBy,
    this.copiedFrom = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       orgId = Value(orgId),
       name = Value(name),
       createdBy = Value(createdBy);
  static Insertable<SurveyProject> custom({
    Expression<String>? id,
    Expression<String>? orgId,
    Expression<DateTime>? updatedAt,
    Expression<String>? deviceId,
    Expression<bool>? dirty,
    Expression<bool>? retired,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? status,
    Expression<DateTime>? startDate,
    Expression<DateTime>? dueDate,
    Expression<String>? createdBy,
    Expression<String>? copiedFrom,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orgId != null) 'org_id': orgId,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (dirty != null) 'dirty': dirty,
      if (retired != null) 'retired': retired,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (status != null) 'status': status,
      if (startDate != null) 'start_date': startDate,
      if (dueDate != null) 'due_date': dueDate,
      if (createdBy != null) 'created_by': createdBy,
      if (copiedFrom != null) 'copied_from': copiedFrom,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SurveyProjectsCompanion copyWith({
    Value<String>? id,
    Value<String>? orgId,
    Value<DateTime>? updatedAt,
    Value<String?>? deviceId,
    Value<bool>? dirty,
    Value<bool>? retired,
    Value<String>? name,
    Value<String?>? description,
    Value<String>? status,
    Value<DateTime?>? startDate,
    Value<DateTime?>? dueDate,
    Value<String>? createdBy,
    Value<String?>? copiedFrom,
    Value<int>? rowid,
  }) {
    return SurveyProjectsCompanion(
      id: id ?? this.id,
      orgId: orgId ?? this.orgId,
      updatedAt: updatedAt ?? this.updatedAt,
      deviceId: deviceId ?? this.deviceId,
      dirty: dirty ?? this.dirty,
      retired: retired ?? this.retired,
      name: name ?? this.name,
      description: description ?? this.description,
      status: status ?? this.status,
      startDate: startDate ?? this.startDate,
      dueDate: dueDate ?? this.dueDate,
      createdBy: createdBy ?? this.createdBy,
      copiedFrom: copiedFrom ?? this.copiedFrom,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (orgId.present) {
      map['org_id'] = Variable<String>(orgId.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (dirty.present) {
      map['dirty'] = Variable<bool>(dirty.value);
    }
    if (retired.present) {
      map['retired'] = Variable<bool>(retired.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (dueDate.present) {
      map['due_date'] = Variable<DateTime>(dueDate.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (copiedFrom.present) {
      map['copied_from'] = Variable<String>(copiedFrom.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SurveyProjectsCompanion(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('status: $status, ')
          ..write('startDate: $startDate, ')
          ..write('dueDate: $dueDate, ')
          ..write('createdBy: $createdBy, ')
          ..write('copiedFrom: $copiedFrom, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProjectLocationsTable extends ProjectLocations
    with TableInfo<$ProjectLocationsTable, ProjectLocation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProjectLocationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orgIdMeta = const VerificationMeta('orgId');
  @override
  late final GeneratedColumn<String> orgId = GeneratedColumn<String>(
    'org_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dirtyMeta = const VerificationMeta('dirty');
  @override
  late final GeneratedColumn<bool> dirty = GeneratedColumn<bool>(
    'dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _retiredMeta = const VerificationMeta(
    'retired',
  );
  @override
  late final GeneratedColumn<bool> retired = GeneratedColumn<bool>(
    'retired',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("retired" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _projectIdMeta = const VerificationMeta(
    'projectId',
  );
  @override
  late final GeneratedColumn<String> projectId = GeneratedColumn<String>(
    'project_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES survey_projects (id)',
    ),
  );
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  @override
  late final GeneratedColumn<String> level = GeneratedColumn<String>(
    'level',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetIdMeta = const VerificationMeta(
    'targetId',
  );
  @override
  late final GeneratedColumn<String> targetId = GeneratedColumn<String>(
    'target_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _includeMeta = const VerificationMeta(
    'include',
  );
  @override
  late final GeneratedColumn<bool> include = GeneratedColumn<bool>(
    'include',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("include" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    projectId,
    level,
    targetId,
    include,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'project_locations';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProjectLocation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('org_id')) {
      context.handle(
        _orgIdMeta,
        orgId.isAcceptableOrUnknown(data['org_id']!, _orgIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orgIdMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('dirty')) {
      context.handle(
        _dirtyMeta,
        dirty.isAcceptableOrUnknown(data['dirty']!, _dirtyMeta),
      );
    }
    if (data.containsKey('retired')) {
      context.handle(
        _retiredMeta,
        retired.isAcceptableOrUnknown(data['retired']!, _retiredMeta),
      );
    }
    if (data.containsKey('project_id')) {
      context.handle(
        _projectIdMeta,
        projectId.isAcceptableOrUnknown(data['project_id']!, _projectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_projectIdMeta);
    }
    if (data.containsKey('level')) {
      context.handle(
        _levelMeta,
        level.isAcceptableOrUnknown(data['level']!, _levelMeta),
      );
    } else if (isInserting) {
      context.missing(_levelMeta);
    }
    if (data.containsKey('target_id')) {
      context.handle(
        _targetIdMeta,
        targetId.isAcceptableOrUnknown(data['target_id']!, _targetIdMeta),
      );
    } else if (isInserting) {
      context.missing(_targetIdMeta);
    }
    if (data.containsKey('include')) {
      context.handle(
        _includeMeta,
        include.isAcceptableOrUnknown(data['include']!, _includeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProjectLocation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProjectLocation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      orgId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}org_id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      dirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}dirty'],
      )!,
      retired: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}retired'],
      )!,
      projectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_id'],
      )!,
      level: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}level'],
      )!,
      targetId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_id'],
      )!,
      include: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}include'],
      )!,
    );
  }

  @override
  $ProjectLocationsTable createAlias(String alias) {
    return $ProjectLocationsTable(attachedDatabase, alias);
  }
}

class ProjectLocation extends DataClass implements Insertable<ProjectLocation> {
  final String id;
  final String orgId;
  final DateTime updatedAt;
  final String? deviceId;
  final bool dirty;
  final bool retired;
  final String projectId;
  final String level;
  final String targetId;
  final bool include;
  const ProjectLocation({
    required this.id,
    required this.orgId,
    required this.updatedAt,
    this.deviceId,
    required this.dirty,
    required this.retired,
    required this.projectId,
    required this.level,
    required this.targetId,
    required this.include,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['org_id'] = Variable<String>(orgId);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['dirty'] = Variable<bool>(dirty);
    map['retired'] = Variable<bool>(retired);
    map['project_id'] = Variable<String>(projectId);
    map['level'] = Variable<String>(level);
    map['target_id'] = Variable<String>(targetId);
    map['include'] = Variable<bool>(include);
    return map;
  }

  ProjectLocationsCompanion toCompanion(bool nullToAbsent) {
    return ProjectLocationsCompanion(
      id: Value(id),
      orgId: Value(orgId),
      updatedAt: Value(updatedAt),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      dirty: Value(dirty),
      retired: Value(retired),
      projectId: Value(projectId),
      level: Value(level),
      targetId: Value(targetId),
      include: Value(include),
    );
  }

  factory ProjectLocation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProjectLocation(
      id: serializer.fromJson<String>(json['id']),
      orgId: serializer.fromJson<String>(json['orgId']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      dirty: serializer.fromJson<bool>(json['dirty']),
      retired: serializer.fromJson<bool>(json['retired']),
      projectId: serializer.fromJson<String>(json['projectId']),
      level: serializer.fromJson<String>(json['level']),
      targetId: serializer.fromJson<String>(json['targetId']),
      include: serializer.fromJson<bool>(json['include']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'orgId': serializer.toJson<String>(orgId),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deviceId': serializer.toJson<String?>(deviceId),
      'dirty': serializer.toJson<bool>(dirty),
      'retired': serializer.toJson<bool>(retired),
      'projectId': serializer.toJson<String>(projectId),
      'level': serializer.toJson<String>(level),
      'targetId': serializer.toJson<String>(targetId),
      'include': serializer.toJson<bool>(include),
    };
  }

  ProjectLocation copyWith({
    String? id,
    String? orgId,
    DateTime? updatedAt,
    Value<String?> deviceId = const Value.absent(),
    bool? dirty,
    bool? retired,
    String? projectId,
    String? level,
    String? targetId,
    bool? include,
  }) => ProjectLocation(
    id: id ?? this.id,
    orgId: orgId ?? this.orgId,
    updatedAt: updatedAt ?? this.updatedAt,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    dirty: dirty ?? this.dirty,
    retired: retired ?? this.retired,
    projectId: projectId ?? this.projectId,
    level: level ?? this.level,
    targetId: targetId ?? this.targetId,
    include: include ?? this.include,
  );
  ProjectLocation copyWithCompanion(ProjectLocationsCompanion data) {
    return ProjectLocation(
      id: data.id.present ? data.id.value : this.id,
      orgId: data.orgId.present ? data.orgId.value : this.orgId,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      dirty: data.dirty.present ? data.dirty.value : this.dirty,
      retired: data.retired.present ? data.retired.value : this.retired,
      projectId: data.projectId.present ? data.projectId.value : this.projectId,
      level: data.level.present ? data.level.value : this.level,
      targetId: data.targetId.present ? data.targetId.value : this.targetId,
      include: data.include.present ? data.include.value : this.include,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProjectLocation(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('projectId: $projectId, ')
          ..write('level: $level, ')
          ..write('targetId: $targetId, ')
          ..write('include: $include')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    projectId,
    level,
    targetId,
    include,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProjectLocation &&
          other.id == this.id &&
          other.orgId == this.orgId &&
          other.updatedAt == this.updatedAt &&
          other.deviceId == this.deviceId &&
          other.dirty == this.dirty &&
          other.retired == this.retired &&
          other.projectId == this.projectId &&
          other.level == this.level &&
          other.targetId == this.targetId &&
          other.include == this.include);
}

class ProjectLocationsCompanion extends UpdateCompanion<ProjectLocation> {
  final Value<String> id;
  final Value<String> orgId;
  final Value<DateTime> updatedAt;
  final Value<String?> deviceId;
  final Value<bool> dirty;
  final Value<bool> retired;
  final Value<String> projectId;
  final Value<String> level;
  final Value<String> targetId;
  final Value<bool> include;
  final Value<int> rowid;
  const ProjectLocationsCompanion({
    this.id = const Value.absent(),
    this.orgId = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    this.projectId = const Value.absent(),
    this.level = const Value.absent(),
    this.targetId = const Value.absent(),
    this.include = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProjectLocationsCompanion.insert({
    required String id,
    required String orgId,
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    required String projectId,
    required String level,
    required String targetId,
    this.include = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       orgId = Value(orgId),
       projectId = Value(projectId),
       level = Value(level),
       targetId = Value(targetId);
  static Insertable<ProjectLocation> custom({
    Expression<String>? id,
    Expression<String>? orgId,
    Expression<DateTime>? updatedAt,
    Expression<String>? deviceId,
    Expression<bool>? dirty,
    Expression<bool>? retired,
    Expression<String>? projectId,
    Expression<String>? level,
    Expression<String>? targetId,
    Expression<bool>? include,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orgId != null) 'org_id': orgId,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (dirty != null) 'dirty': dirty,
      if (retired != null) 'retired': retired,
      if (projectId != null) 'project_id': projectId,
      if (level != null) 'level': level,
      if (targetId != null) 'target_id': targetId,
      if (include != null) 'include': include,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProjectLocationsCompanion copyWith({
    Value<String>? id,
    Value<String>? orgId,
    Value<DateTime>? updatedAt,
    Value<String?>? deviceId,
    Value<bool>? dirty,
    Value<bool>? retired,
    Value<String>? projectId,
    Value<String>? level,
    Value<String>? targetId,
    Value<bool>? include,
    Value<int>? rowid,
  }) {
    return ProjectLocationsCompanion(
      id: id ?? this.id,
      orgId: orgId ?? this.orgId,
      updatedAt: updatedAt ?? this.updatedAt,
      deviceId: deviceId ?? this.deviceId,
      dirty: dirty ?? this.dirty,
      retired: retired ?? this.retired,
      projectId: projectId ?? this.projectId,
      level: level ?? this.level,
      targetId: targetId ?? this.targetId,
      include: include ?? this.include,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (orgId.present) {
      map['org_id'] = Variable<String>(orgId.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (dirty.present) {
      map['dirty'] = Variable<bool>(dirty.value);
    }
    if (retired.present) {
      map['retired'] = Variable<bool>(retired.value);
    }
    if (projectId.present) {
      map['project_id'] = Variable<String>(projectId.value);
    }
    if (level.present) {
      map['level'] = Variable<String>(level.value);
    }
    if (targetId.present) {
      map['target_id'] = Variable<String>(targetId.value);
    }
    if (include.present) {
      map['include'] = Variable<bool>(include.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProjectLocationsCompanion(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('projectId: $projectId, ')
          ..write('level: $level, ')
          ..write('targetId: $targetId, ')
          ..write('include: $include, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProjectComponentsTable extends ProjectComponents
    with TableInfo<$ProjectComponentsTable, ProjectComponent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProjectComponentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orgIdMeta = const VerificationMeta('orgId');
  @override
  late final GeneratedColumn<String> orgId = GeneratedColumn<String>(
    'org_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dirtyMeta = const VerificationMeta('dirty');
  @override
  late final GeneratedColumn<bool> dirty = GeneratedColumn<bool>(
    'dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _retiredMeta = const VerificationMeta(
    'retired',
  );
  @override
  late final GeneratedColumn<bool> retired = GeneratedColumn<bool>(
    'retired',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("retired" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _projectIdMeta = const VerificationMeta(
    'projectId',
  );
  @override
  late final GeneratedColumn<String> projectId = GeneratedColumn<String>(
    'project_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES survey_projects (id)',
    ),
  );
  static const VerificationMeta _templateKeyMeta = const VerificationMeta(
    'templateKey',
  );
  @override
  late final GeneratedColumn<String> templateKey = GeneratedColumn<String>(
    'template_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemKeyMeta = const VerificationMeta(
    'itemKey',
  );
  @override
  late final GeneratedColumn<String> itemKey = GeneratedColumn<String>(
    'item_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _requiredFlagMeta = const VerificationMeta(
    'requiredFlag',
  );
  @override
  late final GeneratedColumn<bool> requiredFlag = GeneratedColumn<bool>(
    'required_flag',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("required_flag" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _visibleRolesMeta = const VerificationMeta(
    'visibleRoles',
  );
  @override
  late final GeneratedColumn<String> visibleRoles = GeneratedColumn<String>(
    'visible_roles',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    projectId,
    templateKey,
    itemKey,
    requiredFlag,
    visibleRoles,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'project_components';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProjectComponent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('org_id')) {
      context.handle(
        _orgIdMeta,
        orgId.isAcceptableOrUnknown(data['org_id']!, _orgIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orgIdMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('dirty')) {
      context.handle(
        _dirtyMeta,
        dirty.isAcceptableOrUnknown(data['dirty']!, _dirtyMeta),
      );
    }
    if (data.containsKey('retired')) {
      context.handle(
        _retiredMeta,
        retired.isAcceptableOrUnknown(data['retired']!, _retiredMeta),
      );
    }
    if (data.containsKey('project_id')) {
      context.handle(
        _projectIdMeta,
        projectId.isAcceptableOrUnknown(data['project_id']!, _projectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_projectIdMeta);
    }
    if (data.containsKey('template_key')) {
      context.handle(
        _templateKeyMeta,
        templateKey.isAcceptableOrUnknown(
          data['template_key']!,
          _templateKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_templateKeyMeta);
    }
    if (data.containsKey('item_key')) {
      context.handle(
        _itemKeyMeta,
        itemKey.isAcceptableOrUnknown(data['item_key']!, _itemKeyMeta),
      );
    }
    if (data.containsKey('required_flag')) {
      context.handle(
        _requiredFlagMeta,
        requiredFlag.isAcceptableOrUnknown(
          data['required_flag']!,
          _requiredFlagMeta,
        ),
      );
    }
    if (data.containsKey('visible_roles')) {
      context.handle(
        _visibleRolesMeta,
        visibleRoles.isAcceptableOrUnknown(
          data['visible_roles']!,
          _visibleRolesMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProjectComponent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProjectComponent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      orgId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}org_id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      dirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}dirty'],
      )!,
      retired: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}retired'],
      )!,
      projectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_id'],
      )!,
      templateKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}template_key'],
      )!,
      itemKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_key'],
      ),
      requiredFlag: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}required_flag'],
      )!,
      visibleRoles: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}visible_roles'],
      ),
    );
  }

  @override
  $ProjectComponentsTable createAlias(String alias) {
    return $ProjectComponentsTable(attachedDatabase, alias);
  }
}

class ProjectComponent extends DataClass
    implements Insertable<ProjectComponent> {
  final String id;
  final String orgId;
  final DateTime updatedAt;
  final String? deviceId;
  final bool dirty;
  final bool retired;
  final String projectId;
  final String templateKey;
  final String? itemKey;
  final bool requiredFlag;

  /// Comma-separated role codes that see this component; null = everyone.
  final String? visibleRoles;
  const ProjectComponent({
    required this.id,
    required this.orgId,
    required this.updatedAt,
    this.deviceId,
    required this.dirty,
    required this.retired,
    required this.projectId,
    required this.templateKey,
    this.itemKey,
    required this.requiredFlag,
    this.visibleRoles,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['org_id'] = Variable<String>(orgId);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['dirty'] = Variable<bool>(dirty);
    map['retired'] = Variable<bool>(retired);
    map['project_id'] = Variable<String>(projectId);
    map['template_key'] = Variable<String>(templateKey);
    if (!nullToAbsent || itemKey != null) {
      map['item_key'] = Variable<String>(itemKey);
    }
    map['required_flag'] = Variable<bool>(requiredFlag);
    if (!nullToAbsent || visibleRoles != null) {
      map['visible_roles'] = Variable<String>(visibleRoles);
    }
    return map;
  }

  ProjectComponentsCompanion toCompanion(bool nullToAbsent) {
    return ProjectComponentsCompanion(
      id: Value(id),
      orgId: Value(orgId),
      updatedAt: Value(updatedAt),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      dirty: Value(dirty),
      retired: Value(retired),
      projectId: Value(projectId),
      templateKey: Value(templateKey),
      itemKey: itemKey == null && nullToAbsent
          ? const Value.absent()
          : Value(itemKey),
      requiredFlag: Value(requiredFlag),
      visibleRoles: visibleRoles == null && nullToAbsent
          ? const Value.absent()
          : Value(visibleRoles),
    );
  }

  factory ProjectComponent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProjectComponent(
      id: serializer.fromJson<String>(json['id']),
      orgId: serializer.fromJson<String>(json['orgId']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      dirty: serializer.fromJson<bool>(json['dirty']),
      retired: serializer.fromJson<bool>(json['retired']),
      projectId: serializer.fromJson<String>(json['projectId']),
      templateKey: serializer.fromJson<String>(json['templateKey']),
      itemKey: serializer.fromJson<String?>(json['itemKey']),
      requiredFlag: serializer.fromJson<bool>(json['requiredFlag']),
      visibleRoles: serializer.fromJson<String?>(json['visibleRoles']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'orgId': serializer.toJson<String>(orgId),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deviceId': serializer.toJson<String?>(deviceId),
      'dirty': serializer.toJson<bool>(dirty),
      'retired': serializer.toJson<bool>(retired),
      'projectId': serializer.toJson<String>(projectId),
      'templateKey': serializer.toJson<String>(templateKey),
      'itemKey': serializer.toJson<String?>(itemKey),
      'requiredFlag': serializer.toJson<bool>(requiredFlag),
      'visibleRoles': serializer.toJson<String?>(visibleRoles),
    };
  }

  ProjectComponent copyWith({
    String? id,
    String? orgId,
    DateTime? updatedAt,
    Value<String?> deviceId = const Value.absent(),
    bool? dirty,
    bool? retired,
    String? projectId,
    String? templateKey,
    Value<String?> itemKey = const Value.absent(),
    bool? requiredFlag,
    Value<String?> visibleRoles = const Value.absent(),
  }) => ProjectComponent(
    id: id ?? this.id,
    orgId: orgId ?? this.orgId,
    updatedAt: updatedAt ?? this.updatedAt,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    dirty: dirty ?? this.dirty,
    retired: retired ?? this.retired,
    projectId: projectId ?? this.projectId,
    templateKey: templateKey ?? this.templateKey,
    itemKey: itemKey.present ? itemKey.value : this.itemKey,
    requiredFlag: requiredFlag ?? this.requiredFlag,
    visibleRoles: visibleRoles.present ? visibleRoles.value : this.visibleRoles,
  );
  ProjectComponent copyWithCompanion(ProjectComponentsCompanion data) {
    return ProjectComponent(
      id: data.id.present ? data.id.value : this.id,
      orgId: data.orgId.present ? data.orgId.value : this.orgId,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      dirty: data.dirty.present ? data.dirty.value : this.dirty,
      retired: data.retired.present ? data.retired.value : this.retired,
      projectId: data.projectId.present ? data.projectId.value : this.projectId,
      templateKey: data.templateKey.present
          ? data.templateKey.value
          : this.templateKey,
      itemKey: data.itemKey.present ? data.itemKey.value : this.itemKey,
      requiredFlag: data.requiredFlag.present
          ? data.requiredFlag.value
          : this.requiredFlag,
      visibleRoles: data.visibleRoles.present
          ? data.visibleRoles.value
          : this.visibleRoles,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProjectComponent(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('projectId: $projectId, ')
          ..write('templateKey: $templateKey, ')
          ..write('itemKey: $itemKey, ')
          ..write('requiredFlag: $requiredFlag, ')
          ..write('visibleRoles: $visibleRoles')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    projectId,
    templateKey,
    itemKey,
    requiredFlag,
    visibleRoles,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProjectComponent &&
          other.id == this.id &&
          other.orgId == this.orgId &&
          other.updatedAt == this.updatedAt &&
          other.deviceId == this.deviceId &&
          other.dirty == this.dirty &&
          other.retired == this.retired &&
          other.projectId == this.projectId &&
          other.templateKey == this.templateKey &&
          other.itemKey == this.itemKey &&
          other.requiredFlag == this.requiredFlag &&
          other.visibleRoles == this.visibleRoles);
}

class ProjectComponentsCompanion extends UpdateCompanion<ProjectComponent> {
  final Value<String> id;
  final Value<String> orgId;
  final Value<DateTime> updatedAt;
  final Value<String?> deviceId;
  final Value<bool> dirty;
  final Value<bool> retired;
  final Value<String> projectId;
  final Value<String> templateKey;
  final Value<String?> itemKey;
  final Value<bool> requiredFlag;
  final Value<String?> visibleRoles;
  final Value<int> rowid;
  const ProjectComponentsCompanion({
    this.id = const Value.absent(),
    this.orgId = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    this.projectId = const Value.absent(),
    this.templateKey = const Value.absent(),
    this.itemKey = const Value.absent(),
    this.requiredFlag = const Value.absent(),
    this.visibleRoles = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProjectComponentsCompanion.insert({
    required String id,
    required String orgId,
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    required String projectId,
    required String templateKey,
    this.itemKey = const Value.absent(),
    this.requiredFlag = const Value.absent(),
    this.visibleRoles = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       orgId = Value(orgId),
       projectId = Value(projectId),
       templateKey = Value(templateKey);
  static Insertable<ProjectComponent> custom({
    Expression<String>? id,
    Expression<String>? orgId,
    Expression<DateTime>? updatedAt,
    Expression<String>? deviceId,
    Expression<bool>? dirty,
    Expression<bool>? retired,
    Expression<String>? projectId,
    Expression<String>? templateKey,
    Expression<String>? itemKey,
    Expression<bool>? requiredFlag,
    Expression<String>? visibleRoles,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orgId != null) 'org_id': orgId,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (dirty != null) 'dirty': dirty,
      if (retired != null) 'retired': retired,
      if (projectId != null) 'project_id': projectId,
      if (templateKey != null) 'template_key': templateKey,
      if (itemKey != null) 'item_key': itemKey,
      if (requiredFlag != null) 'required_flag': requiredFlag,
      if (visibleRoles != null) 'visible_roles': visibleRoles,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProjectComponentsCompanion copyWith({
    Value<String>? id,
    Value<String>? orgId,
    Value<DateTime>? updatedAt,
    Value<String?>? deviceId,
    Value<bool>? dirty,
    Value<bool>? retired,
    Value<String>? projectId,
    Value<String>? templateKey,
    Value<String?>? itemKey,
    Value<bool>? requiredFlag,
    Value<String?>? visibleRoles,
    Value<int>? rowid,
  }) {
    return ProjectComponentsCompanion(
      id: id ?? this.id,
      orgId: orgId ?? this.orgId,
      updatedAt: updatedAt ?? this.updatedAt,
      deviceId: deviceId ?? this.deviceId,
      dirty: dirty ?? this.dirty,
      retired: retired ?? this.retired,
      projectId: projectId ?? this.projectId,
      templateKey: templateKey ?? this.templateKey,
      itemKey: itemKey ?? this.itemKey,
      requiredFlag: requiredFlag ?? this.requiredFlag,
      visibleRoles: visibleRoles ?? this.visibleRoles,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (orgId.present) {
      map['org_id'] = Variable<String>(orgId.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (dirty.present) {
      map['dirty'] = Variable<bool>(dirty.value);
    }
    if (retired.present) {
      map['retired'] = Variable<bool>(retired.value);
    }
    if (projectId.present) {
      map['project_id'] = Variable<String>(projectId.value);
    }
    if (templateKey.present) {
      map['template_key'] = Variable<String>(templateKey.value);
    }
    if (itemKey.present) {
      map['item_key'] = Variable<String>(itemKey.value);
    }
    if (requiredFlag.present) {
      map['required_flag'] = Variable<bool>(requiredFlag.value);
    }
    if (visibleRoles.present) {
      map['visible_roles'] = Variable<String>(visibleRoles.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProjectComponentsCompanion(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('projectId: $projectId, ')
          ..write('templateKey: $templateKey, ')
          ..write('itemKey: $itemKey, ')
          ..write('requiredFlag: $requiredFlag, ')
          ..write('visibleRoles: $visibleRoles, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProjectPlansTable extends ProjectPlans
    with TableInfo<$ProjectPlansTable, ProjectPlan> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProjectPlansTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orgIdMeta = const VerificationMeta('orgId');
  @override
  late final GeneratedColumn<String> orgId = GeneratedColumn<String>(
    'org_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dirtyMeta = const VerificationMeta('dirty');
  @override
  late final GeneratedColumn<bool> dirty = GeneratedColumn<bool>(
    'dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _retiredMeta = const VerificationMeta(
    'retired',
  );
  @override
  late final GeneratedColumn<bool> retired = GeneratedColumn<bool>(
    'retired',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("retired" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _projectIdMeta = const VerificationMeta(
    'projectId',
  );
  @override
  late final GeneratedColumn<String> projectId = GeneratedColumn<String>(
    'project_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES survey_projects (id)',
    ),
  );
  static const VerificationMeta _floorPlanIdMeta = const VerificationMeta(
    'floorPlanId',
  );
  @override
  late final GeneratedColumn<String> floorPlanId = GeneratedColumn<String>(
    'floor_plan_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES floor_plans (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    projectId,
    floorPlanId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'project_plans';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProjectPlan> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('org_id')) {
      context.handle(
        _orgIdMeta,
        orgId.isAcceptableOrUnknown(data['org_id']!, _orgIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orgIdMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('dirty')) {
      context.handle(
        _dirtyMeta,
        dirty.isAcceptableOrUnknown(data['dirty']!, _dirtyMeta),
      );
    }
    if (data.containsKey('retired')) {
      context.handle(
        _retiredMeta,
        retired.isAcceptableOrUnknown(data['retired']!, _retiredMeta),
      );
    }
    if (data.containsKey('project_id')) {
      context.handle(
        _projectIdMeta,
        projectId.isAcceptableOrUnknown(data['project_id']!, _projectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_projectIdMeta);
    }
    if (data.containsKey('floor_plan_id')) {
      context.handle(
        _floorPlanIdMeta,
        floorPlanId.isAcceptableOrUnknown(
          data['floor_plan_id']!,
          _floorPlanIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_floorPlanIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProjectPlan map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProjectPlan(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      orgId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}org_id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      dirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}dirty'],
      )!,
      retired: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}retired'],
      )!,
      projectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_id'],
      )!,
      floorPlanId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}floor_plan_id'],
      )!,
    );
  }

  @override
  $ProjectPlansTable createAlias(String alias) {
    return $ProjectPlansTable(attachedDatabase, alias);
  }
}

class ProjectPlan extends DataClass implements Insertable<ProjectPlan> {
  final String id;
  final String orgId;
  final DateTime updatedAt;
  final String? deviceId;
  final bool dirty;
  final bool retired;
  final String projectId;
  final String floorPlanId;
  const ProjectPlan({
    required this.id,
    required this.orgId,
    required this.updatedAt,
    this.deviceId,
    required this.dirty,
    required this.retired,
    required this.projectId,
    required this.floorPlanId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['org_id'] = Variable<String>(orgId);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['dirty'] = Variable<bool>(dirty);
    map['retired'] = Variable<bool>(retired);
    map['project_id'] = Variable<String>(projectId);
    map['floor_plan_id'] = Variable<String>(floorPlanId);
    return map;
  }

  ProjectPlansCompanion toCompanion(bool nullToAbsent) {
    return ProjectPlansCompanion(
      id: Value(id),
      orgId: Value(orgId),
      updatedAt: Value(updatedAt),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      dirty: Value(dirty),
      retired: Value(retired),
      projectId: Value(projectId),
      floorPlanId: Value(floorPlanId),
    );
  }

  factory ProjectPlan.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProjectPlan(
      id: serializer.fromJson<String>(json['id']),
      orgId: serializer.fromJson<String>(json['orgId']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      dirty: serializer.fromJson<bool>(json['dirty']),
      retired: serializer.fromJson<bool>(json['retired']),
      projectId: serializer.fromJson<String>(json['projectId']),
      floorPlanId: serializer.fromJson<String>(json['floorPlanId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'orgId': serializer.toJson<String>(orgId),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deviceId': serializer.toJson<String?>(deviceId),
      'dirty': serializer.toJson<bool>(dirty),
      'retired': serializer.toJson<bool>(retired),
      'projectId': serializer.toJson<String>(projectId),
      'floorPlanId': serializer.toJson<String>(floorPlanId),
    };
  }

  ProjectPlan copyWith({
    String? id,
    String? orgId,
    DateTime? updatedAt,
    Value<String?> deviceId = const Value.absent(),
    bool? dirty,
    bool? retired,
    String? projectId,
    String? floorPlanId,
  }) => ProjectPlan(
    id: id ?? this.id,
    orgId: orgId ?? this.orgId,
    updatedAt: updatedAt ?? this.updatedAt,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    dirty: dirty ?? this.dirty,
    retired: retired ?? this.retired,
    projectId: projectId ?? this.projectId,
    floorPlanId: floorPlanId ?? this.floorPlanId,
  );
  ProjectPlan copyWithCompanion(ProjectPlansCompanion data) {
    return ProjectPlan(
      id: data.id.present ? data.id.value : this.id,
      orgId: data.orgId.present ? data.orgId.value : this.orgId,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      dirty: data.dirty.present ? data.dirty.value : this.dirty,
      retired: data.retired.present ? data.retired.value : this.retired,
      projectId: data.projectId.present ? data.projectId.value : this.projectId,
      floorPlanId: data.floorPlanId.present
          ? data.floorPlanId.value
          : this.floorPlanId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProjectPlan(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('projectId: $projectId, ')
          ..write('floorPlanId: $floorPlanId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    projectId,
    floorPlanId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProjectPlan &&
          other.id == this.id &&
          other.orgId == this.orgId &&
          other.updatedAt == this.updatedAt &&
          other.deviceId == this.deviceId &&
          other.dirty == this.dirty &&
          other.retired == this.retired &&
          other.projectId == this.projectId &&
          other.floorPlanId == this.floorPlanId);
}

class ProjectPlansCompanion extends UpdateCompanion<ProjectPlan> {
  final Value<String> id;
  final Value<String> orgId;
  final Value<DateTime> updatedAt;
  final Value<String?> deviceId;
  final Value<bool> dirty;
  final Value<bool> retired;
  final Value<String> projectId;
  final Value<String> floorPlanId;
  final Value<int> rowid;
  const ProjectPlansCompanion({
    this.id = const Value.absent(),
    this.orgId = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    this.projectId = const Value.absent(),
    this.floorPlanId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProjectPlansCompanion.insert({
    required String id,
    required String orgId,
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    required String projectId,
    required String floorPlanId,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       orgId = Value(orgId),
       projectId = Value(projectId),
       floorPlanId = Value(floorPlanId);
  static Insertable<ProjectPlan> custom({
    Expression<String>? id,
    Expression<String>? orgId,
    Expression<DateTime>? updatedAt,
    Expression<String>? deviceId,
    Expression<bool>? dirty,
    Expression<bool>? retired,
    Expression<String>? projectId,
    Expression<String>? floorPlanId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orgId != null) 'org_id': orgId,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (dirty != null) 'dirty': dirty,
      if (retired != null) 'retired': retired,
      if (projectId != null) 'project_id': projectId,
      if (floorPlanId != null) 'floor_plan_id': floorPlanId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProjectPlansCompanion copyWith({
    Value<String>? id,
    Value<String>? orgId,
    Value<DateTime>? updatedAt,
    Value<String?>? deviceId,
    Value<bool>? dirty,
    Value<bool>? retired,
    Value<String>? projectId,
    Value<String>? floorPlanId,
    Value<int>? rowid,
  }) {
    return ProjectPlansCompanion(
      id: id ?? this.id,
      orgId: orgId ?? this.orgId,
      updatedAt: updatedAt ?? this.updatedAt,
      deviceId: deviceId ?? this.deviceId,
      dirty: dirty ?? this.dirty,
      retired: retired ?? this.retired,
      projectId: projectId ?? this.projectId,
      floorPlanId: floorPlanId ?? this.floorPlanId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (orgId.present) {
      map['org_id'] = Variable<String>(orgId.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (dirty.present) {
      map['dirty'] = Variable<bool>(dirty.value);
    }
    if (retired.present) {
      map['retired'] = Variable<bool>(retired.value);
    }
    if (projectId.present) {
      map['project_id'] = Variable<String>(projectId.value);
    }
    if (floorPlanId.present) {
      map['floor_plan_id'] = Variable<String>(floorPlanId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProjectPlansCompanion(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('projectId: $projectId, ')
          ..write('floorPlanId: $floorPlanId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProjectMembersTable extends ProjectMembers
    with TableInfo<$ProjectMembersTable, ProjectMember> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProjectMembersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orgIdMeta = const VerificationMeta('orgId');
  @override
  late final GeneratedColumn<String> orgId = GeneratedColumn<String>(
    'org_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dirtyMeta = const VerificationMeta('dirty');
  @override
  late final GeneratedColumn<bool> dirty = GeneratedColumn<bool>(
    'dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _retiredMeta = const VerificationMeta(
    'retired',
  );
  @override
  late final GeneratedColumn<bool> retired = GeneratedColumn<bool>(
    'retired',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("retired" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _projectIdMeta = const VerificationMeta(
    'projectId',
  );
  @override
  late final GeneratedColumn<String> projectId = GeneratedColumn<String>(
    'project_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES survey_projects (id)',
    ),
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _projectRoleMeta = const VerificationMeta(
    'projectRole',
  );
  @override
  late final GeneratedColumn<String> projectRole = GeneratedColumn<String>(
    'project_role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    projectId,
    email,
    userId,
    projectRole,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'project_members';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProjectMember> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('org_id')) {
      context.handle(
        _orgIdMeta,
        orgId.isAcceptableOrUnknown(data['org_id']!, _orgIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orgIdMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('dirty')) {
      context.handle(
        _dirtyMeta,
        dirty.isAcceptableOrUnknown(data['dirty']!, _dirtyMeta),
      );
    }
    if (data.containsKey('retired')) {
      context.handle(
        _retiredMeta,
        retired.isAcceptableOrUnknown(data['retired']!, _retiredMeta),
      );
    }
    if (data.containsKey('project_id')) {
      context.handle(
        _projectIdMeta,
        projectId.isAcceptableOrUnknown(data['project_id']!, _projectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_projectIdMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    } else if (isInserting) {
      context.missing(_emailMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    }
    if (data.containsKey('project_role')) {
      context.handle(
        _projectRoleMeta,
        projectRole.isAcceptableOrUnknown(
          data['project_role']!,
          _projectRoleMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_projectRoleMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProjectMember map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProjectMember(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      orgId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}org_id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      dirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}dirty'],
      )!,
      retired: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}retired'],
      )!,
      projectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_id'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      ),
      projectRole: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_role'],
      )!,
    );
  }

  @override
  $ProjectMembersTable createAlias(String alias) {
    return $ProjectMembersTable(attachedDatabase, alias);
  }
}

class ProjectMember extends DataClass implements Insertable<ProjectMember> {
  final String id;
  final String orgId;
  final DateTime updatedAt;
  final String? deviceId;
  final bool dirty;
  final bool retired;
  final String projectId;
  final String email;
  final String? userId;
  final String projectRole;
  const ProjectMember({
    required this.id,
    required this.orgId,
    required this.updatedAt,
    this.deviceId,
    required this.dirty,
    required this.retired,
    required this.projectId,
    required this.email,
    this.userId,
    required this.projectRole,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['org_id'] = Variable<String>(orgId);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['dirty'] = Variable<bool>(dirty);
    map['retired'] = Variable<bool>(retired);
    map['project_id'] = Variable<String>(projectId);
    map['email'] = Variable<String>(email);
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<String>(userId);
    }
    map['project_role'] = Variable<String>(projectRole);
    return map;
  }

  ProjectMembersCompanion toCompanion(bool nullToAbsent) {
    return ProjectMembersCompanion(
      id: Value(id),
      orgId: Value(orgId),
      updatedAt: Value(updatedAt),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      dirty: Value(dirty),
      retired: Value(retired),
      projectId: Value(projectId),
      email: Value(email),
      userId: userId == null && nullToAbsent
          ? const Value.absent()
          : Value(userId),
      projectRole: Value(projectRole),
    );
  }

  factory ProjectMember.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProjectMember(
      id: serializer.fromJson<String>(json['id']),
      orgId: serializer.fromJson<String>(json['orgId']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      dirty: serializer.fromJson<bool>(json['dirty']),
      retired: serializer.fromJson<bool>(json['retired']),
      projectId: serializer.fromJson<String>(json['projectId']),
      email: serializer.fromJson<String>(json['email']),
      userId: serializer.fromJson<String?>(json['userId']),
      projectRole: serializer.fromJson<String>(json['projectRole']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'orgId': serializer.toJson<String>(orgId),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deviceId': serializer.toJson<String?>(deviceId),
      'dirty': serializer.toJson<bool>(dirty),
      'retired': serializer.toJson<bool>(retired),
      'projectId': serializer.toJson<String>(projectId),
      'email': serializer.toJson<String>(email),
      'userId': serializer.toJson<String?>(userId),
      'projectRole': serializer.toJson<String>(projectRole),
    };
  }

  ProjectMember copyWith({
    String? id,
    String? orgId,
    DateTime? updatedAt,
    Value<String?> deviceId = const Value.absent(),
    bool? dirty,
    bool? retired,
    String? projectId,
    String? email,
    Value<String?> userId = const Value.absent(),
    String? projectRole,
  }) => ProjectMember(
    id: id ?? this.id,
    orgId: orgId ?? this.orgId,
    updatedAt: updatedAt ?? this.updatedAt,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    dirty: dirty ?? this.dirty,
    retired: retired ?? this.retired,
    projectId: projectId ?? this.projectId,
    email: email ?? this.email,
    userId: userId.present ? userId.value : this.userId,
    projectRole: projectRole ?? this.projectRole,
  );
  ProjectMember copyWithCompanion(ProjectMembersCompanion data) {
    return ProjectMember(
      id: data.id.present ? data.id.value : this.id,
      orgId: data.orgId.present ? data.orgId.value : this.orgId,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      dirty: data.dirty.present ? data.dirty.value : this.dirty,
      retired: data.retired.present ? data.retired.value : this.retired,
      projectId: data.projectId.present ? data.projectId.value : this.projectId,
      email: data.email.present ? data.email.value : this.email,
      userId: data.userId.present ? data.userId.value : this.userId,
      projectRole: data.projectRole.present
          ? data.projectRole.value
          : this.projectRole,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProjectMember(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('projectId: $projectId, ')
          ..write('email: $email, ')
          ..write('userId: $userId, ')
          ..write('projectRole: $projectRole')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    projectId,
    email,
    userId,
    projectRole,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProjectMember &&
          other.id == this.id &&
          other.orgId == this.orgId &&
          other.updatedAt == this.updatedAt &&
          other.deviceId == this.deviceId &&
          other.dirty == this.dirty &&
          other.retired == this.retired &&
          other.projectId == this.projectId &&
          other.email == this.email &&
          other.userId == this.userId &&
          other.projectRole == this.projectRole);
}

class ProjectMembersCompanion extends UpdateCompanion<ProjectMember> {
  final Value<String> id;
  final Value<String> orgId;
  final Value<DateTime> updatedAt;
  final Value<String?> deviceId;
  final Value<bool> dirty;
  final Value<bool> retired;
  final Value<String> projectId;
  final Value<String> email;
  final Value<String?> userId;
  final Value<String> projectRole;
  final Value<int> rowid;
  const ProjectMembersCompanion({
    this.id = const Value.absent(),
    this.orgId = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    this.projectId = const Value.absent(),
    this.email = const Value.absent(),
    this.userId = const Value.absent(),
    this.projectRole = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProjectMembersCompanion.insert({
    required String id,
    required String orgId,
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    required String projectId,
    required String email,
    this.userId = const Value.absent(),
    required String projectRole,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       orgId = Value(orgId),
       projectId = Value(projectId),
       email = Value(email),
       projectRole = Value(projectRole);
  static Insertable<ProjectMember> custom({
    Expression<String>? id,
    Expression<String>? orgId,
    Expression<DateTime>? updatedAt,
    Expression<String>? deviceId,
    Expression<bool>? dirty,
    Expression<bool>? retired,
    Expression<String>? projectId,
    Expression<String>? email,
    Expression<String>? userId,
    Expression<String>? projectRole,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orgId != null) 'org_id': orgId,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (dirty != null) 'dirty': dirty,
      if (retired != null) 'retired': retired,
      if (projectId != null) 'project_id': projectId,
      if (email != null) 'email': email,
      if (userId != null) 'user_id': userId,
      if (projectRole != null) 'project_role': projectRole,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProjectMembersCompanion copyWith({
    Value<String>? id,
    Value<String>? orgId,
    Value<DateTime>? updatedAt,
    Value<String?>? deviceId,
    Value<bool>? dirty,
    Value<bool>? retired,
    Value<String>? projectId,
    Value<String>? email,
    Value<String?>? userId,
    Value<String>? projectRole,
    Value<int>? rowid,
  }) {
    return ProjectMembersCompanion(
      id: id ?? this.id,
      orgId: orgId ?? this.orgId,
      updatedAt: updatedAt ?? this.updatedAt,
      deviceId: deviceId ?? this.deviceId,
      dirty: dirty ?? this.dirty,
      retired: retired ?? this.retired,
      projectId: projectId ?? this.projectId,
      email: email ?? this.email,
      userId: userId ?? this.userId,
      projectRole: projectRole ?? this.projectRole,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (orgId.present) {
      map['org_id'] = Variable<String>(orgId.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (dirty.present) {
      map['dirty'] = Variable<bool>(dirty.value);
    }
    if (retired.present) {
      map['retired'] = Variable<bool>(retired.value);
    }
    if (projectId.present) {
      map['project_id'] = Variable<String>(projectId.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (projectRole.present) {
      map['project_role'] = Variable<String>(projectRole.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProjectMembersCompanion(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('projectId: $projectId, ')
          ..write('email: $email, ')
          ..write('userId: $userId, ')
          ..write('projectRole: $projectRole, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RolePermissionsTable extends RolePermissions
    with TableInfo<$RolePermissionsTable, RolePermission> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RolePermissionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orgIdMeta = const VerificationMeta('orgId');
  @override
  late final GeneratedColumn<String> orgId = GeneratedColumn<String>(
    'org_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dirtyMeta = const VerificationMeta('dirty');
  @override
  late final GeneratedColumn<bool> dirty = GeneratedColumn<bool>(
    'dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _retiredMeta = const VerificationMeta(
    'retired',
  );
  @override
  late final GeneratedColumn<bool> retired = GeneratedColumn<bool>(
    'retired',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("retired" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _permissionMeta = const VerificationMeta(
    'permission',
  );
  @override
  late final GeneratedColumn<String> permission = GeneratedColumn<String>(
    'permission',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _grantedMeta = const VerificationMeta(
    'granted',
  );
  @override
  late final GeneratedColumn<bool> granted = GeneratedColumn<bool>(
    'granted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("granted" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    role,
    permission,
    granted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'role_permissions';
  @override
  VerificationContext validateIntegrity(
    Insertable<RolePermission> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('org_id')) {
      context.handle(
        _orgIdMeta,
        orgId.isAcceptableOrUnknown(data['org_id']!, _orgIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orgIdMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('dirty')) {
      context.handle(
        _dirtyMeta,
        dirty.isAcceptableOrUnknown(data['dirty']!, _dirtyMeta),
      );
    }
    if (data.containsKey('retired')) {
      context.handle(
        _retiredMeta,
        retired.isAcceptableOrUnknown(data['retired']!, _retiredMeta),
      );
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('permission')) {
      context.handle(
        _permissionMeta,
        permission.isAcceptableOrUnknown(data['permission']!, _permissionMeta),
      );
    } else if (isInserting) {
      context.missing(_permissionMeta);
    }
    if (data.containsKey('granted')) {
      context.handle(
        _grantedMeta,
        granted.isAcceptableOrUnknown(data['granted']!, _grantedMeta),
      );
    } else if (isInserting) {
      context.missing(_grantedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RolePermission map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RolePermission(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      orgId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}org_id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      dirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}dirty'],
      )!,
      retired: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}retired'],
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      permission: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}permission'],
      )!,
      granted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}granted'],
      )!,
    );
  }

  @override
  $RolePermissionsTable createAlias(String alias) {
    return $RolePermissionsTable(attachedDatabase, alias);
  }
}

class RolePermission extends DataClass implements Insertable<RolePermission> {
  final String id;
  final String orgId;
  final DateTime updatedAt;
  final String? deviceId;
  final bool dirty;
  final bool retired;
  final String role;
  final String permission;
  final bool granted;
  const RolePermission({
    required this.id,
    required this.orgId,
    required this.updatedAt,
    this.deviceId,
    required this.dirty,
    required this.retired,
    required this.role,
    required this.permission,
    required this.granted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['org_id'] = Variable<String>(orgId);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['dirty'] = Variable<bool>(dirty);
    map['retired'] = Variable<bool>(retired);
    map['role'] = Variable<String>(role);
    map['permission'] = Variable<String>(permission);
    map['granted'] = Variable<bool>(granted);
    return map;
  }

  RolePermissionsCompanion toCompanion(bool nullToAbsent) {
    return RolePermissionsCompanion(
      id: Value(id),
      orgId: Value(orgId),
      updatedAt: Value(updatedAt),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      dirty: Value(dirty),
      retired: Value(retired),
      role: Value(role),
      permission: Value(permission),
      granted: Value(granted),
    );
  }

  factory RolePermission.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RolePermission(
      id: serializer.fromJson<String>(json['id']),
      orgId: serializer.fromJson<String>(json['orgId']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      dirty: serializer.fromJson<bool>(json['dirty']),
      retired: serializer.fromJson<bool>(json['retired']),
      role: serializer.fromJson<String>(json['role']),
      permission: serializer.fromJson<String>(json['permission']),
      granted: serializer.fromJson<bool>(json['granted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'orgId': serializer.toJson<String>(orgId),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deviceId': serializer.toJson<String?>(deviceId),
      'dirty': serializer.toJson<bool>(dirty),
      'retired': serializer.toJson<bool>(retired),
      'role': serializer.toJson<String>(role),
      'permission': serializer.toJson<String>(permission),
      'granted': serializer.toJson<bool>(granted),
    };
  }

  RolePermission copyWith({
    String? id,
    String? orgId,
    DateTime? updatedAt,
    Value<String?> deviceId = const Value.absent(),
    bool? dirty,
    bool? retired,
    String? role,
    String? permission,
    bool? granted,
  }) => RolePermission(
    id: id ?? this.id,
    orgId: orgId ?? this.orgId,
    updatedAt: updatedAt ?? this.updatedAt,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    dirty: dirty ?? this.dirty,
    retired: retired ?? this.retired,
    role: role ?? this.role,
    permission: permission ?? this.permission,
    granted: granted ?? this.granted,
  );
  RolePermission copyWithCompanion(RolePermissionsCompanion data) {
    return RolePermission(
      id: data.id.present ? data.id.value : this.id,
      orgId: data.orgId.present ? data.orgId.value : this.orgId,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      dirty: data.dirty.present ? data.dirty.value : this.dirty,
      retired: data.retired.present ? data.retired.value : this.retired,
      role: data.role.present ? data.role.value : this.role,
      permission: data.permission.present
          ? data.permission.value
          : this.permission,
      granted: data.granted.present ? data.granted.value : this.granted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RolePermission(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('role: $role, ')
          ..write('permission: $permission, ')
          ..write('granted: $granted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    role,
    permission,
    granted,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RolePermission &&
          other.id == this.id &&
          other.orgId == this.orgId &&
          other.updatedAt == this.updatedAt &&
          other.deviceId == this.deviceId &&
          other.dirty == this.dirty &&
          other.retired == this.retired &&
          other.role == this.role &&
          other.permission == this.permission &&
          other.granted == this.granted);
}

class RolePermissionsCompanion extends UpdateCompanion<RolePermission> {
  final Value<String> id;
  final Value<String> orgId;
  final Value<DateTime> updatedAt;
  final Value<String?> deviceId;
  final Value<bool> dirty;
  final Value<bool> retired;
  final Value<String> role;
  final Value<String> permission;
  final Value<bool> granted;
  final Value<int> rowid;
  const RolePermissionsCompanion({
    this.id = const Value.absent(),
    this.orgId = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    this.role = const Value.absent(),
    this.permission = const Value.absent(),
    this.granted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RolePermissionsCompanion.insert({
    required String id,
    required String orgId,
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    required String role,
    required String permission,
    required bool granted,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       orgId = Value(orgId),
       role = Value(role),
       permission = Value(permission),
       granted = Value(granted);
  static Insertable<RolePermission> custom({
    Expression<String>? id,
    Expression<String>? orgId,
    Expression<DateTime>? updatedAt,
    Expression<String>? deviceId,
    Expression<bool>? dirty,
    Expression<bool>? retired,
    Expression<String>? role,
    Expression<String>? permission,
    Expression<bool>? granted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orgId != null) 'org_id': orgId,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (dirty != null) 'dirty': dirty,
      if (retired != null) 'retired': retired,
      if (role != null) 'role': role,
      if (permission != null) 'permission': permission,
      if (granted != null) 'granted': granted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RolePermissionsCompanion copyWith({
    Value<String>? id,
    Value<String>? orgId,
    Value<DateTime>? updatedAt,
    Value<String?>? deviceId,
    Value<bool>? dirty,
    Value<bool>? retired,
    Value<String>? role,
    Value<String>? permission,
    Value<bool>? granted,
    Value<int>? rowid,
  }) {
    return RolePermissionsCompanion(
      id: id ?? this.id,
      orgId: orgId ?? this.orgId,
      updatedAt: updatedAt ?? this.updatedAt,
      deviceId: deviceId ?? this.deviceId,
      dirty: dirty ?? this.dirty,
      retired: retired ?? this.retired,
      role: role ?? this.role,
      permission: permission ?? this.permission,
      granted: granted ?? this.granted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (orgId.present) {
      map['org_id'] = Variable<String>(orgId.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (dirty.present) {
      map['dirty'] = Variable<bool>(dirty.value);
    }
    if (retired.present) {
      map['retired'] = Variable<bool>(retired.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (permission.present) {
      map['permission'] = Variable<String>(permission.value);
    }
    if (granted.present) {
      map['granted'] = Variable<bool>(granted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RolePermissionsCompanion(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('role: $role, ')
          ..write('permission: $permission, ')
          ..write('granted: $granted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CustomRolesTable extends CustomRoles
    with TableInfo<$CustomRolesTable, CustomRole> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustomRolesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orgIdMeta = const VerificationMeta('orgId');
  @override
  late final GeneratedColumn<String> orgId = GeneratedColumn<String>(
    'org_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dirtyMeta = const VerificationMeta('dirty');
  @override
  late final GeneratedColumn<bool> dirty = GeneratedColumn<bool>(
    'dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _retiredMeta = const VerificationMeta(
    'retired',
  );
  @override
  late final GeneratedColumn<bool> retired = GeneratedColumn<bool>(
    'retired',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("retired" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _externalVendorMeta = const VerificationMeta(
    'externalVendor',
  );
  @override
  late final GeneratedColumn<bool> externalVendor = GeneratedColumn<bool>(
    'external_vendor',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("external_vendor" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _basedOnMeta = const VerificationMeta(
    'basedOn',
  );
  @override
  late final GeneratedColumn<String> basedOn = GeneratedColumn<String>(
    'based_on',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    code,
    label,
    description,
    externalVendor,
    basedOn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'custom_roles';
  @override
  VerificationContext validateIntegrity(
    Insertable<CustomRole> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('org_id')) {
      context.handle(
        _orgIdMeta,
        orgId.isAcceptableOrUnknown(data['org_id']!, _orgIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orgIdMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('dirty')) {
      context.handle(
        _dirtyMeta,
        dirty.isAcceptableOrUnknown(data['dirty']!, _dirtyMeta),
      );
    }
    if (data.containsKey('retired')) {
      context.handle(
        _retiredMeta,
        retired.isAcceptableOrUnknown(data['retired']!, _retiredMeta),
      );
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('external_vendor')) {
      context.handle(
        _externalVendorMeta,
        externalVendor.isAcceptableOrUnknown(
          data['external_vendor']!,
          _externalVendorMeta,
        ),
      );
    }
    if (data.containsKey('based_on')) {
      context.handle(
        _basedOnMeta,
        basedOn.isAcceptableOrUnknown(data['based_on']!, _basedOnMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CustomRole map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CustomRole(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      orgId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}org_id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      dirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}dirty'],
      )!,
      retired: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}retired'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      externalVendor: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}external_vendor'],
      )!,
      basedOn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}based_on'],
      ),
    );
  }

  @override
  $CustomRolesTable createAlias(String alias) {
    return $CustomRolesTable(attachedDatabase, alias);
  }
}

class CustomRole extends DataClass implements Insertable<CustomRole> {
  final String id;
  final String orgId;
  final DateTime updatedAt;
  final String? deviceId;
  final bool dirty;
  final bool retired;
  final String code;
  final String label;
  final String description;
  final bool externalVendor;
  final String? basedOn;
  const CustomRole({
    required this.id,
    required this.orgId,
    required this.updatedAt,
    this.deviceId,
    required this.dirty,
    required this.retired,
    required this.code,
    required this.label,
    required this.description,
    required this.externalVendor,
    this.basedOn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['org_id'] = Variable<String>(orgId);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['dirty'] = Variable<bool>(dirty);
    map['retired'] = Variable<bool>(retired);
    map['code'] = Variable<String>(code);
    map['label'] = Variable<String>(label);
    map['description'] = Variable<String>(description);
    map['external_vendor'] = Variable<bool>(externalVendor);
    if (!nullToAbsent || basedOn != null) {
      map['based_on'] = Variable<String>(basedOn);
    }
    return map;
  }

  CustomRolesCompanion toCompanion(bool nullToAbsent) {
    return CustomRolesCompanion(
      id: Value(id),
      orgId: Value(orgId),
      updatedAt: Value(updatedAt),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      dirty: Value(dirty),
      retired: Value(retired),
      code: Value(code),
      label: Value(label),
      description: Value(description),
      externalVendor: Value(externalVendor),
      basedOn: basedOn == null && nullToAbsent
          ? const Value.absent()
          : Value(basedOn),
    );
  }

  factory CustomRole.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CustomRole(
      id: serializer.fromJson<String>(json['id']),
      orgId: serializer.fromJson<String>(json['orgId']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      dirty: serializer.fromJson<bool>(json['dirty']),
      retired: serializer.fromJson<bool>(json['retired']),
      code: serializer.fromJson<String>(json['code']),
      label: serializer.fromJson<String>(json['label']),
      description: serializer.fromJson<String>(json['description']),
      externalVendor: serializer.fromJson<bool>(json['externalVendor']),
      basedOn: serializer.fromJson<String?>(json['basedOn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'orgId': serializer.toJson<String>(orgId),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deviceId': serializer.toJson<String?>(deviceId),
      'dirty': serializer.toJson<bool>(dirty),
      'retired': serializer.toJson<bool>(retired),
      'code': serializer.toJson<String>(code),
      'label': serializer.toJson<String>(label),
      'description': serializer.toJson<String>(description),
      'externalVendor': serializer.toJson<bool>(externalVendor),
      'basedOn': serializer.toJson<String?>(basedOn),
    };
  }

  CustomRole copyWith({
    String? id,
    String? orgId,
    DateTime? updatedAt,
    Value<String?> deviceId = const Value.absent(),
    bool? dirty,
    bool? retired,
    String? code,
    String? label,
    String? description,
    bool? externalVendor,
    Value<String?> basedOn = const Value.absent(),
  }) => CustomRole(
    id: id ?? this.id,
    orgId: orgId ?? this.orgId,
    updatedAt: updatedAt ?? this.updatedAt,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    dirty: dirty ?? this.dirty,
    retired: retired ?? this.retired,
    code: code ?? this.code,
    label: label ?? this.label,
    description: description ?? this.description,
    externalVendor: externalVendor ?? this.externalVendor,
    basedOn: basedOn.present ? basedOn.value : this.basedOn,
  );
  CustomRole copyWithCompanion(CustomRolesCompanion data) {
    return CustomRole(
      id: data.id.present ? data.id.value : this.id,
      orgId: data.orgId.present ? data.orgId.value : this.orgId,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      dirty: data.dirty.present ? data.dirty.value : this.dirty,
      retired: data.retired.present ? data.retired.value : this.retired,
      code: data.code.present ? data.code.value : this.code,
      label: data.label.present ? data.label.value : this.label,
      description: data.description.present
          ? data.description.value
          : this.description,
      externalVendor: data.externalVendor.present
          ? data.externalVendor.value
          : this.externalVendor,
      basedOn: data.basedOn.present ? data.basedOn.value : this.basedOn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CustomRole(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('code: $code, ')
          ..write('label: $label, ')
          ..write('description: $description, ')
          ..write('externalVendor: $externalVendor, ')
          ..write('basedOn: $basedOn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    orgId,
    updatedAt,
    deviceId,
    dirty,
    retired,
    code,
    label,
    description,
    externalVendor,
    basedOn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CustomRole &&
          other.id == this.id &&
          other.orgId == this.orgId &&
          other.updatedAt == this.updatedAt &&
          other.deviceId == this.deviceId &&
          other.dirty == this.dirty &&
          other.retired == this.retired &&
          other.code == this.code &&
          other.label == this.label &&
          other.description == this.description &&
          other.externalVendor == this.externalVendor &&
          other.basedOn == this.basedOn);
}

class CustomRolesCompanion extends UpdateCompanion<CustomRole> {
  final Value<String> id;
  final Value<String> orgId;
  final Value<DateTime> updatedAt;
  final Value<String?> deviceId;
  final Value<bool> dirty;
  final Value<bool> retired;
  final Value<String> code;
  final Value<String> label;
  final Value<String> description;
  final Value<bool> externalVendor;
  final Value<String?> basedOn;
  final Value<int> rowid;
  const CustomRolesCompanion({
    this.id = const Value.absent(),
    this.orgId = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    this.code = const Value.absent(),
    this.label = const Value.absent(),
    this.description = const Value.absent(),
    this.externalVendor = const Value.absent(),
    this.basedOn = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CustomRolesCompanion.insert({
    required String id,
    required String orgId,
    this.updatedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.dirty = const Value.absent(),
    this.retired = const Value.absent(),
    required String code,
    required String label,
    this.description = const Value.absent(),
    this.externalVendor = const Value.absent(),
    this.basedOn = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       orgId = Value(orgId),
       code = Value(code),
       label = Value(label);
  static Insertable<CustomRole> custom({
    Expression<String>? id,
    Expression<String>? orgId,
    Expression<DateTime>? updatedAt,
    Expression<String>? deviceId,
    Expression<bool>? dirty,
    Expression<bool>? retired,
    Expression<String>? code,
    Expression<String>? label,
    Expression<String>? description,
    Expression<bool>? externalVendor,
    Expression<String>? basedOn,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orgId != null) 'org_id': orgId,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (dirty != null) 'dirty': dirty,
      if (retired != null) 'retired': retired,
      if (code != null) 'code': code,
      if (label != null) 'label': label,
      if (description != null) 'description': description,
      if (externalVendor != null) 'external_vendor': externalVendor,
      if (basedOn != null) 'based_on': basedOn,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CustomRolesCompanion copyWith({
    Value<String>? id,
    Value<String>? orgId,
    Value<DateTime>? updatedAt,
    Value<String?>? deviceId,
    Value<bool>? dirty,
    Value<bool>? retired,
    Value<String>? code,
    Value<String>? label,
    Value<String>? description,
    Value<bool>? externalVendor,
    Value<String?>? basedOn,
    Value<int>? rowid,
  }) {
    return CustomRolesCompanion(
      id: id ?? this.id,
      orgId: orgId ?? this.orgId,
      updatedAt: updatedAt ?? this.updatedAt,
      deviceId: deviceId ?? this.deviceId,
      dirty: dirty ?? this.dirty,
      retired: retired ?? this.retired,
      code: code ?? this.code,
      label: label ?? this.label,
      description: description ?? this.description,
      externalVendor: externalVendor ?? this.externalVendor,
      basedOn: basedOn ?? this.basedOn,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (orgId.present) {
      map['org_id'] = Variable<String>(orgId.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (dirty.present) {
      map['dirty'] = Variable<bool>(dirty.value);
    }
    if (retired.present) {
      map['retired'] = Variable<bool>(retired.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (externalVendor.present) {
      map['external_vendor'] = Variable<bool>(externalVendor.value);
    }
    if (basedOn.present) {
      map['based_on'] = Variable<String>(basedOn.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CustomRolesCompanion(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('dirty: $dirty, ')
          ..write('retired: $retired, ')
          ..write('code: $code, ')
          ..write('label: $label, ')
          ..write('description: $description, ')
          ..write('externalVendor: $externalVendor, ')
          ..write('basedOn: $basedOn, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AuditEventsTable extends AuditEvents
    with TableInfo<$AuditEventsTable, AuditEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AuditEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orgIdMeta = const VerificationMeta('orgId');
  @override
  late final GeneratedColumn<String> orgId = GeneratedColumn<String>(
    'org_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityMeta = const VerificationMeta('entity');
  @override
  late final GeneratedColumn<String> entity = GeneratedColumn<String>(
    'entity',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityIdMeta = const VerificationMeta(
    'entityId',
  );
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
    'entity_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actionMeta = const VerificationMeta('action');
  @override
  late final GeneratedColumn<String> action = GeneratedColumn<String>(
    'action',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _beforeJsonMeta = const VerificationMeta(
    'beforeJson',
  );
  @override
  late final GeneratedColumn<String> beforeJson = GeneratedColumn<String>(
    'before_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _afterJsonMeta = const VerificationMeta(
    'afterJson',
  );
  @override
  late final GeneratedColumn<String> afterJson = GeneratedColumn<String>(
    'after_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncedMeta = const VerificationMeta('synced');
  @override
  late final GeneratedColumn<bool> synced = GeneratedColumn<bool>(
    'synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    orgId,
    userId,
    deviceId,
    entity,
    entityId,
    action,
    beforeJson,
    afterJson,
    at,
    synced,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'audit_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<AuditEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('org_id')) {
      context.handle(
        _orgIdMeta,
        orgId.isAcceptableOrUnknown(data['org_id']!, _orgIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orgIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('entity')) {
      context.handle(
        _entityMeta,
        entity.isAcceptableOrUnknown(data['entity']!, _entityMeta),
      );
    } else if (isInserting) {
      context.missing(_entityMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(
        _entityIdMeta,
        entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('action')) {
      context.handle(
        _actionMeta,
        action.isAcceptableOrUnknown(data['action']!, _actionMeta),
      );
    } else if (isInserting) {
      context.missing(_actionMeta);
    }
    if (data.containsKey('before_json')) {
      context.handle(
        _beforeJsonMeta,
        beforeJson.isAcceptableOrUnknown(data['before_json']!, _beforeJsonMeta),
      );
    }
    if (data.containsKey('after_json')) {
      context.handle(
        _afterJsonMeta,
        afterJson.isAcceptableOrUnknown(data['after_json']!, _afterJsonMeta),
      );
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('synced')) {
      context.handle(
        _syncedMeta,
        synced.isAcceptableOrUnknown(data['synced']!, _syncedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AuditEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AuditEvent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      orgId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}org_id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      entity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity'],
      )!,
      entityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_id'],
      )!,
      action: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}action'],
      )!,
      beforeJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}before_json'],
      ),
      afterJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}after_json'],
      ),
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
      synced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}synced'],
      )!,
    );
  }

  @override
  $AuditEventsTable createAlias(String alias) {
    return $AuditEventsTable(attachedDatabase, alias);
  }
}

class AuditEvent extends DataClass implements Insertable<AuditEvent> {
  final String id;
  final String orgId;
  final String userId;
  final String deviceId;
  final String entity;
  final String entityId;
  final String action;
  final String? beforeJson;
  final String? afterJson;
  final DateTime at;
  final bool synced;
  const AuditEvent({
    required this.id,
    required this.orgId,
    required this.userId,
    required this.deviceId,
    required this.entity,
    required this.entityId,
    required this.action,
    this.beforeJson,
    this.afterJson,
    required this.at,
    required this.synced,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['org_id'] = Variable<String>(orgId);
    map['user_id'] = Variable<String>(userId);
    map['device_id'] = Variable<String>(deviceId);
    map['entity'] = Variable<String>(entity);
    map['entity_id'] = Variable<String>(entityId);
    map['action'] = Variable<String>(action);
    if (!nullToAbsent || beforeJson != null) {
      map['before_json'] = Variable<String>(beforeJson);
    }
    if (!nullToAbsent || afterJson != null) {
      map['after_json'] = Variable<String>(afterJson);
    }
    map['at'] = Variable<DateTime>(at);
    map['synced'] = Variable<bool>(synced);
    return map;
  }

  AuditEventsCompanion toCompanion(bool nullToAbsent) {
    return AuditEventsCompanion(
      id: Value(id),
      orgId: Value(orgId),
      userId: Value(userId),
      deviceId: Value(deviceId),
      entity: Value(entity),
      entityId: Value(entityId),
      action: Value(action),
      beforeJson: beforeJson == null && nullToAbsent
          ? const Value.absent()
          : Value(beforeJson),
      afterJson: afterJson == null && nullToAbsent
          ? const Value.absent()
          : Value(afterJson),
      at: Value(at),
      synced: Value(synced),
    );
  }

  factory AuditEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AuditEvent(
      id: serializer.fromJson<String>(json['id']),
      orgId: serializer.fromJson<String>(json['orgId']),
      userId: serializer.fromJson<String>(json['userId']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      entity: serializer.fromJson<String>(json['entity']),
      entityId: serializer.fromJson<String>(json['entityId']),
      action: serializer.fromJson<String>(json['action']),
      beforeJson: serializer.fromJson<String?>(json['beforeJson']),
      afterJson: serializer.fromJson<String?>(json['afterJson']),
      at: serializer.fromJson<DateTime>(json['at']),
      synced: serializer.fromJson<bool>(json['synced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'orgId': serializer.toJson<String>(orgId),
      'userId': serializer.toJson<String>(userId),
      'deviceId': serializer.toJson<String>(deviceId),
      'entity': serializer.toJson<String>(entity),
      'entityId': serializer.toJson<String>(entityId),
      'action': serializer.toJson<String>(action),
      'beforeJson': serializer.toJson<String?>(beforeJson),
      'afterJson': serializer.toJson<String?>(afterJson),
      'at': serializer.toJson<DateTime>(at),
      'synced': serializer.toJson<bool>(synced),
    };
  }

  AuditEvent copyWith({
    String? id,
    String? orgId,
    String? userId,
    String? deviceId,
    String? entity,
    String? entityId,
    String? action,
    Value<String?> beforeJson = const Value.absent(),
    Value<String?> afterJson = const Value.absent(),
    DateTime? at,
    bool? synced,
  }) => AuditEvent(
    id: id ?? this.id,
    orgId: orgId ?? this.orgId,
    userId: userId ?? this.userId,
    deviceId: deviceId ?? this.deviceId,
    entity: entity ?? this.entity,
    entityId: entityId ?? this.entityId,
    action: action ?? this.action,
    beforeJson: beforeJson.present ? beforeJson.value : this.beforeJson,
    afterJson: afterJson.present ? afterJson.value : this.afterJson,
    at: at ?? this.at,
    synced: synced ?? this.synced,
  );
  AuditEvent copyWithCompanion(AuditEventsCompanion data) {
    return AuditEvent(
      id: data.id.present ? data.id.value : this.id,
      orgId: data.orgId.present ? data.orgId.value : this.orgId,
      userId: data.userId.present ? data.userId.value : this.userId,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      entity: data.entity.present ? data.entity.value : this.entity,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      action: data.action.present ? data.action.value : this.action,
      beforeJson: data.beforeJson.present
          ? data.beforeJson.value
          : this.beforeJson,
      afterJson: data.afterJson.present ? data.afterJson.value : this.afterJson,
      at: data.at.present ? data.at.value : this.at,
      synced: data.synced.present ? data.synced.value : this.synced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AuditEvent(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('userId: $userId, ')
          ..write('deviceId: $deviceId, ')
          ..write('entity: $entity, ')
          ..write('entityId: $entityId, ')
          ..write('action: $action, ')
          ..write('beforeJson: $beforeJson, ')
          ..write('afterJson: $afterJson, ')
          ..write('at: $at, ')
          ..write('synced: $synced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    orgId,
    userId,
    deviceId,
    entity,
    entityId,
    action,
    beforeJson,
    afterJson,
    at,
    synced,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuditEvent &&
          other.id == this.id &&
          other.orgId == this.orgId &&
          other.userId == this.userId &&
          other.deviceId == this.deviceId &&
          other.entity == this.entity &&
          other.entityId == this.entityId &&
          other.action == this.action &&
          other.beforeJson == this.beforeJson &&
          other.afterJson == this.afterJson &&
          other.at == this.at &&
          other.synced == this.synced);
}

class AuditEventsCompanion extends UpdateCompanion<AuditEvent> {
  final Value<String> id;
  final Value<String> orgId;
  final Value<String> userId;
  final Value<String> deviceId;
  final Value<String> entity;
  final Value<String> entityId;
  final Value<String> action;
  final Value<String?> beforeJson;
  final Value<String?> afterJson;
  final Value<DateTime> at;
  final Value<bool> synced;
  final Value<int> rowid;
  const AuditEventsCompanion({
    this.id = const Value.absent(),
    this.orgId = const Value.absent(),
    this.userId = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.entity = const Value.absent(),
    this.entityId = const Value.absent(),
    this.action = const Value.absent(),
    this.beforeJson = const Value.absent(),
    this.afterJson = const Value.absent(),
    this.at = const Value.absent(),
    this.synced = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AuditEventsCompanion.insert({
    required String id,
    required String orgId,
    required String userId,
    required String deviceId,
    required String entity,
    required String entityId,
    required String action,
    this.beforeJson = const Value.absent(),
    this.afterJson = const Value.absent(),
    required DateTime at,
    this.synced = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       orgId = Value(orgId),
       userId = Value(userId),
       deviceId = Value(deviceId),
       entity = Value(entity),
       entityId = Value(entityId),
       action = Value(action),
       at = Value(at);
  static Insertable<AuditEvent> custom({
    Expression<String>? id,
    Expression<String>? orgId,
    Expression<String>? userId,
    Expression<String>? deviceId,
    Expression<String>? entity,
    Expression<String>? entityId,
    Expression<String>? action,
    Expression<String>? beforeJson,
    Expression<String>? afterJson,
    Expression<DateTime>? at,
    Expression<bool>? synced,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orgId != null) 'org_id': orgId,
      if (userId != null) 'user_id': userId,
      if (deviceId != null) 'device_id': deviceId,
      if (entity != null) 'entity': entity,
      if (entityId != null) 'entity_id': entityId,
      if (action != null) 'action': action,
      if (beforeJson != null) 'before_json': beforeJson,
      if (afterJson != null) 'after_json': afterJson,
      if (at != null) 'at': at,
      if (synced != null) 'synced': synced,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AuditEventsCompanion copyWith({
    Value<String>? id,
    Value<String>? orgId,
    Value<String>? userId,
    Value<String>? deviceId,
    Value<String>? entity,
    Value<String>? entityId,
    Value<String>? action,
    Value<String?>? beforeJson,
    Value<String?>? afterJson,
    Value<DateTime>? at,
    Value<bool>? synced,
    Value<int>? rowid,
  }) {
    return AuditEventsCompanion(
      id: id ?? this.id,
      orgId: orgId ?? this.orgId,
      userId: userId ?? this.userId,
      deviceId: deviceId ?? this.deviceId,
      entity: entity ?? this.entity,
      entityId: entityId ?? this.entityId,
      action: action ?? this.action,
      beforeJson: beforeJson ?? this.beforeJson,
      afterJson: afterJson ?? this.afterJson,
      at: at ?? this.at,
      synced: synced ?? this.synced,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (orgId.present) {
      map['org_id'] = Variable<String>(orgId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (entity.present) {
      map['entity'] = Variable<String>(entity.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (action.present) {
      map['action'] = Variable<String>(action.value);
    }
    if (beforeJson.present) {
      map['before_json'] = Variable<String>(beforeJson.value);
    }
    if (afterJson.present) {
      map['after_json'] = Variable<String>(afterJson.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (synced.present) {
      map['synced'] = Variable<bool>(synced.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AuditEventsCompanion(')
          ..write('id: $id, ')
          ..write('orgId: $orgId, ')
          ..write('userId: $userId, ')
          ..write('deviceId: $deviceId, ')
          ..write('entity: $entity, ')
          ..write('entityId: $entityId, ')
          ..write('action: $action, ')
          ..write('beforeJson: $beforeJson, ')
          ..write('afterJson: $afterJson, ')
          ..write('at: $at, ')
          ..write('synced: $synced, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OutboxTable extends Outbox with TableInfo<$OutboxTable, OutboxEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OutboxTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _seqMeta = const VerificationMeta('seq');
  @override
  late final GeneratedColumn<int> seq = GeneratedColumn<int>(
    'seq',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _entityMeta = const VerificationMeta('entity');
  @override
  late final GeneratedColumn<String> entity = GeneratedColumn<String>(
    'entity',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityIdMeta = const VerificationMeta(
    'entityId',
  );
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
    'entity_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _opMeta = const VerificationMeta('op');
  @override
  late final GeneratedColumn<String> op = GeneratedColumn<String>(
    'op',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _attemptsMeta = const VerificationMeta(
    'attempts',
  );
  @override
  late final GeneratedColumn<int> attempts = GeneratedColumn<int>(
    'attempts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    seq,
    entity,
    entityId,
    op,
    payloadJson,
    attempts,
    lastError,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'outbox';
  @override
  VerificationContext validateIntegrity(
    Insertable<OutboxEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('seq')) {
      context.handle(
        _seqMeta,
        seq.isAcceptableOrUnknown(data['seq']!, _seqMeta),
      );
    }
    if (data.containsKey('entity')) {
      context.handle(
        _entityMeta,
        entity.isAcceptableOrUnknown(data['entity']!, _entityMeta),
      );
    } else if (isInserting) {
      context.missing(_entityMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(
        _entityIdMeta,
        entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('op')) {
      context.handle(_opMeta, op.isAcceptableOrUnknown(data['op']!, _opMeta));
    } else if (isInserting) {
      context.missing(_opMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('attempts')) {
      context.handle(
        _attemptsMeta,
        attempts.isAcceptableOrUnknown(data['attempts']!, _attemptsMeta),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {seq};
  @override
  OutboxEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OutboxEntry(
      seq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq'],
      )!,
      entity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity'],
      )!,
      entityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_id'],
      )!,
      op: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}op'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      attempts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attempts'],
      )!,
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $OutboxTable createAlias(String alias) {
    return $OutboxTable(attachedDatabase, alias);
  }
}

class OutboxEntry extends DataClass implements Insertable<OutboxEntry> {
  final int seq;
  final String entity;
  final String entityId;
  final String op;
  final String payloadJson;
  final int attempts;
  final String? lastError;
  final DateTime createdAt;
  const OutboxEntry({
    required this.seq,
    required this.entity,
    required this.entityId,
    required this.op,
    required this.payloadJson,
    required this.attempts,
    this.lastError,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['seq'] = Variable<int>(seq);
    map['entity'] = Variable<String>(entity);
    map['entity_id'] = Variable<String>(entityId);
    map['op'] = Variable<String>(op);
    map['payload_json'] = Variable<String>(payloadJson);
    map['attempts'] = Variable<int>(attempts);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  OutboxCompanion toCompanion(bool nullToAbsent) {
    return OutboxCompanion(
      seq: Value(seq),
      entity: Value(entity),
      entityId: Value(entityId),
      op: Value(op),
      payloadJson: Value(payloadJson),
      attempts: Value(attempts),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      createdAt: Value(createdAt),
    );
  }

  factory OutboxEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OutboxEntry(
      seq: serializer.fromJson<int>(json['seq']),
      entity: serializer.fromJson<String>(json['entity']),
      entityId: serializer.fromJson<String>(json['entityId']),
      op: serializer.fromJson<String>(json['op']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      attempts: serializer.fromJson<int>(json['attempts']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'seq': serializer.toJson<int>(seq),
      'entity': serializer.toJson<String>(entity),
      'entityId': serializer.toJson<String>(entityId),
      'op': serializer.toJson<String>(op),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'attempts': serializer.toJson<int>(attempts),
      'lastError': serializer.toJson<String?>(lastError),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  OutboxEntry copyWith({
    int? seq,
    String? entity,
    String? entityId,
    String? op,
    String? payloadJson,
    int? attempts,
    Value<String?> lastError = const Value.absent(),
    DateTime? createdAt,
  }) => OutboxEntry(
    seq: seq ?? this.seq,
    entity: entity ?? this.entity,
    entityId: entityId ?? this.entityId,
    op: op ?? this.op,
    payloadJson: payloadJson ?? this.payloadJson,
    attempts: attempts ?? this.attempts,
    lastError: lastError.present ? lastError.value : this.lastError,
    createdAt: createdAt ?? this.createdAt,
  );
  OutboxEntry copyWithCompanion(OutboxCompanion data) {
    return OutboxEntry(
      seq: data.seq.present ? data.seq.value : this.seq,
      entity: data.entity.present ? data.entity.value : this.entity,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      op: data.op.present ? data.op.value : this.op,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      attempts: data.attempts.present ? data.attempts.value : this.attempts,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OutboxEntry(')
          ..write('seq: $seq, ')
          ..write('entity: $entity, ')
          ..write('entityId: $entityId, ')
          ..write('op: $op, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('attempts: $attempts, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    seq,
    entity,
    entityId,
    op,
    payloadJson,
    attempts,
    lastError,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OutboxEntry &&
          other.seq == this.seq &&
          other.entity == this.entity &&
          other.entityId == this.entityId &&
          other.op == this.op &&
          other.payloadJson == this.payloadJson &&
          other.attempts == this.attempts &&
          other.lastError == this.lastError &&
          other.createdAt == this.createdAt);
}

class OutboxCompanion extends UpdateCompanion<OutboxEntry> {
  final Value<int> seq;
  final Value<String> entity;
  final Value<String> entityId;
  final Value<String> op;
  final Value<String> payloadJson;
  final Value<int> attempts;
  final Value<String?> lastError;
  final Value<DateTime> createdAt;
  const OutboxCompanion({
    this.seq = const Value.absent(),
    this.entity = const Value.absent(),
    this.entityId = const Value.absent(),
    this.op = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.attempts = const Value.absent(),
    this.lastError = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  OutboxCompanion.insert({
    this.seq = const Value.absent(),
    required String entity,
    required String entityId,
    required String op,
    required String payloadJson,
    this.attempts = const Value.absent(),
    this.lastError = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : entity = Value(entity),
       entityId = Value(entityId),
       op = Value(op),
       payloadJson = Value(payloadJson);
  static Insertable<OutboxEntry> custom({
    Expression<int>? seq,
    Expression<String>? entity,
    Expression<String>? entityId,
    Expression<String>? op,
    Expression<String>? payloadJson,
    Expression<int>? attempts,
    Expression<String>? lastError,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (seq != null) 'seq': seq,
      if (entity != null) 'entity': entity,
      if (entityId != null) 'entity_id': entityId,
      if (op != null) 'op': op,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (attempts != null) 'attempts': attempts,
      if (lastError != null) 'last_error': lastError,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  OutboxCompanion copyWith({
    Value<int>? seq,
    Value<String>? entity,
    Value<String>? entityId,
    Value<String>? op,
    Value<String>? payloadJson,
    Value<int>? attempts,
    Value<String?>? lastError,
    Value<DateTime>? createdAt,
  }) {
    return OutboxCompanion(
      seq: seq ?? this.seq,
      entity: entity ?? this.entity,
      entityId: entityId ?? this.entityId,
      op: op ?? this.op,
      payloadJson: payloadJson ?? this.payloadJson,
      attempts: attempts ?? this.attempts,
      lastError: lastError ?? this.lastError,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (seq.present) {
      map['seq'] = Variable<int>(seq.value);
    }
    if (entity.present) {
      map['entity'] = Variable<String>(entity.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (op.present) {
      map['op'] = Variable<String>(op.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (attempts.present) {
      map['attempts'] = Variable<int>(attempts.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OutboxCompanion(')
          ..write('seq: $seq, ')
          ..write('entity: $entity, ')
          ..write('entityId: $entityId, ')
          ..write('op: $op, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('attempts: $attempts, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $KeyValuesTable extends KeyValues
    with TableInfo<$KeyValuesTable, KeyValue> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KeyValuesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'key_values';
  @override
  VerificationContext validateIntegrity(
    Insertable<KeyValue> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  KeyValue map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KeyValue(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $KeyValuesTable createAlias(String alias) {
    return $KeyValuesTable(attachedDatabase, alias);
  }
}

class KeyValue extends DataClass implements Insertable<KeyValue> {
  final String key;
  final String value;
  const KeyValue({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  KeyValuesCompanion toCompanion(bool nullToAbsent) {
    return KeyValuesCompanion(key: Value(key), value: Value(value));
  }

  factory KeyValue.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KeyValue(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  KeyValue copyWith({String? key, String? value}) =>
      KeyValue(key: key ?? this.key, value: value ?? this.value);
  KeyValue copyWithCompanion(KeyValuesCompanion data) {
    return KeyValue(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KeyValue(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KeyValue && other.key == this.key && other.value == this.value);
}

class KeyValuesCompanion extends UpdateCompanion<KeyValue> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const KeyValuesCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  KeyValuesCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<KeyValue> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  KeyValuesCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return KeyValuesCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KeyValuesCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $SitesTable sites = $SitesTable(this);
  late final $BuildingsTable buildings = $BuildingsTable(this);
  late final $FloorsTable floors = $FloorsTable(this);
  late final $UnitsTable units = $UnitsTable(this);
  late final $RoomsTable rooms = $RoomsTable(this);
  late final $ImportBatchesTable importBatches = $ImportBatchesTable(this);
  late final $RatingScalesTable ratingScales = $RatingScalesTable(this);
  late final $TemplatesTable templates = $TemplatesTable(this);
  late final $TemplateCategoriesTable templateCategories =
      $TemplateCategoriesTable(this);
  late final $TemplateItemsTable templateItems = $TemplateItemsTable(this);
  late final $ParameterAssignmentsTable parameterAssignments =
      $ParameterAssignmentsTable(this);
  late final $SurveysTable surveys = $SurveysTable(this);
  late final $ObservationsTable observations = $ObservationsTable(this);
  late final $PhotosTable photos = $PhotosTable(this);
  late final $ChangeRequestsTable changeRequests = $ChangeRequestsTable(this);
  late final $FloorPlansTable floorPlans = $FloorPlansTable(this);
  late final $SurveyProjectsTable surveyProjects = $SurveyProjectsTable(this);
  late final $ProjectLocationsTable projectLocations = $ProjectLocationsTable(
    this,
  );
  late final $ProjectComponentsTable projectComponents =
      $ProjectComponentsTable(this);
  late final $ProjectPlansTable projectPlans = $ProjectPlansTable(this);
  late final $ProjectMembersTable projectMembers = $ProjectMembersTable(this);
  late final $RolePermissionsTable rolePermissions = $RolePermissionsTable(
    this,
  );
  late final $CustomRolesTable customRoles = $CustomRolesTable(this);
  late final $AuditEventsTable auditEvents = $AuditEventsTable(this);
  late final $OutboxTable outbox = $OutboxTable(this);
  late final $KeyValuesTable keyValues = $KeyValuesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    sites,
    buildings,
    floors,
    units,
    rooms,
    importBatches,
    ratingScales,
    templates,
    templateCategories,
    templateItems,
    parameterAssignments,
    surveys,
    observations,
    photos,
    changeRequests,
    floorPlans,
    surveyProjects,
    projectLocations,
    projectComponents,
    projectPlans,
    projectMembers,
    rolePermissions,
    customRoles,
    auditEvents,
    outbox,
    keyValues,
  ];
}

typedef $$SitesTableCreateCompanionBuilder = SitesCompanion Function({
  required String id,
  required String orgId,
  Value<DateTime> updatedAt,
  Value<String?> deviceId,
  Value<bool> dirty,
  Value<bool> retired,
  required String code,
  required String name,
  Value<int> rowid,
});
typedef $$SitesTableUpdateCompanionBuilder = SitesCompanion Function({
  Value<String> id,
  Value<String> orgId,
  Value<DateTime> updatedAt,
  Value<String?> deviceId,
  Value<bool> dirty,
  Value<bool> retired,
  Value<String> code,
  Value<String> name,
  Value<int> rowid,
});

final class $$SitesTableReferences
    extends BaseReferences<_$AppDatabase, $SitesTable, Site> {
  $$SitesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$BuildingsTable, List<Building>>
  _buildingsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.buildings,
    aliasName: 'sites__id__buildings__site_id',
  );

  $$BuildingsTableProcessedTableManager get buildingsRefs {
    final manager = $$BuildingsTableTableManager(
      $_db,
      $_db.buildings,
    ).filter((f) => f.siteId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_buildingsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SitesTableFilterComposer extends Composer<_$AppDatabase, $SitesTable> {
  $$SitesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> buildingsRefs(
    Expression<bool> Function($$BuildingsTableFilterComposer f) f,
  ) {
    final $$BuildingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.buildings,
      getReferencedColumn: (t) => t.siteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BuildingsTableFilterComposer(
            $db: $db,
            $table: $db.buildings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SitesTableOrderingComposer
    extends Composer<_$AppDatabase, $SitesTable> {
  $$SitesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SitesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SitesTable> {
  $$SitesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get orgId =>
      $composableBuilder(column: $table.orgId, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get dirty =>
      $composableBuilder(column: $table.dirty, builder: (column) => column);

  GeneratedColumn<bool> get retired =>
      $composableBuilder(column: $table.retired, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  Expression<T> buildingsRefs<T extends Object>(
    Expression<T> Function($$BuildingsTableAnnotationComposer a) f,
  ) {
    final $$BuildingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.buildings,
      getReferencedColumn: (t) => t.siteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BuildingsTableAnnotationComposer(
            $db: $db,
            $table: $db.buildings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SitesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SitesTable,
          Site,
          $$SitesTableFilterComposer,
          $$SitesTableOrderingComposer,
          $$SitesTableAnnotationComposer,
          $$SitesTableCreateCompanionBuilder,
          $$SitesTableUpdateCompanionBuilder,
          (Site, $$SitesTableReferences),
          Site,
          PrefetchHooks Function({bool buildingsRefs})
        > {
  $$SitesTableTableManager(_$AppDatabase db, $SitesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SitesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SitesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SitesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> orgId = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SitesCompanion(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                code: code,
                name: name,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String orgId,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                required String code,
                required String name,
                Value<int> rowid = const Value.absent(),
              }) => SitesCompanion.insert(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                code: code,
                name: name,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SitesTable, Site>(table),
                  $$SitesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({buildingsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (buildingsRefs) db.buildings],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (buildingsRefs)
                    await $_getPrefetchedDataByColumns<
                      Site,
                      $SitesTable,
                      Building,
                      $BuildingsTable
                    >(
                      currentTable: table,
                      referencedTable: $$SitesTableReferences
                          ._buildingsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$SitesTableReferences(db, table, p0).buildingsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'site_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$SitesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SitesTable,
      Site,
      $$SitesTableFilterComposer,
      $$SitesTableOrderingComposer,
      $$SitesTableAnnotationComposer,
      $$SitesTableCreateCompanionBuilder,
      $$SitesTableUpdateCompanionBuilder,
      (Site, $$SitesTableReferences),
      Site,
      PrefetchHooks Function({bool buildingsRefs})
    >;
typedef $$BuildingsTableCreateCompanionBuilder = BuildingsCompanion Function({
  required String id,
  required String orgId,
  Value<DateTime> updatedAt,
  Value<String?> deviceId,
  Value<bool> dirty,
  Value<bool> retired,
  required String siteId,
  required String code,
  required String name,
  Value<String?> address,
  Value<String?> buildingType,
  Value<int> rowid,
});
typedef $$BuildingsTableUpdateCompanionBuilder = BuildingsCompanion Function({
  Value<String> id,
  Value<String> orgId,
  Value<DateTime> updatedAt,
  Value<String?> deviceId,
  Value<bool> dirty,
  Value<bool> retired,
  Value<String> siteId,
  Value<String> code,
  Value<String> name,
  Value<String?> address,
  Value<String?> buildingType,
  Value<int> rowid,
});

final class $$BuildingsTableReferences
    extends BaseReferences<_$AppDatabase, $BuildingsTable, Building> {
  $$BuildingsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SitesTable _siteIdTable(_$AppDatabase db) =>
      db.sites.createAlias('buildings__site_id__sites__id');

  $$SitesTableProcessedTableManager get siteId {
    final $_column = $_itemColumn<String>('site_id')!;

    final manager = $$SitesTableTableManager(
      $_db,
      $_db.sites,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_siteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$FloorsTable, List<Floor>> _floorsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.floors,
    aliasName: 'buildings__id__floors__building_id',
  );

  $$FloorsTableProcessedTableManager get floorsRefs {
    final manager = $$FloorsTableTableManager(
      $_db,
      $_db.floors,
    ).filter((f) => f.buildingId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_floorsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$UnitsTable, List<Unit>> _unitsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.units,
    aliasName: 'buildings__id__units__building_id',
  );

  $$UnitsTableProcessedTableManager get unitsRefs {
    final manager = $$UnitsTableTableManager(
      $_db,
      $_db.units,
    ).filter((f) => f.buildingId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_unitsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$BuildingsTableFilterComposer
    extends Composer<_$AppDatabase, $BuildingsTable> {
  $$BuildingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get buildingType => $composableBuilder(
    column: $table.buildingType,
    builder: (column) => ColumnFilters(column),
  );

  $$SitesTableFilterComposer get siteId {
    final $$SitesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.siteId,
      referencedTable: $db.sites,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SitesTableFilterComposer(
            $db: $db,
            $table: $db.sites,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> floorsRefs(
    Expression<bool> Function($$FloorsTableFilterComposer f) f,
  ) {
    final $$FloorsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.floors,
      getReferencedColumn: (t) => t.buildingId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FloorsTableFilterComposer(
            $db: $db,
            $table: $db.floors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> unitsRefs(
    Expression<bool> Function($$UnitsTableFilterComposer f) f,
  ) {
    final $$UnitsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.units,
      getReferencedColumn: (t) => t.buildingId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UnitsTableFilterComposer(
            $db: $db,
            $table: $db.units,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$BuildingsTableOrderingComposer
    extends Composer<_$AppDatabase, $BuildingsTable> {
  $$BuildingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get buildingType => $composableBuilder(
    column: $table.buildingType,
    builder: (column) => ColumnOrderings(column),
  );

  $$SitesTableOrderingComposer get siteId {
    final $$SitesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.siteId,
      referencedTable: $db.sites,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SitesTableOrderingComposer(
            $db: $db,
            $table: $db.sites,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BuildingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BuildingsTable> {
  $$BuildingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get orgId =>
      $composableBuilder(column: $table.orgId, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get dirty =>
      $composableBuilder(column: $table.dirty, builder: (column) => column);

  GeneratedColumn<bool> get retired =>
      $composableBuilder(column: $table.retired, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get buildingType => $composableBuilder(
    column: $table.buildingType,
    builder: (column) => column,
  );

  $$SitesTableAnnotationComposer get siteId {
    final $$SitesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.siteId,
      referencedTable: $db.sites,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SitesTableAnnotationComposer(
            $db: $db,
            $table: $db.sites,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> floorsRefs<T extends Object>(
    Expression<T> Function($$FloorsTableAnnotationComposer a) f,
  ) {
    final $$FloorsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.floors,
      getReferencedColumn: (t) => t.buildingId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FloorsTableAnnotationComposer(
            $db: $db,
            $table: $db.floors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> unitsRefs<T extends Object>(
    Expression<T> Function($$UnitsTableAnnotationComposer a) f,
  ) {
    final $$UnitsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.units,
      getReferencedColumn: (t) => t.buildingId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UnitsTableAnnotationComposer(
            $db: $db,
            $table: $db.units,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$BuildingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BuildingsTable,
          Building,
          $$BuildingsTableFilterComposer,
          $$BuildingsTableOrderingComposer,
          $$BuildingsTableAnnotationComposer,
          $$BuildingsTableCreateCompanionBuilder,
          $$BuildingsTableUpdateCompanionBuilder,
          (Building, $$BuildingsTableReferences),
          Building,
          PrefetchHooks Function({bool siteId, bool floorsRefs, bool unitsRefs})
        > {
  $$BuildingsTableTableManager(_$AppDatabase db, $BuildingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BuildingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BuildingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BuildingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> orgId = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                Value<String> siteId = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> buildingType = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BuildingsCompanion(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                siteId: siteId,
                code: code,
                name: name,
                address: address,
                buildingType: buildingType,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String orgId,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                required String siteId,
                required String code,
                required String name,
                Value<String?> address = const Value.absent(),
                Value<String?> buildingType = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BuildingsCompanion.insert(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                siteId: siteId,
                code: code,
                name: name,
                address: address,
                buildingType: buildingType,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BuildingsTable, Building>(table),
                  $$BuildingsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({siteId = false, floorsRefs = false, unitsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (floorsRefs) db.floors,
                    if (unitsRefs) db.units,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (siteId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.siteId,
                            referencedTable: $$BuildingsTableReferences
                                ._siteIdTable(db),
                            referencedColumn: $$BuildingsTableReferences
                                ._siteIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (floorsRefs)
                        await $_getPrefetchedDataByColumns<
                          Building,
                          $BuildingsTable,
                          Floor,
                          $FloorsTable
                        >(
                          currentTable: table,
                          referencedTable: $$BuildingsTableReferences
                              ._floorsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BuildingsTableReferences(
                                db,
                                table,
                                p0,
                              ).floorsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'building_id',
                          typedResults: items,
                        ),
                      if (unitsRefs)
                        await $_getPrefetchedDataByColumns<
                          Building,
                          $BuildingsTable,
                          Unit,
                          $UnitsTable
                        >(
                          currentTable: table,
                          referencedTable: $$BuildingsTableReferences
                              ._unitsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BuildingsTableReferences(
                                db,
                                table,
                                p0,
                              ).unitsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'building_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$BuildingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BuildingsTable,
      Building,
      $$BuildingsTableFilterComposer,
      $$BuildingsTableOrderingComposer,
      $$BuildingsTableAnnotationComposer,
      $$BuildingsTableCreateCompanionBuilder,
      $$BuildingsTableUpdateCompanionBuilder,
      (Building, $$BuildingsTableReferences),
      Building,
      PrefetchHooks Function({bool siteId, bool floorsRefs, bool unitsRefs})
    >;
typedef $$FloorsTableCreateCompanionBuilder = FloorsCompanion Function({
  required String id,
  required String orgId,
  Value<DateTime> updatedAt,
  Value<String?> deviceId,
  Value<bool> dirty,
  Value<bool> retired,
  required String buildingId,
  required String code,
  required String name,
  Value<int> rowid,
});
typedef $$FloorsTableUpdateCompanionBuilder = FloorsCompanion Function({
  Value<String> id,
  Value<String> orgId,
  Value<DateTime> updatedAt,
  Value<String?> deviceId,
  Value<bool> dirty,
  Value<bool> retired,
  Value<String> buildingId,
  Value<String> code,
  Value<String> name,
  Value<int> rowid,
});

final class $$FloorsTableReferences
    extends BaseReferences<_$AppDatabase, $FloorsTable, Floor> {
  $$FloorsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $BuildingsTable _buildingIdTable(_$AppDatabase db) =>
      db.buildings.createAlias('floors__building_id__buildings__id');

  $$BuildingsTableProcessedTableManager get buildingId {
    final $_column = $_itemColumn<String>('building_id')!;

    final manager = $$BuildingsTableTableManager(
      $_db,
      $_db.buildings,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_buildingIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$RoomsTable, List<Room>> _roomsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.rooms,
    aliasName: 'floors__id__rooms__floor_id',
  );

  $$RoomsTableProcessedTableManager get roomsRefs {
    final manager = $$RoomsTableTableManager(
      $_db,
      $_db.rooms,
    ).filter((f) => f.floorId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_roomsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$FloorsTableFilterComposer
    extends Composer<_$AppDatabase, $FloorsTable> {
  $$FloorsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  $$BuildingsTableFilterComposer get buildingId {
    final $$BuildingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.buildingId,
      referencedTable: $db.buildings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BuildingsTableFilterComposer(
            $db: $db,
            $table: $db.buildings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> roomsRefs(
    Expression<bool> Function($$RoomsTableFilterComposer f) f,
  ) {
    final $$RoomsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.floorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableFilterComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FloorsTableOrderingComposer
    extends Composer<_$AppDatabase, $FloorsTable> {
  $$FloorsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  $$BuildingsTableOrderingComposer get buildingId {
    final $$BuildingsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.buildingId,
      referencedTable: $db.buildings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BuildingsTableOrderingComposer(
            $db: $db,
            $table: $db.buildings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FloorsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FloorsTable> {
  $$FloorsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get orgId =>
      $composableBuilder(column: $table.orgId, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get dirty =>
      $composableBuilder(column: $table.dirty, builder: (column) => column);

  GeneratedColumn<bool> get retired =>
      $composableBuilder(column: $table.retired, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  $$BuildingsTableAnnotationComposer get buildingId {
    final $$BuildingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.buildingId,
      referencedTable: $db.buildings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BuildingsTableAnnotationComposer(
            $db: $db,
            $table: $db.buildings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> roomsRefs<T extends Object>(
    Expression<T> Function($$RoomsTableAnnotationComposer a) f,
  ) {
    final $$RoomsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.floorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableAnnotationComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FloorsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FloorsTable,
          Floor,
          $$FloorsTableFilterComposer,
          $$FloorsTableOrderingComposer,
          $$FloorsTableAnnotationComposer,
          $$FloorsTableCreateCompanionBuilder,
          $$FloorsTableUpdateCompanionBuilder,
          (Floor, $$FloorsTableReferences),
          Floor,
          PrefetchHooks Function({bool buildingId, bool roomsRefs})
        > {
  $$FloorsTableTableManager(_$AppDatabase db, $FloorsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FloorsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FloorsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FloorsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> orgId = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                Value<String> buildingId = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FloorsCompanion(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                buildingId: buildingId,
                code: code,
                name: name,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String orgId,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                required String buildingId,
                required String code,
                required String name,
                Value<int> rowid = const Value.absent(),
              }) => FloorsCompanion.insert(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                buildingId: buildingId,
                code: code,
                name: name,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FloorsTable, Floor>(table),
                  $$FloorsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({buildingId = false, roomsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (roomsRefs) db.rooms],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (buildingId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.buildingId,
                        referencedTable: $$FloorsTableReferences
                            ._buildingIdTable(db),
                        referencedColumn: $$FloorsTableReferences
                            ._buildingIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (roomsRefs)
                    await $_getPrefetchedDataByColumns<
                      Floor,
                      $FloorsTable,
                      Room,
                      $RoomsTable
                    >(
                      currentTable: table,
                      referencedTable: $$FloorsTableReferences._roomsRefsTable(
                        db,
                      ),
                      managerFromTypedResult: (p0) =>
                          $$FloorsTableReferences(db, table, p0).roomsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'floor_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$FloorsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FloorsTable,
      Floor,
      $$FloorsTableFilterComposer,
      $$FloorsTableOrderingComposer,
      $$FloorsTableAnnotationComposer,
      $$FloorsTableCreateCompanionBuilder,
      $$FloorsTableUpdateCompanionBuilder,
      (Floor, $$FloorsTableReferences),
      Floor,
      PrefetchHooks Function({bool buildingId, bool roomsRefs})
    >;
typedef $$UnitsTableCreateCompanionBuilder = UnitsCompanion Function({
  required String id,
  required String orgId,
  Value<DateTime> updatedAt,
  Value<String?> deviceId,
  Value<bool> dirty,
  Value<bool> retired,
  required String buildingId,
  required String name,
  Value<String?> typeOfCare,
  Value<int> rowid,
});
typedef $$UnitsTableUpdateCompanionBuilder = UnitsCompanion Function({
  Value<String> id,
  Value<String> orgId,
  Value<DateTime> updatedAt,
  Value<String?> deviceId,
  Value<bool> dirty,
  Value<bool> retired,
  Value<String> buildingId,
  Value<String> name,
  Value<String?> typeOfCare,
  Value<int> rowid,
});

final class $$UnitsTableReferences
    extends BaseReferences<_$AppDatabase, $UnitsTable, Unit> {
  $$UnitsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $BuildingsTable _buildingIdTable(_$AppDatabase db) =>
      db.buildings.createAlias('units__building_id__buildings__id');

  $$BuildingsTableProcessedTableManager get buildingId {
    final $_column = $_itemColumn<String>('building_id')!;

    final manager = $$BuildingsTableTableManager(
      $_db,
      $_db.buildings,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_buildingIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$RoomsTable, List<Room>> _roomsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.rooms,
    aliasName: 'units__id__rooms__unit_id',
  );

  $$RoomsTableProcessedTableManager get roomsRefs {
    final manager = $$RoomsTableTableManager(
      $_db,
      $_db.rooms,
    ).filter((f) => f.unitId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_roomsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$UnitsTableFilterComposer extends Composer<_$AppDatabase, $UnitsTable> {
  $$UnitsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get typeOfCare => $composableBuilder(
    column: $table.typeOfCare,
    builder: (column) => ColumnFilters(column),
  );

  $$BuildingsTableFilterComposer get buildingId {
    final $$BuildingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.buildingId,
      referencedTable: $db.buildings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BuildingsTableFilterComposer(
            $db: $db,
            $table: $db.buildings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> roomsRefs(
    Expression<bool> Function($$RoomsTableFilterComposer f) f,
  ) {
    final $$RoomsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.unitId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableFilterComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$UnitsTableOrderingComposer
    extends Composer<_$AppDatabase, $UnitsTable> {
  $$UnitsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get typeOfCare => $composableBuilder(
    column: $table.typeOfCare,
    builder: (column) => ColumnOrderings(column),
  );

  $$BuildingsTableOrderingComposer get buildingId {
    final $$BuildingsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.buildingId,
      referencedTable: $db.buildings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BuildingsTableOrderingComposer(
            $db: $db,
            $table: $db.buildings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UnitsTableAnnotationComposer
    extends Composer<_$AppDatabase, $UnitsTable> {
  $$UnitsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get orgId =>
      $composableBuilder(column: $table.orgId, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get dirty =>
      $composableBuilder(column: $table.dirty, builder: (column) => column);

  GeneratedColumn<bool> get retired =>
      $composableBuilder(column: $table.retired, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get typeOfCare => $composableBuilder(
    column: $table.typeOfCare,
    builder: (column) => column,
  );

  $$BuildingsTableAnnotationComposer get buildingId {
    final $$BuildingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.buildingId,
      referencedTable: $db.buildings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BuildingsTableAnnotationComposer(
            $db: $db,
            $table: $db.buildings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> roomsRefs<T extends Object>(
    Expression<T> Function($$RoomsTableAnnotationComposer a) f,
  ) {
    final $$RoomsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.unitId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableAnnotationComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$UnitsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UnitsTable,
          Unit,
          $$UnitsTableFilterComposer,
          $$UnitsTableOrderingComposer,
          $$UnitsTableAnnotationComposer,
          $$UnitsTableCreateCompanionBuilder,
          $$UnitsTableUpdateCompanionBuilder,
          (Unit, $$UnitsTableReferences),
          Unit,
          PrefetchHooks Function({bool buildingId, bool roomsRefs})
        > {
  $$UnitsTableTableManager(_$AppDatabase db, $UnitsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UnitsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UnitsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UnitsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> orgId = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                Value<String> buildingId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> typeOfCare = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UnitsCompanion(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                buildingId: buildingId,
                name: name,
                typeOfCare: typeOfCare,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String orgId,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                required String buildingId,
                required String name,
                Value<String?> typeOfCare = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UnitsCompanion.insert(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                buildingId: buildingId,
                name: name,
                typeOfCare: typeOfCare,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UnitsTable, Unit>(table),
                  $$UnitsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({buildingId = false, roomsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (roomsRefs) db.rooms],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (buildingId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.buildingId,
                        referencedTable: $$UnitsTableReferences
                            ._buildingIdTable(db),
                        referencedColumn: $$UnitsTableReferences
                            ._buildingIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (roomsRefs)
                    await $_getPrefetchedDataByColumns<
                      Unit,
                      $UnitsTable,
                      Room,
                      $RoomsTable
                    >(
                      currentTable: table,
                      referencedTable: $$UnitsTableReferences._roomsRefsTable(
                        db,
                      ),
                      managerFromTypedResult: (p0) =>
                          $$UnitsTableReferences(db, table, p0).roomsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'unit_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$UnitsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UnitsTable,
      Unit,
      $$UnitsTableFilterComposer,
      $$UnitsTableOrderingComposer,
      $$UnitsTableAnnotationComposer,
      $$UnitsTableCreateCompanionBuilder,
      $$UnitsTableUpdateCompanionBuilder,
      (Unit, $$UnitsTableReferences),
      Unit,
      PrefetchHooks Function({bool buildingId, bool roomsRefs})
    >;
typedef $$RoomsTableCreateCompanionBuilder = RoomsCompanion Function({
  required String id,
  required String orgId,
  Value<DateTime> updatedAt,
  Value<String?> deviceId,
  Value<bool> dirty,
  Value<bool> retired,
  required int sourceRoomId,
  required String floorId,
  Value<String?> unitId,
  required String number,
  required String name,
  Value<String?> roomType,
  Value<String?> status,
  Value<double?> areaNsf,
  Value<String?> zone,
  Value<String?> subBuildingId,
  Value<String?> extraJson,
  Value<int> rowid,
});
typedef $$RoomsTableUpdateCompanionBuilder = RoomsCompanion Function({
  Value<String> id,
  Value<String> orgId,
  Value<DateTime> updatedAt,
  Value<String?> deviceId,
  Value<bool> dirty,
  Value<bool> retired,
  Value<int> sourceRoomId,
  Value<String> floorId,
  Value<String?> unitId,
  Value<String> number,
  Value<String> name,
  Value<String?> roomType,
  Value<String?> status,
  Value<double?> areaNsf,
  Value<String?> zone,
  Value<String?> subBuildingId,
  Value<String?> extraJson,
  Value<int> rowid,
});

final class $$RoomsTableReferences
    extends BaseReferences<_$AppDatabase, $RoomsTable, Room> {
  $$RoomsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $FloorsTable _floorIdTable(_$AppDatabase db) =>
      db.floors.createAlias('rooms__floor_id__floors__id');

  $$FloorsTableProcessedTableManager get floorId {
    final $_column = $_itemColumn<String>('floor_id')!;

    final manager = $$FloorsTableTableManager(
      $_db,
      $_db.floors,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_floorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UnitsTable _unitIdTable(_$AppDatabase db) =>
      db.units.createAlias('rooms__unit_id__units__id');

  $$UnitsTableProcessedTableManager? get unitId {
    final $_column = $_itemColumn<String>('unit_id');
    if ($_column == null) return null;
    final manager = $$UnitsTableTableManager(
      $_db,
      $_db.units,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_unitIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$PhotosTable, List<Photo>> _photosRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.photos,
    aliasName: 'rooms__id__photos__room_id',
  );

  $$PhotosTableProcessedTableManager get photosRefs {
    final manager = $$PhotosTableTableManager(
      $_db,
      $_db.photos,
    ).filter((f) => f.roomId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_photosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ChangeRequestsTable, List<ChangeRequest>>
  _changeRequestsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.changeRequests,
    aliasName: 'rooms__id__change_requests__room_id',
  );

  $$ChangeRequestsTableProcessedTableManager get changeRequestsRefs {
    final manager = $$ChangeRequestsTableTableManager(
      $_db,
      $_db.changeRequests,
    ).filter((f) => f.roomId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_changeRequestsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RoomsTableFilterComposer extends Composer<_$AppDatabase, $RoomsTable> {
  $$RoomsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sourceRoomId => $composableBuilder(
    column: $table.sourceRoomId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get number => $composableBuilder(
    column: $table.number,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get roomType => $composableBuilder(
    column: $table.roomType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get areaNsf => $composableBuilder(
    column: $table.areaNsf,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get zone => $composableBuilder(
    column: $table.zone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subBuildingId => $composableBuilder(
    column: $table.subBuildingId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get extraJson => $composableBuilder(
    column: $table.extraJson,
    builder: (column) => ColumnFilters(column),
  );

  $$FloorsTableFilterComposer get floorId {
    final $$FloorsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.floorId,
      referencedTable: $db.floors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FloorsTableFilterComposer(
            $db: $db,
            $table: $db.floors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UnitsTableFilterComposer get unitId {
    final $$UnitsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.unitId,
      referencedTable: $db.units,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UnitsTableFilterComposer(
            $db: $db,
            $table: $db.units,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> photosRefs(
    Expression<bool> Function($$PhotosTableFilterComposer f) f,
  ) {
    final $$PhotosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.photos,
      getReferencedColumn: (t) => t.roomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhotosTableFilterComposer(
            $db: $db,
            $table: $db.photos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> changeRequestsRefs(
    Expression<bool> Function($$ChangeRequestsTableFilterComposer f) f,
  ) {
    final $$ChangeRequestsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.changeRequests,
      getReferencedColumn: (t) => t.roomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChangeRequestsTableFilterComposer(
            $db: $db,
            $table: $db.changeRequests,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RoomsTableOrderingComposer
    extends Composer<_$AppDatabase, $RoomsTable> {
  $$RoomsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sourceRoomId => $composableBuilder(
    column: $table.sourceRoomId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get number => $composableBuilder(
    column: $table.number,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get roomType => $composableBuilder(
    column: $table.roomType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get areaNsf => $composableBuilder(
    column: $table.areaNsf,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get zone => $composableBuilder(
    column: $table.zone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subBuildingId => $composableBuilder(
    column: $table.subBuildingId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get extraJson => $composableBuilder(
    column: $table.extraJson,
    builder: (column) => ColumnOrderings(column),
  );

  $$FloorsTableOrderingComposer get floorId {
    final $$FloorsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.floorId,
      referencedTable: $db.floors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FloorsTableOrderingComposer(
            $db: $db,
            $table: $db.floors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UnitsTableOrderingComposer get unitId {
    final $$UnitsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.unitId,
      referencedTable: $db.units,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UnitsTableOrderingComposer(
            $db: $db,
            $table: $db.units,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RoomsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RoomsTable> {
  $$RoomsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get orgId =>
      $composableBuilder(column: $table.orgId, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get dirty =>
      $composableBuilder(column: $table.dirty, builder: (column) => column);

  GeneratedColumn<bool> get retired =>
      $composableBuilder(column: $table.retired, builder: (column) => column);

  GeneratedColumn<int> get sourceRoomId => $composableBuilder(
    column: $table.sourceRoomId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get number =>
      $composableBuilder(column: $table.number, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get roomType =>
      $composableBuilder(column: $table.roomType, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<double> get areaNsf =>
      $composableBuilder(column: $table.areaNsf, builder: (column) => column);

  GeneratedColumn<String> get zone =>
      $composableBuilder(column: $table.zone, builder: (column) => column);

  GeneratedColumn<String> get subBuildingId => $composableBuilder(
    column: $table.subBuildingId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get extraJson =>
      $composableBuilder(column: $table.extraJson, builder: (column) => column);

  $$FloorsTableAnnotationComposer get floorId {
    final $$FloorsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.floorId,
      referencedTable: $db.floors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FloorsTableAnnotationComposer(
            $db: $db,
            $table: $db.floors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UnitsTableAnnotationComposer get unitId {
    final $$UnitsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.unitId,
      referencedTable: $db.units,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UnitsTableAnnotationComposer(
            $db: $db,
            $table: $db.units,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> photosRefs<T extends Object>(
    Expression<T> Function($$PhotosTableAnnotationComposer a) f,
  ) {
    final $$PhotosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.photos,
      getReferencedColumn: (t) => t.roomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhotosTableAnnotationComposer(
            $db: $db,
            $table: $db.photos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> changeRequestsRefs<T extends Object>(
    Expression<T> Function($$ChangeRequestsTableAnnotationComposer a) f,
  ) {
    final $$ChangeRequestsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.changeRequests,
      getReferencedColumn: (t) => t.roomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChangeRequestsTableAnnotationComposer(
            $db: $db,
            $table: $db.changeRequests,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RoomsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RoomsTable,
          Room,
          $$RoomsTableFilterComposer,
          $$RoomsTableOrderingComposer,
          $$RoomsTableAnnotationComposer,
          $$RoomsTableCreateCompanionBuilder,
          $$RoomsTableUpdateCompanionBuilder,
          (Room, $$RoomsTableReferences),
          Room,
          PrefetchHooks Function({
            bool floorId,
            bool unitId,
            bool photosRefs,
            bool changeRequestsRefs,
          })
        > {
  $$RoomsTableTableManager(_$AppDatabase db, $RoomsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RoomsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RoomsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RoomsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> orgId = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                Value<int> sourceRoomId = const Value.absent(),
                Value<String> floorId = const Value.absent(),
                Value<String?> unitId = const Value.absent(),
                Value<String> number = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> roomType = const Value.absent(),
                Value<String?> status = const Value.absent(),
                Value<double?> areaNsf = const Value.absent(),
                Value<String?> zone = const Value.absent(),
                Value<String?> subBuildingId = const Value.absent(),
                Value<String?> extraJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RoomsCompanion(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                sourceRoomId: sourceRoomId,
                floorId: floorId,
                unitId: unitId,
                number: number,
                name: name,
                roomType: roomType,
                status: status,
                areaNsf: areaNsf,
                zone: zone,
                subBuildingId: subBuildingId,
                extraJson: extraJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String orgId,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                required int sourceRoomId,
                required String floorId,
                Value<String?> unitId = const Value.absent(),
                required String number,
                required String name,
                Value<String?> roomType = const Value.absent(),
                Value<String?> status = const Value.absent(),
                Value<double?> areaNsf = const Value.absent(),
                Value<String?> zone = const Value.absent(),
                Value<String?> subBuildingId = const Value.absent(),
                Value<String?> extraJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RoomsCompanion.insert(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                sourceRoomId: sourceRoomId,
                floorId: floorId,
                unitId: unitId,
                number: number,
                name: name,
                roomType: roomType,
                status: status,
                areaNsf: areaNsf,
                zone: zone,
                subBuildingId: subBuildingId,
                extraJson: extraJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RoomsTable, Room>(table),
                  $$RoomsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                floorId = false,
                unitId = false,
                photosRefs = false,
                changeRequestsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (photosRefs) db.photos,
                    if (changeRequestsRefs) db.changeRequests,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (floorId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.floorId,
                            referencedTable: $$RoomsTableReferences
                                ._floorIdTable(db),
                            referencedColumn: $$RoomsTableReferences
                                ._floorIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (unitId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.unitId,
                            referencedTable: $$RoomsTableReferences
                                ._unitIdTable(db),
                            referencedColumn: $$RoomsTableReferences
                                ._unitIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (photosRefs)
                        await $_getPrefetchedDataByColumns<
                          Room,
                          $RoomsTable,
                          Photo,
                          $PhotosTable
                        >(
                          currentTable: table,
                          referencedTable: $$RoomsTableReferences
                              ._photosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RoomsTableReferences(db, table, p0).photosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'room_id',
                          typedResults: items,
                        ),
                      if (changeRequestsRefs)
                        await $_getPrefetchedDataByColumns<
                          Room,
                          $RoomsTable,
                          ChangeRequest,
                          $ChangeRequestsTable
                        >(
                          currentTable: table,
                          referencedTable: $$RoomsTableReferences
                              ._changeRequestsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RoomsTableReferences(
                                db,
                                table,
                                p0,
                              ).changeRequestsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'room_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$RoomsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RoomsTable,
      Room,
      $$RoomsTableFilterComposer,
      $$RoomsTableOrderingComposer,
      $$RoomsTableAnnotationComposer,
      $$RoomsTableCreateCompanionBuilder,
      $$RoomsTableUpdateCompanionBuilder,
      (Room, $$RoomsTableReferences),
      Room,
      PrefetchHooks Function({
        bool floorId,
        bool unitId,
        bool photosRefs,
        bool changeRequestsRefs,
      })
    >;
typedef $$ImportBatchesTableCreateCompanionBuilder =
    ImportBatchesCompanion Function({
      required String id,
      required String orgId,
      Value<DateTime> updatedAt,
      Value<String?> deviceId,
      Value<bool> dirty,
      Value<bool> retired,
      required String kind,
      required String fileName,
      required String importedBy,
      required DateTime importedAt,
      Value<int> added,
      Value<int> changed,
      Value<int> retiredCount,
      Value<int> rejected,
      Value<int> rowid,
    });
typedef $$ImportBatchesTableUpdateCompanionBuilder =
    ImportBatchesCompanion Function({
      Value<String> id,
      Value<String> orgId,
      Value<DateTime> updatedAt,
      Value<String?> deviceId,
      Value<bool> dirty,
      Value<bool> retired,
      Value<String> kind,
      Value<String> fileName,
      Value<String> importedBy,
      Value<DateTime> importedAt,
      Value<int> added,
      Value<int> changed,
      Value<int> retiredCount,
      Value<int> rejected,
      Value<int> rowid,
    });

class $$ImportBatchesTableFilterComposer
    extends Composer<_$AppDatabase, $ImportBatchesTable> {
  $$ImportBatchesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get importedBy => $composableBuilder(
    column: $table.importedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get importedAt => $composableBuilder(
    column: $table.importedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get added => $composableBuilder(
    column: $table.added,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get changed => $composableBuilder(
    column: $table.changed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get retiredCount => $composableBuilder(
    column: $table.retiredCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rejected => $composableBuilder(
    column: $table.rejected,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ImportBatchesTableOrderingComposer
    extends Composer<_$AppDatabase, $ImportBatchesTable> {
  $$ImportBatchesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get importedBy => $composableBuilder(
    column: $table.importedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get importedAt => $composableBuilder(
    column: $table.importedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get added => $composableBuilder(
    column: $table.added,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get changed => $composableBuilder(
    column: $table.changed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get retiredCount => $composableBuilder(
    column: $table.retiredCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rejected => $composableBuilder(
    column: $table.rejected,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ImportBatchesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ImportBatchesTable> {
  $$ImportBatchesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get orgId =>
      $composableBuilder(column: $table.orgId, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get dirty =>
      $composableBuilder(column: $table.dirty, builder: (column) => column);

  GeneratedColumn<bool> get retired =>
      $composableBuilder(column: $table.retired, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get fileName =>
      $composableBuilder(column: $table.fileName, builder: (column) => column);

  GeneratedColumn<String> get importedBy => $composableBuilder(
    column: $table.importedBy,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get importedAt => $composableBuilder(
    column: $table.importedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get added =>
      $composableBuilder(column: $table.added, builder: (column) => column);

  GeneratedColumn<int> get changed =>
      $composableBuilder(column: $table.changed, builder: (column) => column);

  GeneratedColumn<int> get retiredCount => $composableBuilder(
    column: $table.retiredCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get rejected =>
      $composableBuilder(column: $table.rejected, builder: (column) => column);
}

class $$ImportBatchesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ImportBatchesTable,
          ImportBatch,
          $$ImportBatchesTableFilterComposer,
          $$ImportBatchesTableOrderingComposer,
          $$ImportBatchesTableAnnotationComposer,
          $$ImportBatchesTableCreateCompanionBuilder,
          $$ImportBatchesTableUpdateCompanionBuilder,
          (
            ImportBatch,
            BaseReferences<_$AppDatabase, $ImportBatchesTable, ImportBatch>,
          ),
          ImportBatch,
          PrefetchHooks Function()
        > {
  $$ImportBatchesTableTableManager(_$AppDatabase db, $ImportBatchesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ImportBatchesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ImportBatchesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ImportBatchesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> orgId = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> fileName = const Value.absent(),
                Value<String> importedBy = const Value.absent(),
                Value<DateTime> importedAt = const Value.absent(),
                Value<int> added = const Value.absent(),
                Value<int> changed = const Value.absent(),
                Value<int> retiredCount = const Value.absent(),
                Value<int> rejected = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ImportBatchesCompanion(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                kind: kind,
                fileName: fileName,
                importedBy: importedBy,
                importedAt: importedAt,
                added: added,
                changed: changed,
                retiredCount: retiredCount,
                rejected: rejected,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String orgId,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                required String kind,
                required String fileName,
                required String importedBy,
                required DateTime importedAt,
                Value<int> added = const Value.absent(),
                Value<int> changed = const Value.absent(),
                Value<int> retiredCount = const Value.absent(),
                Value<int> rejected = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ImportBatchesCompanion.insert(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                kind: kind,
                fileName: fileName,
                importedBy: importedBy,
                importedAt: importedAt,
                added: added,
                changed: changed,
                retiredCount: retiredCount,
                rejected: rejected,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ImportBatchesTable, ImportBatch>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ImportBatchesTable,
                    ImportBatch
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ImportBatchesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ImportBatchesTable,
      ImportBatch,
      $$ImportBatchesTableFilterComposer,
      $$ImportBatchesTableOrderingComposer,
      $$ImportBatchesTableAnnotationComposer,
      $$ImportBatchesTableCreateCompanionBuilder,
      $$ImportBatchesTableUpdateCompanionBuilder,
      (
        ImportBatch,
        BaseReferences<_$AppDatabase, $ImportBatchesTable, ImportBatch>,
      ),
      ImportBatch,
      PrefetchHooks Function()
    >;
typedef $$RatingScalesTableCreateCompanionBuilder =
    RatingScalesCompanion Function({
      required String id,
      required String orgId,
      Value<DateTime> updatedAt,
      Value<String?> deviceId,
      Value<bool> dirty,
      Value<bool> retired,
      required String name,
      required String valuesJson,
      Value<int> rowid,
    });
typedef $$RatingScalesTableUpdateCompanionBuilder =
    RatingScalesCompanion Function({
      Value<String> id,
      Value<String> orgId,
      Value<DateTime> updatedAt,
      Value<String?> deviceId,
      Value<bool> dirty,
      Value<bool> retired,
      Value<String> name,
      Value<String> valuesJson,
      Value<int> rowid,
    });

final class $$RatingScalesTableReferences
    extends BaseReferences<_$AppDatabase, $RatingScalesTable, RatingScale> {
  $$RatingScalesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$TemplatesTable, List<Template>>
  _templatesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.templates,
    aliasName: 'rating_scales__id__templates__scale_id',
  );

  $$TemplatesTableProcessedTableManager get templatesRefs {
    final manager = $$TemplatesTableTableManager(
      $_db,
      $_db.templates,
    ).filter((f) => f.scaleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_templatesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RatingScalesTableFilterComposer
    extends Composer<_$AppDatabase, $RatingScalesTable> {
  $$RatingScalesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get valuesJson => $composableBuilder(
    column: $table.valuesJson,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> templatesRefs(
    Expression<bool> Function($$TemplatesTableFilterComposer f) f,
  ) {
    final $$TemplatesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.templates,
      getReferencedColumn: (t) => t.scaleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TemplatesTableFilterComposer(
            $db: $db,
            $table: $db.templates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RatingScalesTableOrderingComposer
    extends Composer<_$AppDatabase, $RatingScalesTable> {
  $$RatingScalesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get valuesJson => $composableBuilder(
    column: $table.valuesJson,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RatingScalesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RatingScalesTable> {
  $$RatingScalesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get orgId =>
      $composableBuilder(column: $table.orgId, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get dirty =>
      $composableBuilder(column: $table.dirty, builder: (column) => column);

  GeneratedColumn<bool> get retired =>
      $composableBuilder(column: $table.retired, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get valuesJson => $composableBuilder(
    column: $table.valuesJson,
    builder: (column) => column,
  );

  Expression<T> templatesRefs<T extends Object>(
    Expression<T> Function($$TemplatesTableAnnotationComposer a) f,
  ) {
    final $$TemplatesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.templates,
      getReferencedColumn: (t) => t.scaleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TemplatesTableAnnotationComposer(
            $db: $db,
            $table: $db.templates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RatingScalesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RatingScalesTable,
          RatingScale,
          $$RatingScalesTableFilterComposer,
          $$RatingScalesTableOrderingComposer,
          $$RatingScalesTableAnnotationComposer,
          $$RatingScalesTableCreateCompanionBuilder,
          $$RatingScalesTableUpdateCompanionBuilder,
          (RatingScale, $$RatingScalesTableReferences),
          RatingScale,
          PrefetchHooks Function({bool templatesRefs})
        > {
  $$RatingScalesTableTableManager(_$AppDatabase db, $RatingScalesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RatingScalesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RatingScalesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RatingScalesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> orgId = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> valuesJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RatingScalesCompanion(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                name: name,
                valuesJson: valuesJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String orgId,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                required String name,
                required String valuesJson,
                Value<int> rowid = const Value.absent(),
              }) => RatingScalesCompanion.insert(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                name: name,
                valuesJson: valuesJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RatingScalesTable, RatingScale>(table),
                  $$RatingScalesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({templatesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (templatesRefs) db.templates],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (templatesRefs)
                    await $_getPrefetchedDataByColumns<
                      RatingScale,
                      $RatingScalesTable,
                      Template,
                      $TemplatesTable
                    >(
                      currentTable: table,
                      referencedTable: $$RatingScalesTableReferences
                          ._templatesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$RatingScalesTableReferences(
                            db,
                            table,
                            p0,
                          ).templatesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'scale_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$RatingScalesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RatingScalesTable,
      RatingScale,
      $$RatingScalesTableFilterComposer,
      $$RatingScalesTableOrderingComposer,
      $$RatingScalesTableAnnotationComposer,
      $$RatingScalesTableCreateCompanionBuilder,
      $$RatingScalesTableUpdateCompanionBuilder,
      (RatingScale, $$RatingScalesTableReferences),
      RatingScale,
      PrefetchHooks Function({bool templatesRefs})
    >;
typedef $$TemplatesTableCreateCompanionBuilder = TemplatesCompanion Function({
  required String id,
  required String orgId,
  Value<DateTime> updatedAt,
  Value<String?> deviceId,
  Value<bool> dirty,
  Value<bool> retired,
  required String templateKey,
  required int version,
  required String name,
  required String discipline,
  required String scaleId,
  Value<bool> published,
  Value<bool> optionalPack,
  Value<String> subjectType,
  Value<int> rowid,
});
typedef $$TemplatesTableUpdateCompanionBuilder = TemplatesCompanion Function({
  Value<String> id,
  Value<String> orgId,
  Value<DateTime> updatedAt,
  Value<String?> deviceId,
  Value<bool> dirty,
  Value<bool> retired,
  Value<String> templateKey,
  Value<int> version,
  Value<String> name,
  Value<String> discipline,
  Value<String> scaleId,
  Value<bool> published,
  Value<bool> optionalPack,
  Value<String> subjectType,
  Value<int> rowid,
});

final class $$TemplatesTableReferences
    extends BaseReferences<_$AppDatabase, $TemplatesTable, Template> {
  $$TemplatesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RatingScalesTable _scaleIdTable(_$AppDatabase db) =>
      db.ratingScales.createAlias('templates__scale_id__rating_scales__id');

  $$RatingScalesTableProcessedTableManager get scaleId {
    final $_column = $_itemColumn<String>('scale_id')!;

    final manager = $$RatingScalesTableTableManager(
      $_db,
      $_db.ratingScales,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_scaleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$TemplateCategoriesTable, List<TemplateCategory>>
  _templateCategoriesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.templateCategories,
        aliasName: 'templates__id__template_categories__template_id',
      );

  $$TemplateCategoriesTableProcessedTableManager get templateCategoriesRefs {
    final manager = $$TemplateCategoriesTableTableManager(
      $_db,
      $_db.templateCategories,
    ).filter((f) => f.templateId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _templateCategoriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ObservationsTable, List<Observation>>
  _observationsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.observations,
    aliasName: 'templates__id__observations__template_id',
  );

  $$ObservationsTableProcessedTableManager get observationsRefs {
    final manager = $$ObservationsTableTableManager(
      $_db,
      $_db.observations,
    ).filter((f) => f.templateId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_observationsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TemplatesTableFilterComposer
    extends Composer<_$AppDatabase, $TemplatesTable> {
  $$TemplatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get templateKey => $composableBuilder(
    column: $table.templateKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get discipline => $composableBuilder(
    column: $table.discipline,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get published => $composableBuilder(
    column: $table.published,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get optionalPack => $composableBuilder(
    column: $table.optionalPack,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subjectType => $composableBuilder(
    column: $table.subjectType,
    builder: (column) => ColumnFilters(column),
  );

  $$RatingScalesTableFilterComposer get scaleId {
    final $$RatingScalesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scaleId,
      referencedTable: $db.ratingScales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RatingScalesTableFilterComposer(
            $db: $db,
            $table: $db.ratingScales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> templateCategoriesRefs(
    Expression<bool> Function($$TemplateCategoriesTableFilterComposer f) f,
  ) {
    final $$TemplateCategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.templateCategories,
      getReferencedColumn: (t) => t.templateId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TemplateCategoriesTableFilterComposer(
            $db: $db,
            $table: $db.templateCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> observationsRefs(
    Expression<bool> Function($$ObservationsTableFilterComposer f) f,
  ) {
    final $$ObservationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.observations,
      getReferencedColumn: (t) => t.templateId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ObservationsTableFilterComposer(
            $db: $db,
            $table: $db.observations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TemplatesTableOrderingComposer
    extends Composer<_$AppDatabase, $TemplatesTable> {
  $$TemplatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get templateKey => $composableBuilder(
    column: $table.templateKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get discipline => $composableBuilder(
    column: $table.discipline,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get published => $composableBuilder(
    column: $table.published,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get optionalPack => $composableBuilder(
    column: $table.optionalPack,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subjectType => $composableBuilder(
    column: $table.subjectType,
    builder: (column) => ColumnOrderings(column),
  );

  $$RatingScalesTableOrderingComposer get scaleId {
    final $$RatingScalesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scaleId,
      referencedTable: $db.ratingScales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RatingScalesTableOrderingComposer(
            $db: $db,
            $table: $db.ratingScales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TemplatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $TemplatesTable> {
  $$TemplatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get orgId =>
      $composableBuilder(column: $table.orgId, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get dirty =>
      $composableBuilder(column: $table.dirty, builder: (column) => column);

  GeneratedColumn<bool> get retired =>
      $composableBuilder(column: $table.retired, builder: (column) => column);

  GeneratedColumn<String> get templateKey => $composableBuilder(
    column: $table.templateKey,
    builder: (column) => column,
  );

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get discipline => $composableBuilder(
    column: $table.discipline,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get published =>
      $composableBuilder(column: $table.published, builder: (column) => column);

  GeneratedColumn<bool> get optionalPack => $composableBuilder(
    column: $table.optionalPack,
    builder: (column) => column,
  );

  GeneratedColumn<String> get subjectType => $composableBuilder(
    column: $table.subjectType,
    builder: (column) => column,
  );

  $$RatingScalesTableAnnotationComposer get scaleId {
    final $$RatingScalesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scaleId,
      referencedTable: $db.ratingScales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RatingScalesTableAnnotationComposer(
            $db: $db,
            $table: $db.ratingScales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> templateCategoriesRefs<T extends Object>(
    Expression<T> Function($$TemplateCategoriesTableAnnotationComposer a) f,
  ) {
    final $$TemplateCategoriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.templateCategories,
          getReferencedColumn: (t) => t.templateId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TemplateCategoriesTableAnnotationComposer(
                $db: $db,
                $table: $db.templateCategories,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> observationsRefs<T extends Object>(
    Expression<T> Function($$ObservationsTableAnnotationComposer a) f,
  ) {
    final $$ObservationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.observations,
      getReferencedColumn: (t) => t.templateId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ObservationsTableAnnotationComposer(
            $db: $db,
            $table: $db.observations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TemplatesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TemplatesTable,
          Template,
          $$TemplatesTableFilterComposer,
          $$TemplatesTableOrderingComposer,
          $$TemplatesTableAnnotationComposer,
          $$TemplatesTableCreateCompanionBuilder,
          $$TemplatesTableUpdateCompanionBuilder,
          (Template, $$TemplatesTableReferences),
          Template,
          PrefetchHooks Function({
            bool scaleId,
            bool templateCategoriesRefs,
            bool observationsRefs,
          })
        > {
  $$TemplatesTableTableManager(_$AppDatabase db, $TemplatesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TemplatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TemplatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TemplatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> orgId = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                Value<String> templateKey = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> discipline = const Value.absent(),
                Value<String> scaleId = const Value.absent(),
                Value<bool> published = const Value.absent(),
                Value<bool> optionalPack = const Value.absent(),
                Value<String> subjectType = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TemplatesCompanion(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                templateKey: templateKey,
                version: version,
                name: name,
                discipline: discipline,
                scaleId: scaleId,
                published: published,
                optionalPack: optionalPack,
                subjectType: subjectType,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String orgId,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                required String templateKey,
                required int version,
                required String name,
                required String discipline,
                required String scaleId,
                Value<bool> published = const Value.absent(),
                Value<bool> optionalPack = const Value.absent(),
                Value<String> subjectType = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TemplatesCompanion.insert(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                templateKey: templateKey,
                version: version,
                name: name,
                discipline: discipline,
                scaleId: scaleId,
                published: published,
                optionalPack: optionalPack,
                subjectType: subjectType,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TemplatesTable, Template>(table),
                  $$TemplatesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                scaleId = false,
                templateCategoriesRefs = false,
                observationsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (templateCategoriesRefs) db.templateCategories,
                    if (observationsRefs) db.observations,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (scaleId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.scaleId,
                            referencedTable: $$TemplatesTableReferences
                                ._scaleIdTable(db),
                            referencedColumn: $$TemplatesTableReferences
                                ._scaleIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (templateCategoriesRefs)
                        await $_getPrefetchedDataByColumns<
                          Template,
                          $TemplatesTable,
                          TemplateCategory,
                          $TemplateCategoriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$TemplatesTableReferences
                              ._templateCategoriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TemplatesTableReferences(
                                db,
                                table,
                                p0,
                              ).templateCategoriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'template_id',
                          typedResults: items,
                        ),
                      if (observationsRefs)
                        await $_getPrefetchedDataByColumns<
                          Template,
                          $TemplatesTable,
                          Observation,
                          $ObservationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$TemplatesTableReferences
                              ._observationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TemplatesTableReferences(
                                db,
                                table,
                                p0,
                              ).observationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'template_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$TemplatesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TemplatesTable,
      Template,
      $$TemplatesTableFilterComposer,
      $$TemplatesTableOrderingComposer,
      $$TemplatesTableAnnotationComposer,
      $$TemplatesTableCreateCompanionBuilder,
      $$TemplatesTableUpdateCompanionBuilder,
      (Template, $$TemplatesTableReferences),
      Template,
      PrefetchHooks Function({
        bool scaleId,
        bool templateCategoriesRefs,
        bool observationsRefs,
      })
    >;
typedef $$TemplateCategoriesTableCreateCompanionBuilder =
    TemplateCategoriesCompanion Function({
      required String id,
      required String orgId,
      Value<DateTime> updatedAt,
      Value<String?> deviceId,
      Value<bool> dirty,
      Value<bool> retired,
      required String templateId,
      required String name,
      required int sortOrder,
      Value<int> rowid,
    });
typedef $$TemplateCategoriesTableUpdateCompanionBuilder =
    TemplateCategoriesCompanion Function({
      Value<String> id,
      Value<String> orgId,
      Value<DateTime> updatedAt,
      Value<String?> deviceId,
      Value<bool> dirty,
      Value<bool> retired,
      Value<String> templateId,
      Value<String> name,
      Value<int> sortOrder,
      Value<int> rowid,
    });

final class $$TemplateCategoriesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $TemplateCategoriesTable,
          TemplateCategory
        > {
  $$TemplateCategoriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TemplatesTable _templateIdTable(_$AppDatabase db) => db.templates
      .createAlias('template_categories__template_id__templates__id');

  $$TemplatesTableProcessedTableManager get templateId {
    final $_column = $_itemColumn<String>('template_id')!;

    final manager = $$TemplatesTableTableManager(
      $_db,
      $_db.templates,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_templateIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$TemplateItemsTable, List<TemplateItem>>
  _templateItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.templateItems,
    aliasName: 'template_categories__id__template_items__category_id',
  );

  $$TemplateItemsTableProcessedTableManager get templateItemsRefs {
    final manager = $$TemplateItemsTableTableManager(
      $_db,
      $_db.templateItems,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_templateItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TemplateCategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $TemplateCategoriesTable> {
  $$TemplateCategoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$TemplatesTableFilterComposer get templateId {
    final $$TemplatesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.templateId,
      referencedTable: $db.templates,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TemplatesTableFilterComposer(
            $db: $db,
            $table: $db.templates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> templateItemsRefs(
    Expression<bool> Function($$TemplateItemsTableFilterComposer f) f,
  ) {
    final $$TemplateItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.templateItems,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TemplateItemsTableFilterComposer(
            $db: $db,
            $table: $db.templateItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TemplateCategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $TemplateCategoriesTable> {
  $$TemplateCategoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$TemplatesTableOrderingComposer get templateId {
    final $$TemplatesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.templateId,
      referencedTable: $db.templates,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TemplatesTableOrderingComposer(
            $db: $db,
            $table: $db.templates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TemplateCategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $TemplateCategoriesTable> {
  $$TemplateCategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get orgId =>
      $composableBuilder(column: $table.orgId, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get dirty =>
      $composableBuilder(column: $table.dirty, builder: (column) => column);

  GeneratedColumn<bool> get retired =>
      $composableBuilder(column: $table.retired, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  $$TemplatesTableAnnotationComposer get templateId {
    final $$TemplatesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.templateId,
      referencedTable: $db.templates,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TemplatesTableAnnotationComposer(
            $db: $db,
            $table: $db.templates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> templateItemsRefs<T extends Object>(
    Expression<T> Function($$TemplateItemsTableAnnotationComposer a) f,
  ) {
    final $$TemplateItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.templateItems,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TemplateItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.templateItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TemplateCategoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TemplateCategoriesTable,
          TemplateCategory,
          $$TemplateCategoriesTableFilterComposer,
          $$TemplateCategoriesTableOrderingComposer,
          $$TemplateCategoriesTableAnnotationComposer,
          $$TemplateCategoriesTableCreateCompanionBuilder,
          $$TemplateCategoriesTableUpdateCompanionBuilder,
          (TemplateCategory, $$TemplateCategoriesTableReferences),
          TemplateCategory,
          PrefetchHooks Function({bool templateId, bool templateItemsRefs})
        > {
  $$TemplateCategoriesTableTableManager(
    _$AppDatabase db,
    $TemplateCategoriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TemplateCategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TemplateCategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TemplateCategoriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> orgId = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                Value<String> templateId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TemplateCategoriesCompanion(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                templateId: templateId,
                name: name,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String orgId,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                required String templateId,
                required String name,
                required int sortOrder,
                Value<int> rowid = const Value.absent(),
              }) => TemplateCategoriesCompanion.insert(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                templateId: templateId,
                name: name,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TemplateCategoriesTable, TemplateCategory>(
                    table,
                  ),
                  $$TemplateCategoriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({templateId = false, templateItemsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (templateItemsRefs) db.templateItems,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (templateId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.templateId,
                            referencedTable: $$TemplateCategoriesTableReferences
                                ._templateIdTable(db),
                            referencedColumn:
                                $$TemplateCategoriesTableReferences
                                    ._templateIdTable(db)
                                    .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (templateItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          TemplateCategory,
                          $TemplateCategoriesTable,
                          TemplateItem,
                          $TemplateItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$TemplateCategoriesTableReferences
                              ._templateItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TemplateCategoriesTableReferences(
                                db,
                                table,
                                p0,
                              ).templateItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'category_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$TemplateCategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TemplateCategoriesTable,
      TemplateCategory,
      $$TemplateCategoriesTableFilterComposer,
      $$TemplateCategoriesTableOrderingComposer,
      $$TemplateCategoriesTableAnnotationComposer,
      $$TemplateCategoriesTableCreateCompanionBuilder,
      $$TemplateCategoriesTableUpdateCompanionBuilder,
      (TemplateCategory, $$TemplateCategoriesTableReferences),
      TemplateCategory,
      PrefetchHooks Function({bool templateId, bool templateItemsRefs})
    >;
typedef $$TemplateItemsTableCreateCompanionBuilder =
    TemplateItemsCompanion Function({
      required String id,
      required String orgId,
      Value<DateTime> updatedAt,
      Value<String?> deviceId,
      Value<bool> dirty,
      Value<bool> retired,
      required String categoryId,
      required String itemKey,
      required String name,
      Value<String?> uniformat,
      Value<String?> helpText,
      Value<int> noteRequiredAtOrBelow,
      Value<double?> defaultCost,
      Value<double> weight,
      required int sortOrder,
      Value<int> rowid,
    });
typedef $$TemplateItemsTableUpdateCompanionBuilder =
    TemplateItemsCompanion Function({
      Value<String> id,
      Value<String> orgId,
      Value<DateTime> updatedAt,
      Value<String?> deviceId,
      Value<bool> dirty,
      Value<bool> retired,
      Value<String> categoryId,
      Value<String> itemKey,
      Value<String> name,
      Value<String?> uniformat,
      Value<String?> helpText,
      Value<int> noteRequiredAtOrBelow,
      Value<double?> defaultCost,
      Value<double> weight,
      Value<int> sortOrder,
      Value<int> rowid,
    });

final class $$TemplateItemsTableReferences
    extends BaseReferences<_$AppDatabase, $TemplateItemsTable, TemplateItem> {
  $$TemplateItemsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TemplateCategoriesTable _categoryIdTable(_$AppDatabase db) => db
      .templateCategories
      .createAlias('template_items__category_id__template_categories__id');

  $$TemplateCategoriesTableProcessedTableManager get categoryId {
    final $_column = $_itemColumn<String>('category_id')!;

    final manager = $$TemplateCategoriesTableTableManager(
      $_db,
      $_db.templateCategories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TemplateItemsTableFilterComposer
    extends Composer<_$AppDatabase, $TemplateItemsTable> {
  $$TemplateItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemKey => $composableBuilder(
    column: $table.itemKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uniformat => $composableBuilder(
    column: $table.uniformat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get helpText => $composableBuilder(
    column: $table.helpText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get noteRequiredAtOrBelow => $composableBuilder(
    column: $table.noteRequiredAtOrBelow,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get defaultCost => $composableBuilder(
    column: $table.defaultCost,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weight => $composableBuilder(
    column: $table.weight,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$TemplateCategoriesTableFilterComposer get categoryId {
    final $$TemplateCategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.templateCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TemplateCategoriesTableFilterComposer(
            $db: $db,
            $table: $db.templateCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TemplateItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $TemplateItemsTable> {
  $$TemplateItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemKey => $composableBuilder(
    column: $table.itemKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uniformat => $composableBuilder(
    column: $table.uniformat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get helpText => $composableBuilder(
    column: $table.helpText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get noteRequiredAtOrBelow => $composableBuilder(
    column: $table.noteRequiredAtOrBelow,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get defaultCost => $composableBuilder(
    column: $table.defaultCost,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weight => $composableBuilder(
    column: $table.weight,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$TemplateCategoriesTableOrderingComposer get categoryId {
    final $$TemplateCategoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.templateCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TemplateCategoriesTableOrderingComposer(
            $db: $db,
            $table: $db.templateCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TemplateItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TemplateItemsTable> {
  $$TemplateItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get orgId =>
      $composableBuilder(column: $table.orgId, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get dirty =>
      $composableBuilder(column: $table.dirty, builder: (column) => column);

  GeneratedColumn<bool> get retired =>
      $composableBuilder(column: $table.retired, builder: (column) => column);

  GeneratedColumn<String> get itemKey =>
      $composableBuilder(column: $table.itemKey, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get uniformat =>
      $composableBuilder(column: $table.uniformat, builder: (column) => column);

  GeneratedColumn<String> get helpText =>
      $composableBuilder(column: $table.helpText, builder: (column) => column);

  GeneratedColumn<int> get noteRequiredAtOrBelow => $composableBuilder(
    column: $table.noteRequiredAtOrBelow,
    builder: (column) => column,
  );

  GeneratedColumn<double> get defaultCost => $composableBuilder(
    column: $table.defaultCost,
    builder: (column) => column,
  );

  GeneratedColumn<double> get weight =>
      $composableBuilder(column: $table.weight, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  $$TemplateCategoriesTableAnnotationComposer get categoryId {
    final $$TemplateCategoriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.categoryId,
          referencedTable: $db.templateCategories,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TemplateCategoriesTableAnnotationComposer(
                $db: $db,
                $table: $db.templateCategories,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$TemplateItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TemplateItemsTable,
          TemplateItem,
          $$TemplateItemsTableFilterComposer,
          $$TemplateItemsTableOrderingComposer,
          $$TemplateItemsTableAnnotationComposer,
          $$TemplateItemsTableCreateCompanionBuilder,
          $$TemplateItemsTableUpdateCompanionBuilder,
          (TemplateItem, $$TemplateItemsTableReferences),
          TemplateItem,
          PrefetchHooks Function({bool categoryId})
        > {
  $$TemplateItemsTableTableManager(_$AppDatabase db, $TemplateItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TemplateItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TemplateItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TemplateItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> orgId = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                Value<String> categoryId = const Value.absent(),
                Value<String> itemKey = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> uniformat = const Value.absent(),
                Value<String?> helpText = const Value.absent(),
                Value<int> noteRequiredAtOrBelow = const Value.absent(),
                Value<double?> defaultCost = const Value.absent(),
                Value<double> weight = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TemplateItemsCompanion(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                categoryId: categoryId,
                itemKey: itemKey,
                name: name,
                uniformat: uniformat,
                helpText: helpText,
                noteRequiredAtOrBelow: noteRequiredAtOrBelow,
                defaultCost: defaultCost,
                weight: weight,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String orgId,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                required String categoryId,
                required String itemKey,
                required String name,
                Value<String?> uniformat = const Value.absent(),
                Value<String?> helpText = const Value.absent(),
                Value<int> noteRequiredAtOrBelow = const Value.absent(),
                Value<double?> defaultCost = const Value.absent(),
                Value<double> weight = const Value.absent(),
                required int sortOrder,
                Value<int> rowid = const Value.absent(),
              }) => TemplateItemsCompanion.insert(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                categoryId: categoryId,
                itemKey: itemKey,
                name: name,
                uniformat: uniformat,
                helpText: helpText,
                noteRequiredAtOrBelow: noteRequiredAtOrBelow,
                defaultCost: defaultCost,
                weight: weight,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TemplateItemsTable, TemplateItem>(table),
                  $$TemplateItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({categoryId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (categoryId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.categoryId,
                        referencedTable: $$TemplateItemsTableReferences
                            ._categoryIdTable(db),
                        referencedColumn: $$TemplateItemsTableReferences
                            ._categoryIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$TemplateItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TemplateItemsTable,
      TemplateItem,
      $$TemplateItemsTableFilterComposer,
      $$TemplateItemsTableOrderingComposer,
      $$TemplateItemsTableAnnotationComposer,
      $$TemplateItemsTableCreateCompanionBuilder,
      $$TemplateItemsTableUpdateCompanionBuilder,
      (TemplateItem, $$TemplateItemsTableReferences),
      TemplateItem,
      PrefetchHooks Function({bool categoryId})
    >;
typedef $$ParameterAssignmentsTableCreateCompanionBuilder =
    ParameterAssignmentsCompanion Function({
      required String id,
      required String orgId,
      Value<DateTime> updatedAt,
      Value<String?> deviceId,
      Value<bool> dirty,
      Value<bool> retired,
      required String level,
      required String targetId,
      required String templateKey,
      Value<bool> requiredFlag,
      Value<bool> inherit,
      Value<int> rowid,
    });
typedef $$ParameterAssignmentsTableUpdateCompanionBuilder =
    ParameterAssignmentsCompanion Function({
      Value<String> id,
      Value<String> orgId,
      Value<DateTime> updatedAt,
      Value<String?> deviceId,
      Value<bool> dirty,
      Value<bool> retired,
      Value<String> level,
      Value<String> targetId,
      Value<String> templateKey,
      Value<bool> requiredFlag,
      Value<bool> inherit,
      Value<int> rowid,
    });

class $$ParameterAssignmentsTableFilterComposer
    extends Composer<_$AppDatabase, $ParameterAssignmentsTable> {
  $$ParameterAssignmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetId => $composableBuilder(
    column: $table.targetId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get templateKey => $composableBuilder(
    column: $table.templateKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get requiredFlag => $composableBuilder(
    column: $table.requiredFlag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get inherit => $composableBuilder(
    column: $table.inherit,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ParameterAssignmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $ParameterAssignmentsTable> {
  $$ParameterAssignmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetId => $composableBuilder(
    column: $table.targetId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get templateKey => $composableBuilder(
    column: $table.templateKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get requiredFlag => $composableBuilder(
    column: $table.requiredFlag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get inherit => $composableBuilder(
    column: $table.inherit,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ParameterAssignmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ParameterAssignmentsTable> {
  $$ParameterAssignmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get orgId =>
      $composableBuilder(column: $table.orgId, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get dirty =>
      $composableBuilder(column: $table.dirty, builder: (column) => column);

  GeneratedColumn<bool> get retired =>
      $composableBuilder(column: $table.retired, builder: (column) => column);

  GeneratedColumn<String> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumn<String> get targetId =>
      $composableBuilder(column: $table.targetId, builder: (column) => column);

  GeneratedColumn<String> get templateKey => $composableBuilder(
    column: $table.templateKey,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get requiredFlag => $composableBuilder(
    column: $table.requiredFlag,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get inherit =>
      $composableBuilder(column: $table.inherit, builder: (column) => column);
}

class $$ParameterAssignmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ParameterAssignmentsTable,
          ParameterAssignment,
          $$ParameterAssignmentsTableFilterComposer,
          $$ParameterAssignmentsTableOrderingComposer,
          $$ParameterAssignmentsTableAnnotationComposer,
          $$ParameterAssignmentsTableCreateCompanionBuilder,
          $$ParameterAssignmentsTableUpdateCompanionBuilder,
          (
            ParameterAssignment,
            BaseReferences<
              _$AppDatabase,
              $ParameterAssignmentsTable,
              ParameterAssignment
            >,
          ),
          ParameterAssignment,
          PrefetchHooks Function()
        > {
  $$ParameterAssignmentsTableTableManager(
    _$AppDatabase db,
    $ParameterAssignmentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ParameterAssignmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ParameterAssignmentsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ParameterAssignmentsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> orgId = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                Value<String> level = const Value.absent(),
                Value<String> targetId = const Value.absent(),
                Value<String> templateKey = const Value.absent(),
                Value<bool> requiredFlag = const Value.absent(),
                Value<bool> inherit = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ParameterAssignmentsCompanion(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                level: level,
                targetId: targetId,
                templateKey: templateKey,
                requiredFlag: requiredFlag,
                inherit: inherit,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String orgId,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                required String level,
                required String targetId,
                required String templateKey,
                Value<bool> requiredFlag = const Value.absent(),
                Value<bool> inherit = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ParameterAssignmentsCompanion.insert(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                level: level,
                targetId: targetId,
                templateKey: templateKey,
                requiredFlag: requiredFlag,
                inherit: inherit,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ParameterAssignmentsTable, ParameterAssignment>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $ParameterAssignmentsTable,
                    ParameterAssignment
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ParameterAssignmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ParameterAssignmentsTable,
      ParameterAssignment,
      $$ParameterAssignmentsTableFilterComposer,
      $$ParameterAssignmentsTableOrderingComposer,
      $$ParameterAssignmentsTableAnnotationComposer,
      $$ParameterAssignmentsTableCreateCompanionBuilder,
      $$ParameterAssignmentsTableUpdateCompanionBuilder,
      (
        ParameterAssignment,
        BaseReferences<
          _$AppDatabase,
          $ParameterAssignmentsTable,
          ParameterAssignment
        >,
      ),
      ParameterAssignment,
      PrefetchHooks Function()
    >;
typedef $$SurveysTableCreateCompanionBuilder = SurveysCompanion Function({
  required String id,
  required String orgId,
  Value<DateTime> updatedAt,
  Value<String?> deviceId,
  Value<bool> dirty,
  Value<bool> retired,
  Value<String?> projectId,
  required String scopeLevel,
  required String scopeId,
  required String name,
  required String surveyorId,
  Value<String> status,
  required DateTime surveyDate,
  Value<int> rowid,
});
typedef $$SurveysTableUpdateCompanionBuilder = SurveysCompanion Function({
  Value<String> id,
  Value<String> orgId,
  Value<DateTime> updatedAt,
  Value<String?> deviceId,
  Value<bool> dirty,
  Value<bool> retired,
  Value<String?> projectId,
  Value<String> scopeLevel,
  Value<String> scopeId,
  Value<String> name,
  Value<String> surveyorId,
  Value<String> status,
  Value<DateTime> surveyDate,
  Value<int> rowid,
});

final class $$SurveysTableReferences
    extends BaseReferences<_$AppDatabase, $SurveysTable, Survey> {
  $$SurveysTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ObservationsTable, List<Observation>>
  _observationsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.observations,
    aliasName: 'surveys__id__observations__survey_id',
  );

  $$ObservationsTableProcessedTableManager get observationsRefs {
    final manager = $$ObservationsTableTableManager(
      $_db,
      $_db.observations,
    ).filter((f) => f.surveyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_observationsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PhotosTable, List<Photo>> _photosRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.photos,
    aliasName: 'surveys__id__photos__survey_id',
  );

  $$PhotosTableProcessedTableManager get photosRefs {
    final manager = $$PhotosTableTableManager(
      $_db,
      $_db.photos,
    ).filter((f) => f.surveyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_photosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SurveysTableFilterComposer
    extends Composer<_$AppDatabase, $SurveysTable> {
  $$SurveysTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get projectId => $composableBuilder(
    column: $table.projectId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scopeLevel => $composableBuilder(
    column: $table.scopeLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scopeId => $composableBuilder(
    column: $table.scopeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get surveyorId => $composableBuilder(
    column: $table.surveyorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get surveyDate => $composableBuilder(
    column: $table.surveyDate,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> observationsRefs(
    Expression<bool> Function($$ObservationsTableFilterComposer f) f,
  ) {
    final $$ObservationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.observations,
      getReferencedColumn: (t) => t.surveyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ObservationsTableFilterComposer(
            $db: $db,
            $table: $db.observations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> photosRefs(
    Expression<bool> Function($$PhotosTableFilterComposer f) f,
  ) {
    final $$PhotosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.photos,
      getReferencedColumn: (t) => t.surveyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhotosTableFilterComposer(
            $db: $db,
            $table: $db.photos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SurveysTableOrderingComposer
    extends Composer<_$AppDatabase, $SurveysTable> {
  $$SurveysTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get projectId => $composableBuilder(
    column: $table.projectId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scopeLevel => $composableBuilder(
    column: $table.scopeLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scopeId => $composableBuilder(
    column: $table.scopeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get surveyorId => $composableBuilder(
    column: $table.surveyorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get surveyDate => $composableBuilder(
    column: $table.surveyDate,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SurveysTableAnnotationComposer
    extends Composer<_$AppDatabase, $SurveysTable> {
  $$SurveysTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get orgId =>
      $composableBuilder(column: $table.orgId, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get dirty =>
      $composableBuilder(column: $table.dirty, builder: (column) => column);

  GeneratedColumn<bool> get retired =>
      $composableBuilder(column: $table.retired, builder: (column) => column);

  GeneratedColumn<String> get projectId =>
      $composableBuilder(column: $table.projectId, builder: (column) => column);

  GeneratedColumn<String> get scopeLevel => $composableBuilder(
    column: $table.scopeLevel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scopeId =>
      $composableBuilder(column: $table.scopeId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get surveyorId => $composableBuilder(
    column: $table.surveyorId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get surveyDate => $composableBuilder(
    column: $table.surveyDate,
    builder: (column) => column,
  );

  Expression<T> observationsRefs<T extends Object>(
    Expression<T> Function($$ObservationsTableAnnotationComposer a) f,
  ) {
    final $$ObservationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.observations,
      getReferencedColumn: (t) => t.surveyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ObservationsTableAnnotationComposer(
            $db: $db,
            $table: $db.observations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> photosRefs<T extends Object>(
    Expression<T> Function($$PhotosTableAnnotationComposer a) f,
  ) {
    final $$PhotosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.photos,
      getReferencedColumn: (t) => t.surveyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhotosTableAnnotationComposer(
            $db: $db,
            $table: $db.photos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SurveysTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SurveysTable,
          Survey,
          $$SurveysTableFilterComposer,
          $$SurveysTableOrderingComposer,
          $$SurveysTableAnnotationComposer,
          $$SurveysTableCreateCompanionBuilder,
          $$SurveysTableUpdateCompanionBuilder,
          (Survey, $$SurveysTableReferences),
          Survey,
          PrefetchHooks Function({bool observationsRefs, bool photosRefs})
        > {
  $$SurveysTableTableManager(_$AppDatabase db, $SurveysTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SurveysTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SurveysTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SurveysTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> orgId = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                Value<String?> projectId = const Value.absent(),
                Value<String> scopeLevel = const Value.absent(),
                Value<String> scopeId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> surveyorId = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> surveyDate = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SurveysCompanion(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                projectId: projectId,
                scopeLevel: scopeLevel,
                scopeId: scopeId,
                name: name,
                surveyorId: surveyorId,
                status: status,
                surveyDate: surveyDate,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String orgId,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                Value<String?> projectId = const Value.absent(),
                required String scopeLevel,
                required String scopeId,
                required String name,
                required String surveyorId,
                Value<String> status = const Value.absent(),
                required DateTime surveyDate,
                Value<int> rowid = const Value.absent(),
              }) => SurveysCompanion.insert(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                projectId: projectId,
                scopeLevel: scopeLevel,
                scopeId: scopeId,
                name: name,
                surveyorId: surveyorId,
                status: status,
                surveyDate: surveyDate,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SurveysTable, Survey>(table),
                  $$SurveysTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({observationsRefs = false, photosRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (observationsRefs) db.observations,
                    if (photosRefs) db.photos,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (observationsRefs)
                        await $_getPrefetchedDataByColumns<
                          Survey,
                          $SurveysTable,
                          Observation,
                          $ObservationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SurveysTableReferences
                              ._observationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SurveysTableReferences(
                                db,
                                table,
                                p0,
                              ).observationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'survey_id',
                          typedResults: items,
                        ),
                      if (photosRefs)
                        await $_getPrefetchedDataByColumns<
                          Survey,
                          $SurveysTable,
                          Photo,
                          $PhotosTable
                        >(
                          currentTable: table,
                          referencedTable: $$SurveysTableReferences
                              ._photosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SurveysTableReferences(
                                db,
                                table,
                                p0,
                              ).photosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'survey_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SurveysTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SurveysTable,
      Survey,
      $$SurveysTableFilterComposer,
      $$SurveysTableOrderingComposer,
      $$SurveysTableAnnotationComposer,
      $$SurveysTableCreateCompanionBuilder,
      $$SurveysTableUpdateCompanionBuilder,
      (Survey, $$SurveysTableReferences),
      Survey,
      PrefetchHooks Function({bool observationsRefs, bool photosRefs})
    >;
typedef $$ObservationsTableCreateCompanionBuilder =
    ObservationsCompanion Function({
      required String id,
      required String orgId,
      Value<DateTime> updatedAt,
      Value<String?> deviceId,
      Value<bool> dirty,
      Value<bool> retired,
      required String surveyId,
      required String locationLevel,
      required String locationId,
      required String templateId,
      required String itemKey,
      Value<int?> rating,
      Value<double?> quantity,
      Value<String?> priority,
      Value<String?> action,
      Value<double?> cost,
      Value<String?> note,
      Value<int> rowid,
    });
typedef $$ObservationsTableUpdateCompanionBuilder =
    ObservationsCompanion Function({
      Value<String> id,
      Value<String> orgId,
      Value<DateTime> updatedAt,
      Value<String?> deviceId,
      Value<bool> dirty,
      Value<bool> retired,
      Value<String> surveyId,
      Value<String> locationLevel,
      Value<String> locationId,
      Value<String> templateId,
      Value<String> itemKey,
      Value<int?> rating,
      Value<double?> quantity,
      Value<String?> priority,
      Value<String?> action,
      Value<double?> cost,
      Value<String?> note,
      Value<int> rowid,
    });

final class $$ObservationsTableReferences
    extends BaseReferences<_$AppDatabase, $ObservationsTable, Observation> {
  $$ObservationsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SurveysTable _surveyIdTable(_$AppDatabase db) =>
      db.surveys.createAlias('observations__survey_id__surveys__id');

  $$SurveysTableProcessedTableManager get surveyId {
    final $_column = $_itemColumn<String>('survey_id')!;

    final manager = $$SurveysTableTableManager(
      $_db,
      $_db.surveys,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_surveyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $TemplatesTable _templateIdTable(_$AppDatabase db) =>
      db.templates.createAlias('observations__template_id__templates__id');

  $$TemplatesTableProcessedTableManager get templateId {
    final $_column = $_itemColumn<String>('template_id')!;

    final manager = $$TemplatesTableTableManager(
      $_db,
      $_db.templates,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_templateIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ObservationsTableFilterComposer
    extends Composer<_$AppDatabase, $ObservationsTable> {
  $$ObservationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get locationLevel => $composableBuilder(
    column: $table.locationLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get locationId => $composableBuilder(
    column: $table.locationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemKey => $composableBuilder(
    column: $table.itemKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cost => $composableBuilder(
    column: $table.cost,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  $$SurveysTableFilterComposer get surveyId {
    final $$SurveysTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.surveyId,
      referencedTable: $db.surveys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveysTableFilterComposer(
            $db: $db,
            $table: $db.surveys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TemplatesTableFilterComposer get templateId {
    final $$TemplatesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.templateId,
      referencedTable: $db.templates,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TemplatesTableFilterComposer(
            $db: $db,
            $table: $db.templates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ObservationsTableOrderingComposer
    extends Composer<_$AppDatabase, $ObservationsTable> {
  $$ObservationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get locationLevel => $composableBuilder(
    column: $table.locationLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get locationId => $composableBuilder(
    column: $table.locationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemKey => $composableBuilder(
    column: $table.itemKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cost => $composableBuilder(
    column: $table.cost,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  $$SurveysTableOrderingComposer get surveyId {
    final $$SurveysTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.surveyId,
      referencedTable: $db.surveys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveysTableOrderingComposer(
            $db: $db,
            $table: $db.surveys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TemplatesTableOrderingComposer get templateId {
    final $$TemplatesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.templateId,
      referencedTable: $db.templates,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TemplatesTableOrderingComposer(
            $db: $db,
            $table: $db.templates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ObservationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ObservationsTable> {
  $$ObservationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get orgId =>
      $composableBuilder(column: $table.orgId, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get dirty =>
      $composableBuilder(column: $table.dirty, builder: (column) => column);

  GeneratedColumn<bool> get retired =>
      $composableBuilder(column: $table.retired, builder: (column) => column);

  GeneratedColumn<String> get locationLevel => $composableBuilder(
    column: $table.locationLevel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get locationId => $composableBuilder(
    column: $table.locationId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get itemKey =>
      $composableBuilder(column: $table.itemKey, builder: (column) => column);

  GeneratedColumn<int> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  GeneratedColumn<double> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<String> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  GeneratedColumn<String> get action =>
      $composableBuilder(column: $table.action, builder: (column) => column);

  GeneratedColumn<double> get cost =>
      $composableBuilder(column: $table.cost, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  $$SurveysTableAnnotationComposer get surveyId {
    final $$SurveysTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.surveyId,
      referencedTable: $db.surveys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveysTableAnnotationComposer(
            $db: $db,
            $table: $db.surveys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TemplatesTableAnnotationComposer get templateId {
    final $$TemplatesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.templateId,
      referencedTable: $db.templates,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TemplatesTableAnnotationComposer(
            $db: $db,
            $table: $db.templates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ObservationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ObservationsTable,
          Observation,
          $$ObservationsTableFilterComposer,
          $$ObservationsTableOrderingComposer,
          $$ObservationsTableAnnotationComposer,
          $$ObservationsTableCreateCompanionBuilder,
          $$ObservationsTableUpdateCompanionBuilder,
          (Observation, $$ObservationsTableReferences),
          Observation,
          PrefetchHooks Function({bool surveyId, bool templateId})
        > {
  $$ObservationsTableTableManager(_$AppDatabase db, $ObservationsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ObservationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ObservationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ObservationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> orgId = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                Value<String> surveyId = const Value.absent(),
                Value<String> locationLevel = const Value.absent(),
                Value<String> locationId = const Value.absent(),
                Value<String> templateId = const Value.absent(),
                Value<String> itemKey = const Value.absent(),
                Value<int?> rating = const Value.absent(),
                Value<double?> quantity = const Value.absent(),
                Value<String?> priority = const Value.absent(),
                Value<String?> action = const Value.absent(),
                Value<double?> cost = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ObservationsCompanion(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                surveyId: surveyId,
                locationLevel: locationLevel,
                locationId: locationId,
                templateId: templateId,
                itemKey: itemKey,
                rating: rating,
                quantity: quantity,
                priority: priority,
                action: action,
                cost: cost,
                note: note,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String orgId,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                required String surveyId,
                required String locationLevel,
                required String locationId,
                required String templateId,
                required String itemKey,
                Value<int?> rating = const Value.absent(),
                Value<double?> quantity = const Value.absent(),
                Value<String?> priority = const Value.absent(),
                Value<String?> action = const Value.absent(),
                Value<double?> cost = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ObservationsCompanion.insert(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                surveyId: surveyId,
                locationLevel: locationLevel,
                locationId: locationId,
                templateId: templateId,
                itemKey: itemKey,
                rating: rating,
                quantity: quantity,
                priority: priority,
                action: action,
                cost: cost,
                note: note,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ObservationsTable, Observation>(table),
                  $$ObservationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({surveyId = false, templateId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (surveyId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.surveyId,
                        referencedTable: $$ObservationsTableReferences
                            ._surveyIdTable(db),
                        referencedColumn: $$ObservationsTableReferences
                            ._surveyIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (templateId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.templateId,
                        referencedTable: $$ObservationsTableReferences
                            ._templateIdTable(db),
                        referencedColumn: $$ObservationsTableReferences
                            ._templateIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ObservationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ObservationsTable,
      Observation,
      $$ObservationsTableFilterComposer,
      $$ObservationsTableOrderingComposer,
      $$ObservationsTableAnnotationComposer,
      $$ObservationsTableCreateCompanionBuilder,
      $$ObservationsTableUpdateCompanionBuilder,
      (Observation, $$ObservationsTableReferences),
      Observation,
      PrefetchHooks Function({bool surveyId, bool templateId})
    >;
typedef $$PhotosTableCreateCompanionBuilder = PhotosCompanion Function({
  required String id,
  required String orgId,
  Value<DateTime> updatedAt,
  Value<String?> deviceId,
  Value<bool> dirty,
  Value<bool> retired,
  required String surveyId,
  required String roomId,
  Value<String?> templateId,
  Value<String?> itemKey,
  Value<String?> assetId,
  Value<String?> caption,
  required String takenBy,
  required DateTime takenAt,
  Value<String> localPath,
  required String remotePath,
  Value<bool> uploaded,
  Value<int?> width,
  Value<int?> height,
  Value<int> rowid,
});
typedef $$PhotosTableUpdateCompanionBuilder = PhotosCompanion Function({
  Value<String> id,
  Value<String> orgId,
  Value<DateTime> updatedAt,
  Value<String?> deviceId,
  Value<bool> dirty,
  Value<bool> retired,
  Value<String> surveyId,
  Value<String> roomId,
  Value<String?> templateId,
  Value<String?> itemKey,
  Value<String?> assetId,
  Value<String?> caption,
  Value<String> takenBy,
  Value<DateTime> takenAt,
  Value<String> localPath,
  Value<String> remotePath,
  Value<bool> uploaded,
  Value<int?> width,
  Value<int?> height,
  Value<int> rowid,
});

final class $$PhotosTableReferences
    extends BaseReferences<_$AppDatabase, $PhotosTable, Photo> {
  $$PhotosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SurveysTable _surveyIdTable(_$AppDatabase db) =>
      db.surveys.createAlias('photos__survey_id__surveys__id');

  $$SurveysTableProcessedTableManager get surveyId {
    final $_column = $_itemColumn<String>('survey_id')!;

    final manager = $$SurveysTableTableManager(
      $_db,
      $_db.surveys,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_surveyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $RoomsTable _roomIdTable(_$AppDatabase db) =>
      db.rooms.createAlias('photos__room_id__rooms__id');

  $$RoomsTableProcessedTableManager get roomId {
    final $_column = $_itemColumn<String>('room_id')!;

    final manager = $$RoomsTableTableManager(
      $_db,
      $_db.rooms,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_roomIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PhotosTableFilterComposer
    extends Composer<_$AppDatabase, $PhotosTable> {
  $$PhotosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get templateId => $composableBuilder(
    column: $table.templateId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemKey => $composableBuilder(
    column: $table.itemKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get assetId => $composableBuilder(
    column: $table.assetId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get caption => $composableBuilder(
    column: $table.caption,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get takenBy => $composableBuilder(
    column: $table.takenBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localPath => $composableBuilder(
    column: $table.localPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remotePath => $composableBuilder(
    column: $table.remotePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get uploaded => $composableBuilder(
    column: $table.uploaded,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get width => $composableBuilder(
    column: $table.width,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get height => $composableBuilder(
    column: $table.height,
    builder: (column) => ColumnFilters(column),
  );

  $$SurveysTableFilterComposer get surveyId {
    final $$SurveysTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.surveyId,
      referencedTable: $db.surveys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveysTableFilterComposer(
            $db: $db,
            $table: $db.surveys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RoomsTableFilterComposer get roomId {
    final $$RoomsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableFilterComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PhotosTableOrderingComposer
    extends Composer<_$AppDatabase, $PhotosTable> {
  $$PhotosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get templateId => $composableBuilder(
    column: $table.templateId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemKey => $composableBuilder(
    column: $table.itemKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get assetId => $composableBuilder(
    column: $table.assetId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get caption => $composableBuilder(
    column: $table.caption,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get takenBy => $composableBuilder(
    column: $table.takenBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localPath => $composableBuilder(
    column: $table.localPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remotePath => $composableBuilder(
    column: $table.remotePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get uploaded => $composableBuilder(
    column: $table.uploaded,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get width => $composableBuilder(
    column: $table.width,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get height => $composableBuilder(
    column: $table.height,
    builder: (column) => ColumnOrderings(column),
  );

  $$SurveysTableOrderingComposer get surveyId {
    final $$SurveysTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.surveyId,
      referencedTable: $db.surveys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveysTableOrderingComposer(
            $db: $db,
            $table: $db.surveys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RoomsTableOrderingComposer get roomId {
    final $$RoomsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableOrderingComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PhotosTableAnnotationComposer
    extends Composer<_$AppDatabase, $PhotosTable> {
  $$PhotosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get orgId =>
      $composableBuilder(column: $table.orgId, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get dirty =>
      $composableBuilder(column: $table.dirty, builder: (column) => column);

  GeneratedColumn<bool> get retired =>
      $composableBuilder(column: $table.retired, builder: (column) => column);

  GeneratedColumn<String> get templateId => $composableBuilder(
    column: $table.templateId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get itemKey =>
      $composableBuilder(column: $table.itemKey, builder: (column) => column);

  GeneratedColumn<String> get assetId =>
      $composableBuilder(column: $table.assetId, builder: (column) => column);

  GeneratedColumn<String> get caption =>
      $composableBuilder(column: $table.caption, builder: (column) => column);

  GeneratedColumn<String> get takenBy =>
      $composableBuilder(column: $table.takenBy, builder: (column) => column);

  GeneratedColumn<DateTime> get takenAt =>
      $composableBuilder(column: $table.takenAt, builder: (column) => column);

  GeneratedColumn<String> get localPath =>
      $composableBuilder(column: $table.localPath, builder: (column) => column);

  GeneratedColumn<String> get remotePath => $composableBuilder(
    column: $table.remotePath,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get uploaded =>
      $composableBuilder(column: $table.uploaded, builder: (column) => column);

  GeneratedColumn<int> get width =>
      $composableBuilder(column: $table.width, builder: (column) => column);

  GeneratedColumn<int> get height =>
      $composableBuilder(column: $table.height, builder: (column) => column);

  $$SurveysTableAnnotationComposer get surveyId {
    final $$SurveysTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.surveyId,
      referencedTable: $db.surveys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveysTableAnnotationComposer(
            $db: $db,
            $table: $db.surveys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RoomsTableAnnotationComposer get roomId {
    final $$RoomsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableAnnotationComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PhotosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PhotosTable,
          Photo,
          $$PhotosTableFilterComposer,
          $$PhotosTableOrderingComposer,
          $$PhotosTableAnnotationComposer,
          $$PhotosTableCreateCompanionBuilder,
          $$PhotosTableUpdateCompanionBuilder,
          (Photo, $$PhotosTableReferences),
          Photo,
          PrefetchHooks Function({bool surveyId, bool roomId})
        > {
  $$PhotosTableTableManager(_$AppDatabase db, $PhotosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PhotosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PhotosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PhotosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> orgId = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                Value<String> surveyId = const Value.absent(),
                Value<String> roomId = const Value.absent(),
                Value<String?> templateId = const Value.absent(),
                Value<String?> itemKey = const Value.absent(),
                Value<String?> assetId = const Value.absent(),
                Value<String?> caption = const Value.absent(),
                Value<String> takenBy = const Value.absent(),
                Value<DateTime> takenAt = const Value.absent(),
                Value<String> localPath = const Value.absent(),
                Value<String> remotePath = const Value.absent(),
                Value<bool> uploaded = const Value.absent(),
                Value<int?> width = const Value.absent(),
                Value<int?> height = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PhotosCompanion(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                surveyId: surveyId,
                roomId: roomId,
                templateId: templateId,
                itemKey: itemKey,
                assetId: assetId,
                caption: caption,
                takenBy: takenBy,
                takenAt: takenAt,
                localPath: localPath,
                remotePath: remotePath,
                uploaded: uploaded,
                width: width,
                height: height,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String orgId,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                required String surveyId,
                required String roomId,
                Value<String?> templateId = const Value.absent(),
                Value<String?> itemKey = const Value.absent(),
                Value<String?> assetId = const Value.absent(),
                Value<String?> caption = const Value.absent(),
                required String takenBy,
                required DateTime takenAt,
                Value<String> localPath = const Value.absent(),
                required String remotePath,
                Value<bool> uploaded = const Value.absent(),
                Value<int?> width = const Value.absent(),
                Value<int?> height = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PhotosCompanion.insert(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                surveyId: surveyId,
                roomId: roomId,
                templateId: templateId,
                itemKey: itemKey,
                assetId: assetId,
                caption: caption,
                takenBy: takenBy,
                takenAt: takenAt,
                localPath: localPath,
                remotePath: remotePath,
                uploaded: uploaded,
                width: width,
                height: height,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PhotosTable, Photo>(table),
                  $$PhotosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({surveyId = false, roomId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (surveyId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.surveyId,
                        referencedTable: $$PhotosTableReferences._surveyIdTable(
                          db,
                        ),
                        referencedColumn: $$PhotosTableReferences
                            ._surveyIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (roomId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.roomId,
                        referencedTable: $$PhotosTableReferences._roomIdTable(
                          db,
                        ),
                        referencedColumn: $$PhotosTableReferences
                            ._roomIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PhotosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PhotosTable,
      Photo,
      $$PhotosTableFilterComposer,
      $$PhotosTableOrderingComposer,
      $$PhotosTableAnnotationComposer,
      $$PhotosTableCreateCompanionBuilder,
      $$PhotosTableUpdateCompanionBuilder,
      (Photo, $$PhotosTableReferences),
      Photo,
      PrefetchHooks Function({bool surveyId, bool roomId})
    >;
typedef $$ChangeRequestsTableCreateCompanionBuilder =
    ChangeRequestsCompanion Function({
      required String id,
      required String orgId,
      Value<DateTime> updatedAt,
      Value<String?> deviceId,
      Value<bool> dirty,
      Value<bool> retired,
      required String roomId,
      required String field,
      Value<String?> currentValue,
      required String proposedValue,
      required String requestedBy,
      Value<String> status,
      Value<int> rowid,
    });
typedef $$ChangeRequestsTableUpdateCompanionBuilder =
    ChangeRequestsCompanion Function({
      Value<String> id,
      Value<String> orgId,
      Value<DateTime> updatedAt,
      Value<String?> deviceId,
      Value<bool> dirty,
      Value<bool> retired,
      Value<String> roomId,
      Value<String> field,
      Value<String?> currentValue,
      Value<String> proposedValue,
      Value<String> requestedBy,
      Value<String> status,
      Value<int> rowid,
    });

final class $$ChangeRequestsTableReferences
    extends BaseReferences<_$AppDatabase, $ChangeRequestsTable, ChangeRequest> {
  $$ChangeRequestsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $RoomsTable _roomIdTable(_$AppDatabase db) =>
      db.rooms.createAlias('change_requests__room_id__rooms__id');

  $$RoomsTableProcessedTableManager get roomId {
    final $_column = $_itemColumn<String>('room_id')!;

    final manager = $$RoomsTableTableManager(
      $_db,
      $_db.rooms,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_roomIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ChangeRequestsTableFilterComposer
    extends Composer<_$AppDatabase, $ChangeRequestsTable> {
  $$ChangeRequestsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get field => $composableBuilder(
    column: $table.field,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currentValue => $composableBuilder(
    column: $table.currentValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get proposedValue => $composableBuilder(
    column: $table.proposedValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get requestedBy => $composableBuilder(
    column: $table.requestedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  $$RoomsTableFilterComposer get roomId {
    final $$RoomsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableFilterComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChangeRequestsTableOrderingComposer
    extends Composer<_$AppDatabase, $ChangeRequestsTable> {
  $$ChangeRequestsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get field => $composableBuilder(
    column: $table.field,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currentValue => $composableBuilder(
    column: $table.currentValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get proposedValue => $composableBuilder(
    column: $table.proposedValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get requestedBy => $composableBuilder(
    column: $table.requestedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  $$RoomsTableOrderingComposer get roomId {
    final $$RoomsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableOrderingComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChangeRequestsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChangeRequestsTable> {
  $$ChangeRequestsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get orgId =>
      $composableBuilder(column: $table.orgId, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get dirty =>
      $composableBuilder(column: $table.dirty, builder: (column) => column);

  GeneratedColumn<bool> get retired =>
      $composableBuilder(column: $table.retired, builder: (column) => column);

  GeneratedColumn<String> get field =>
      $composableBuilder(column: $table.field, builder: (column) => column);

  GeneratedColumn<String> get currentValue => $composableBuilder(
    column: $table.currentValue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get proposedValue => $composableBuilder(
    column: $table.proposedValue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get requestedBy => $composableBuilder(
    column: $table.requestedBy,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  $$RoomsTableAnnotationComposer get roomId {
    final $$RoomsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableAnnotationComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChangeRequestsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ChangeRequestsTable,
          ChangeRequest,
          $$ChangeRequestsTableFilterComposer,
          $$ChangeRequestsTableOrderingComposer,
          $$ChangeRequestsTableAnnotationComposer,
          $$ChangeRequestsTableCreateCompanionBuilder,
          $$ChangeRequestsTableUpdateCompanionBuilder,
          (ChangeRequest, $$ChangeRequestsTableReferences),
          ChangeRequest,
          PrefetchHooks Function({bool roomId})
        > {
  $$ChangeRequestsTableTableManager(
    _$AppDatabase db,
    $ChangeRequestsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChangeRequestsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChangeRequestsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChangeRequestsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> orgId = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                Value<String> roomId = const Value.absent(),
                Value<String> field = const Value.absent(),
                Value<String?> currentValue = const Value.absent(),
                Value<String> proposedValue = const Value.absent(),
                Value<String> requestedBy = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChangeRequestsCompanion(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                roomId: roomId,
                field: field,
                currentValue: currentValue,
                proposedValue: proposedValue,
                requestedBy: requestedBy,
                status: status,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String orgId,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                required String roomId,
                required String field,
                Value<String?> currentValue = const Value.absent(),
                required String proposedValue,
                required String requestedBy,
                Value<String> status = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChangeRequestsCompanion.insert(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                roomId: roomId,
                field: field,
                currentValue: currentValue,
                proposedValue: proposedValue,
                requestedBy: requestedBy,
                status: status,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ChangeRequestsTable, ChangeRequest>(table),
                  $$ChangeRequestsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({roomId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (roomId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.roomId,
                        referencedTable: $$ChangeRequestsTableReferences
                            ._roomIdTable(db),
                        referencedColumn: $$ChangeRequestsTableReferences
                            ._roomIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ChangeRequestsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ChangeRequestsTable,
      ChangeRequest,
      $$ChangeRequestsTableFilterComposer,
      $$ChangeRequestsTableOrderingComposer,
      $$ChangeRequestsTableAnnotationComposer,
      $$ChangeRequestsTableCreateCompanionBuilder,
      $$ChangeRequestsTableUpdateCompanionBuilder,
      (ChangeRequest, $$ChangeRequestsTableReferences),
      ChangeRequest,
      PrefetchHooks Function({bool roomId})
    >;
typedef $$FloorPlansTableCreateCompanionBuilder = FloorPlansCompanion Function({
  required String id,
  required String orgId,
  Value<DateTime> updatedAt,
  Value<String?> deviceId,
  Value<bool> dirty,
  Value<bool> retired,
  required String name,
  required String floorIdsJson,
  required int version,
  required String source,
  required String planJson,
  Value<int> rowid,
});
typedef $$FloorPlansTableUpdateCompanionBuilder = FloorPlansCompanion Function({
  Value<String> id,
  Value<String> orgId,
  Value<DateTime> updatedAt,
  Value<String?> deviceId,
  Value<bool> dirty,
  Value<bool> retired,
  Value<String> name,
  Value<String> floorIdsJson,
  Value<int> version,
  Value<String> source,
  Value<String> planJson,
  Value<int> rowid,
});

final class $$FloorPlansTableReferences
    extends BaseReferences<_$AppDatabase, $FloorPlansTable, FloorPlan> {
  $$FloorPlansTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ProjectPlansTable, List<ProjectPlan>>
  _projectPlansRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.projectPlans,
    aliasName: 'floor_plans__id__project_plans__floor_plan_id',
  );

  $$ProjectPlansTableProcessedTableManager get projectPlansRefs {
    final manager = $$ProjectPlansTableTableManager(
      $_db,
      $_db.projectPlans,
    ).filter((f) => f.floorPlanId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_projectPlansRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$FloorPlansTableFilterComposer
    extends Composer<_$AppDatabase, $FloorPlansTable> {
  $$FloorPlansTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get floorIdsJson => $composableBuilder(
    column: $table.floorIdsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get planJson => $composableBuilder(
    column: $table.planJson,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> projectPlansRefs(
    Expression<bool> Function($$ProjectPlansTableFilterComposer f) f,
  ) {
    final $$ProjectPlansTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projectPlans,
      getReferencedColumn: (t) => t.floorPlanId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectPlansTableFilterComposer(
            $db: $db,
            $table: $db.projectPlans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FloorPlansTableOrderingComposer
    extends Composer<_$AppDatabase, $FloorPlansTable> {
  $$FloorPlansTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get floorIdsJson => $composableBuilder(
    column: $table.floorIdsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get planJson => $composableBuilder(
    column: $table.planJson,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FloorPlansTableAnnotationComposer
    extends Composer<_$AppDatabase, $FloorPlansTable> {
  $$FloorPlansTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get orgId =>
      $composableBuilder(column: $table.orgId, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get dirty =>
      $composableBuilder(column: $table.dirty, builder: (column) => column);

  GeneratedColumn<bool> get retired =>
      $composableBuilder(column: $table.retired, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get floorIdsJson => $composableBuilder(
    column: $table.floorIdsJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get planJson =>
      $composableBuilder(column: $table.planJson, builder: (column) => column);

  Expression<T> projectPlansRefs<T extends Object>(
    Expression<T> Function($$ProjectPlansTableAnnotationComposer a) f,
  ) {
    final $$ProjectPlansTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projectPlans,
      getReferencedColumn: (t) => t.floorPlanId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectPlansTableAnnotationComposer(
            $db: $db,
            $table: $db.projectPlans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FloorPlansTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FloorPlansTable,
          FloorPlan,
          $$FloorPlansTableFilterComposer,
          $$FloorPlansTableOrderingComposer,
          $$FloorPlansTableAnnotationComposer,
          $$FloorPlansTableCreateCompanionBuilder,
          $$FloorPlansTableUpdateCompanionBuilder,
          (FloorPlan, $$FloorPlansTableReferences),
          FloorPlan,
          PrefetchHooks Function({bool projectPlansRefs})
        > {
  $$FloorPlansTableTableManager(_$AppDatabase db, $FloorPlansTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FloorPlansTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FloorPlansTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FloorPlansTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> orgId = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> floorIdsJson = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String> planJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FloorPlansCompanion(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                name: name,
                floorIdsJson: floorIdsJson,
                version: version,
                source: source,
                planJson: planJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String orgId,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                required String name,
                required String floorIdsJson,
                required int version,
                required String source,
                required String planJson,
                Value<int> rowid = const Value.absent(),
              }) => FloorPlansCompanion.insert(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                name: name,
                floorIdsJson: floorIdsJson,
                version: version,
                source: source,
                planJson: planJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FloorPlansTable, FloorPlan>(table),
                  $$FloorPlansTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({projectPlansRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (projectPlansRefs) db.projectPlans],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (projectPlansRefs)
                    await $_getPrefetchedDataByColumns<
                      FloorPlan,
                      $FloorPlansTable,
                      ProjectPlan,
                      $ProjectPlansTable
                    >(
                      currentTable: table,
                      referencedTable: $$FloorPlansTableReferences
                          ._projectPlansRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$FloorPlansTableReferences(
                            db,
                            table,
                            p0,
                          ).projectPlansRefs,
                      currentColumn: 'id',
                      referencedColumn: 'floor_plan_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$FloorPlansTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FloorPlansTable,
      FloorPlan,
      $$FloorPlansTableFilterComposer,
      $$FloorPlansTableOrderingComposer,
      $$FloorPlansTableAnnotationComposer,
      $$FloorPlansTableCreateCompanionBuilder,
      $$FloorPlansTableUpdateCompanionBuilder,
      (FloorPlan, $$FloorPlansTableReferences),
      FloorPlan,
      PrefetchHooks Function({bool projectPlansRefs})
    >;
typedef $$SurveyProjectsTableCreateCompanionBuilder =
    SurveyProjectsCompanion Function({
      required String id,
      required String orgId,
      Value<DateTime> updatedAt,
      Value<String?> deviceId,
      Value<bool> dirty,
      Value<bool> retired,
      required String name,
      Value<String?> description,
      Value<String> status,
      Value<DateTime?> startDate,
      Value<DateTime?> dueDate,
      required String createdBy,
      Value<String?> copiedFrom,
      Value<int> rowid,
    });
typedef $$SurveyProjectsTableUpdateCompanionBuilder =
    SurveyProjectsCompanion Function({
      Value<String> id,
      Value<String> orgId,
      Value<DateTime> updatedAt,
      Value<String?> deviceId,
      Value<bool> dirty,
      Value<bool> retired,
      Value<String> name,
      Value<String?> description,
      Value<String> status,
      Value<DateTime?> startDate,
      Value<DateTime?> dueDate,
      Value<String> createdBy,
      Value<String?> copiedFrom,
      Value<int> rowid,
    });

final class $$SurveyProjectsTableReferences
    extends BaseReferences<_$AppDatabase, $SurveyProjectsTable, SurveyProject> {
  $$SurveyProjectsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$ProjectLocationsTable, List<ProjectLocation>>
  _projectLocationsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.projectLocations,
    aliasName: 'survey_projects__id__project_locations__project_id',
  );

  $$ProjectLocationsTableProcessedTableManager get projectLocationsRefs {
    final manager = $$ProjectLocationsTableTableManager(
      $_db,
      $_db.projectLocations,
    ).filter((f) => f.projectId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _projectLocationsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ProjectComponentsTable, List<ProjectComponent>>
  _projectComponentsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.projectComponents,
        aliasName: 'survey_projects__id__project_components__project_id',
      );

  $$ProjectComponentsTableProcessedTableManager get projectComponentsRefs {
    final manager = $$ProjectComponentsTableTableManager(
      $_db,
      $_db.projectComponents,
    ).filter((f) => f.projectId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _projectComponentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ProjectPlansTable, List<ProjectPlan>>
  _projectPlansRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.projectPlans,
    aliasName: 'survey_projects__id__project_plans__project_id',
  );

  $$ProjectPlansTableProcessedTableManager get projectPlansRefs {
    final manager = $$ProjectPlansTableTableManager(
      $_db,
      $_db.projectPlans,
    ).filter((f) => f.projectId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_projectPlansRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ProjectMembersTable, List<ProjectMember>>
  _projectMembersRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.projectMembers,
    aliasName: 'survey_projects__id__project_members__project_id',
  );

  $$ProjectMembersTableProcessedTableManager get projectMembersRefs {
    final manager = $$ProjectMembersTableTableManager(
      $_db,
      $_db.projectMembers,
    ).filter((f) => f.projectId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_projectMembersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SurveyProjectsTableFilterComposer
    extends Composer<_$AppDatabase, $SurveyProjectsTable> {
  $$SurveyProjectsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get copiedFrom => $composableBuilder(
    column: $table.copiedFrom,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> projectLocationsRefs(
    Expression<bool> Function($$ProjectLocationsTableFilterComposer f) f,
  ) {
    final $$ProjectLocationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projectLocations,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectLocationsTableFilterComposer(
            $db: $db,
            $table: $db.projectLocations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> projectComponentsRefs(
    Expression<bool> Function($$ProjectComponentsTableFilterComposer f) f,
  ) {
    final $$ProjectComponentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projectComponents,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectComponentsTableFilterComposer(
            $db: $db,
            $table: $db.projectComponents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> projectPlansRefs(
    Expression<bool> Function($$ProjectPlansTableFilterComposer f) f,
  ) {
    final $$ProjectPlansTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projectPlans,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectPlansTableFilterComposer(
            $db: $db,
            $table: $db.projectPlans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> projectMembersRefs(
    Expression<bool> Function($$ProjectMembersTableFilterComposer f) f,
  ) {
    final $$ProjectMembersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projectMembers,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectMembersTableFilterComposer(
            $db: $db,
            $table: $db.projectMembers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SurveyProjectsTableOrderingComposer
    extends Composer<_$AppDatabase, $SurveyProjectsTable> {
  $$SurveyProjectsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get copiedFrom => $composableBuilder(
    column: $table.copiedFrom,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SurveyProjectsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SurveyProjectsTable> {
  $$SurveyProjectsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get orgId =>
      $composableBuilder(column: $table.orgId, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get dirty =>
      $composableBuilder(column: $table.dirty, builder: (column) => column);

  GeneratedColumn<bool> get retired =>
      $composableBuilder(column: $table.retired, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get dueDate =>
      $composableBuilder(column: $table.dueDate, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<String> get copiedFrom => $composableBuilder(
    column: $table.copiedFrom,
    builder: (column) => column,
  );

  Expression<T> projectLocationsRefs<T extends Object>(
    Expression<T> Function($$ProjectLocationsTableAnnotationComposer a) f,
  ) {
    final $$ProjectLocationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projectLocations,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectLocationsTableAnnotationComposer(
            $db: $db,
            $table: $db.projectLocations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> projectComponentsRefs<T extends Object>(
    Expression<T> Function($$ProjectComponentsTableAnnotationComposer a) f,
  ) {
    final $$ProjectComponentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.projectComponents,
          getReferencedColumn: (t) => t.projectId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProjectComponentsTableAnnotationComposer(
                $db: $db,
                $table: $db.projectComponents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> projectPlansRefs<T extends Object>(
    Expression<T> Function($$ProjectPlansTableAnnotationComposer a) f,
  ) {
    final $$ProjectPlansTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projectPlans,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectPlansTableAnnotationComposer(
            $db: $db,
            $table: $db.projectPlans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> projectMembersRefs<T extends Object>(
    Expression<T> Function($$ProjectMembersTableAnnotationComposer a) f,
  ) {
    final $$ProjectMembersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projectMembers,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectMembersTableAnnotationComposer(
            $db: $db,
            $table: $db.projectMembers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SurveyProjectsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SurveyProjectsTable,
          SurveyProject,
          $$SurveyProjectsTableFilterComposer,
          $$SurveyProjectsTableOrderingComposer,
          $$SurveyProjectsTableAnnotationComposer,
          $$SurveyProjectsTableCreateCompanionBuilder,
          $$SurveyProjectsTableUpdateCompanionBuilder,
          (SurveyProject, $$SurveyProjectsTableReferences),
          SurveyProject,
          PrefetchHooks Function({
            bool projectLocationsRefs,
            bool projectComponentsRefs,
            bool projectPlansRefs,
            bool projectMembersRefs,
          })
        > {
  $$SurveyProjectsTableTableManager(
    _$AppDatabase db,
    $SurveyProjectsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SurveyProjectsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SurveyProjectsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SurveyProjectsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> orgId = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime?> startDate = const Value.absent(),
                Value<DateTime?> dueDate = const Value.absent(),
                Value<String> createdBy = const Value.absent(),
                Value<String?> copiedFrom = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SurveyProjectsCompanion(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                name: name,
                description: description,
                status: status,
                startDate: startDate,
                dueDate: dueDate,
                createdBy: createdBy,
                copiedFrom: copiedFrom,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String orgId,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                required String name,
                Value<String?> description = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime?> startDate = const Value.absent(),
                Value<DateTime?> dueDate = const Value.absent(),
                required String createdBy,
                Value<String?> copiedFrom = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SurveyProjectsCompanion.insert(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                name: name,
                description: description,
                status: status,
                startDate: startDate,
                dueDate: dueDate,
                createdBy: createdBy,
                copiedFrom: copiedFrom,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SurveyProjectsTable, SurveyProject>(table),
                  $$SurveyProjectsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                projectLocationsRefs = false,
                projectComponentsRefs = false,
                projectPlansRefs = false,
                projectMembersRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (projectLocationsRefs) db.projectLocations,
                    if (projectComponentsRefs) db.projectComponents,
                    if (projectPlansRefs) db.projectPlans,
                    if (projectMembersRefs) db.projectMembers,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (projectLocationsRefs)
                        await $_getPrefetchedDataByColumns<
                          SurveyProject,
                          $SurveyProjectsTable,
                          ProjectLocation,
                          $ProjectLocationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SurveyProjectsTableReferences
                              ._projectLocationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SurveyProjectsTableReferences(
                                db,
                                table,
                                p0,
                              ).projectLocationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'project_id',
                          typedResults: items,
                        ),
                      if (projectComponentsRefs)
                        await $_getPrefetchedDataByColumns<
                          SurveyProject,
                          $SurveyProjectsTable,
                          ProjectComponent,
                          $ProjectComponentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SurveyProjectsTableReferences
                              ._projectComponentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SurveyProjectsTableReferences(
                                db,
                                table,
                                p0,
                              ).projectComponentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'project_id',
                          typedResults: items,
                        ),
                      if (projectPlansRefs)
                        await $_getPrefetchedDataByColumns<
                          SurveyProject,
                          $SurveyProjectsTable,
                          ProjectPlan,
                          $ProjectPlansTable
                        >(
                          currentTable: table,
                          referencedTable: $$SurveyProjectsTableReferences
                              ._projectPlansRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SurveyProjectsTableReferences(
                                db,
                                table,
                                p0,
                              ).projectPlansRefs,
                          currentColumn: 'id',
                          referencedColumn: 'project_id',
                          typedResults: items,
                        ),
                      if (projectMembersRefs)
                        await $_getPrefetchedDataByColumns<
                          SurveyProject,
                          $SurveyProjectsTable,
                          ProjectMember,
                          $ProjectMembersTable
                        >(
                          currentTable: table,
                          referencedTable: $$SurveyProjectsTableReferences
                              ._projectMembersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SurveyProjectsTableReferences(
                                db,
                                table,
                                p0,
                              ).projectMembersRefs,
                          currentColumn: 'id',
                          referencedColumn: 'project_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SurveyProjectsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SurveyProjectsTable,
      SurveyProject,
      $$SurveyProjectsTableFilterComposer,
      $$SurveyProjectsTableOrderingComposer,
      $$SurveyProjectsTableAnnotationComposer,
      $$SurveyProjectsTableCreateCompanionBuilder,
      $$SurveyProjectsTableUpdateCompanionBuilder,
      (SurveyProject, $$SurveyProjectsTableReferences),
      SurveyProject,
      PrefetchHooks Function({
        bool projectLocationsRefs,
        bool projectComponentsRefs,
        bool projectPlansRefs,
        bool projectMembersRefs,
      })
    >;
typedef $$ProjectLocationsTableCreateCompanionBuilder =
    ProjectLocationsCompanion Function({
      required String id,
      required String orgId,
      Value<DateTime> updatedAt,
      Value<String?> deviceId,
      Value<bool> dirty,
      Value<bool> retired,
      required String projectId,
      required String level,
      required String targetId,
      Value<bool> include,
      Value<int> rowid,
    });
typedef $$ProjectLocationsTableUpdateCompanionBuilder =
    ProjectLocationsCompanion Function({
      Value<String> id,
      Value<String> orgId,
      Value<DateTime> updatedAt,
      Value<String?> deviceId,
      Value<bool> dirty,
      Value<bool> retired,
      Value<String> projectId,
      Value<String> level,
      Value<String> targetId,
      Value<bool> include,
      Value<int> rowid,
    });

final class $$ProjectLocationsTableReferences
    extends
        BaseReferences<_$AppDatabase, $ProjectLocationsTable, ProjectLocation> {
  $$ProjectLocationsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SurveyProjectsTable _projectIdTable(_$AppDatabase db) => db
      .surveyProjects
      .createAlias('project_locations__project_id__survey_projects__id');

  $$SurveyProjectsTableProcessedTableManager get projectId {
    final $_column = $_itemColumn<String>('project_id')!;

    final manager = $$SurveyProjectsTableTableManager(
      $_db,
      $_db.surveyProjects,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_projectIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProjectLocationsTableFilterComposer
    extends Composer<_$AppDatabase, $ProjectLocationsTable> {
  $$ProjectLocationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetId => $composableBuilder(
    column: $table.targetId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get include => $composableBuilder(
    column: $table.include,
    builder: (column) => ColumnFilters(column),
  );

  $$SurveyProjectsTableFilterComposer get projectId {
    final $$SurveyProjectsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.surveyProjects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveyProjectsTableFilterComposer(
            $db: $db,
            $table: $db.surveyProjects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectLocationsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProjectLocationsTable> {
  $$ProjectLocationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetId => $composableBuilder(
    column: $table.targetId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get include => $composableBuilder(
    column: $table.include,
    builder: (column) => ColumnOrderings(column),
  );

  $$SurveyProjectsTableOrderingComposer get projectId {
    final $$SurveyProjectsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.surveyProjects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveyProjectsTableOrderingComposer(
            $db: $db,
            $table: $db.surveyProjects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectLocationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProjectLocationsTable> {
  $$ProjectLocationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get orgId =>
      $composableBuilder(column: $table.orgId, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get dirty =>
      $composableBuilder(column: $table.dirty, builder: (column) => column);

  GeneratedColumn<bool> get retired =>
      $composableBuilder(column: $table.retired, builder: (column) => column);

  GeneratedColumn<String> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumn<String> get targetId =>
      $composableBuilder(column: $table.targetId, builder: (column) => column);

  GeneratedColumn<bool> get include =>
      $composableBuilder(column: $table.include, builder: (column) => column);

  $$SurveyProjectsTableAnnotationComposer get projectId {
    final $$SurveyProjectsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.surveyProjects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveyProjectsTableAnnotationComposer(
            $db: $db,
            $table: $db.surveyProjects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectLocationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProjectLocationsTable,
          ProjectLocation,
          $$ProjectLocationsTableFilterComposer,
          $$ProjectLocationsTableOrderingComposer,
          $$ProjectLocationsTableAnnotationComposer,
          $$ProjectLocationsTableCreateCompanionBuilder,
          $$ProjectLocationsTableUpdateCompanionBuilder,
          (ProjectLocation, $$ProjectLocationsTableReferences),
          ProjectLocation,
          PrefetchHooks Function({bool projectId})
        > {
  $$ProjectLocationsTableTableManager(
    _$AppDatabase db,
    $ProjectLocationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProjectLocationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProjectLocationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProjectLocationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> orgId = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                Value<String> projectId = const Value.absent(),
                Value<String> level = const Value.absent(),
                Value<String> targetId = const Value.absent(),
                Value<bool> include = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProjectLocationsCompanion(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                projectId: projectId,
                level: level,
                targetId: targetId,
                include: include,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String orgId,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                required String projectId,
                required String level,
                required String targetId,
                Value<bool> include = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProjectLocationsCompanion.insert(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                projectId: projectId,
                level: level,
                targetId: targetId,
                include: include,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProjectLocationsTable, ProjectLocation>(table),
                  $$ProjectLocationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({projectId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (projectId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.projectId,
                        referencedTable: $$ProjectLocationsTableReferences
                            ._projectIdTable(db),
                        referencedColumn: $$ProjectLocationsTableReferences
                            ._projectIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ProjectLocationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProjectLocationsTable,
      ProjectLocation,
      $$ProjectLocationsTableFilterComposer,
      $$ProjectLocationsTableOrderingComposer,
      $$ProjectLocationsTableAnnotationComposer,
      $$ProjectLocationsTableCreateCompanionBuilder,
      $$ProjectLocationsTableUpdateCompanionBuilder,
      (ProjectLocation, $$ProjectLocationsTableReferences),
      ProjectLocation,
      PrefetchHooks Function({bool projectId})
    >;
typedef $$ProjectComponentsTableCreateCompanionBuilder =
    ProjectComponentsCompanion Function({
      required String id,
      required String orgId,
      Value<DateTime> updatedAt,
      Value<String?> deviceId,
      Value<bool> dirty,
      Value<bool> retired,
      required String projectId,
      required String templateKey,
      Value<String?> itemKey,
      Value<bool> requiredFlag,
      Value<String?> visibleRoles,
      Value<int> rowid,
    });
typedef $$ProjectComponentsTableUpdateCompanionBuilder =
    ProjectComponentsCompanion Function({
      Value<String> id,
      Value<String> orgId,
      Value<DateTime> updatedAt,
      Value<String?> deviceId,
      Value<bool> dirty,
      Value<bool> retired,
      Value<String> projectId,
      Value<String> templateKey,
      Value<String?> itemKey,
      Value<bool> requiredFlag,
      Value<String?> visibleRoles,
      Value<int> rowid,
    });

final class $$ProjectComponentsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ProjectComponentsTable,
          ProjectComponent
        > {
  $$ProjectComponentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SurveyProjectsTable _projectIdTable(_$AppDatabase db) => db
      .surveyProjects
      .createAlias('project_components__project_id__survey_projects__id');

  $$SurveyProjectsTableProcessedTableManager get projectId {
    final $_column = $_itemColumn<String>('project_id')!;

    final manager = $$SurveyProjectsTableTableManager(
      $_db,
      $_db.surveyProjects,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_projectIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProjectComponentsTableFilterComposer
    extends Composer<_$AppDatabase, $ProjectComponentsTable> {
  $$ProjectComponentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get templateKey => $composableBuilder(
    column: $table.templateKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemKey => $composableBuilder(
    column: $table.itemKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get requiredFlag => $composableBuilder(
    column: $table.requiredFlag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get visibleRoles => $composableBuilder(
    column: $table.visibleRoles,
    builder: (column) => ColumnFilters(column),
  );

  $$SurveyProjectsTableFilterComposer get projectId {
    final $$SurveyProjectsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.surveyProjects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveyProjectsTableFilterComposer(
            $db: $db,
            $table: $db.surveyProjects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectComponentsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProjectComponentsTable> {
  $$ProjectComponentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get templateKey => $composableBuilder(
    column: $table.templateKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemKey => $composableBuilder(
    column: $table.itemKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get requiredFlag => $composableBuilder(
    column: $table.requiredFlag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get visibleRoles => $composableBuilder(
    column: $table.visibleRoles,
    builder: (column) => ColumnOrderings(column),
  );

  $$SurveyProjectsTableOrderingComposer get projectId {
    final $$SurveyProjectsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.surveyProjects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveyProjectsTableOrderingComposer(
            $db: $db,
            $table: $db.surveyProjects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectComponentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProjectComponentsTable> {
  $$ProjectComponentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get orgId =>
      $composableBuilder(column: $table.orgId, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get dirty =>
      $composableBuilder(column: $table.dirty, builder: (column) => column);

  GeneratedColumn<bool> get retired =>
      $composableBuilder(column: $table.retired, builder: (column) => column);

  GeneratedColumn<String> get templateKey => $composableBuilder(
    column: $table.templateKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get itemKey =>
      $composableBuilder(column: $table.itemKey, builder: (column) => column);

  GeneratedColumn<bool> get requiredFlag => $composableBuilder(
    column: $table.requiredFlag,
    builder: (column) => column,
  );

  GeneratedColumn<String> get visibleRoles => $composableBuilder(
    column: $table.visibleRoles,
    builder: (column) => column,
  );

  $$SurveyProjectsTableAnnotationComposer get projectId {
    final $$SurveyProjectsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.surveyProjects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveyProjectsTableAnnotationComposer(
            $db: $db,
            $table: $db.surveyProjects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectComponentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProjectComponentsTable,
          ProjectComponent,
          $$ProjectComponentsTableFilterComposer,
          $$ProjectComponentsTableOrderingComposer,
          $$ProjectComponentsTableAnnotationComposer,
          $$ProjectComponentsTableCreateCompanionBuilder,
          $$ProjectComponentsTableUpdateCompanionBuilder,
          (ProjectComponent, $$ProjectComponentsTableReferences),
          ProjectComponent,
          PrefetchHooks Function({bool projectId})
        > {
  $$ProjectComponentsTableTableManager(
    _$AppDatabase db,
    $ProjectComponentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProjectComponentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProjectComponentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProjectComponentsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> orgId = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                Value<String> projectId = const Value.absent(),
                Value<String> templateKey = const Value.absent(),
                Value<String?> itemKey = const Value.absent(),
                Value<bool> requiredFlag = const Value.absent(),
                Value<String?> visibleRoles = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProjectComponentsCompanion(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                projectId: projectId,
                templateKey: templateKey,
                itemKey: itemKey,
                requiredFlag: requiredFlag,
                visibleRoles: visibleRoles,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String orgId,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                required String projectId,
                required String templateKey,
                Value<String?> itemKey = const Value.absent(),
                Value<bool> requiredFlag = const Value.absent(),
                Value<String?> visibleRoles = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProjectComponentsCompanion.insert(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                projectId: projectId,
                templateKey: templateKey,
                itemKey: itemKey,
                requiredFlag: requiredFlag,
                visibleRoles: visibleRoles,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProjectComponentsTable, ProjectComponent>(table),
                  $$ProjectComponentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({projectId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (projectId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.projectId,
                        referencedTable: $$ProjectComponentsTableReferences
                            ._projectIdTable(db),
                        referencedColumn: $$ProjectComponentsTableReferences
                            ._projectIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ProjectComponentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProjectComponentsTable,
      ProjectComponent,
      $$ProjectComponentsTableFilterComposer,
      $$ProjectComponentsTableOrderingComposer,
      $$ProjectComponentsTableAnnotationComposer,
      $$ProjectComponentsTableCreateCompanionBuilder,
      $$ProjectComponentsTableUpdateCompanionBuilder,
      (ProjectComponent, $$ProjectComponentsTableReferences),
      ProjectComponent,
      PrefetchHooks Function({bool projectId})
    >;
typedef $$ProjectPlansTableCreateCompanionBuilder =
    ProjectPlansCompanion Function({
      required String id,
      required String orgId,
      Value<DateTime> updatedAt,
      Value<String?> deviceId,
      Value<bool> dirty,
      Value<bool> retired,
      required String projectId,
      required String floorPlanId,
      Value<int> rowid,
    });
typedef $$ProjectPlansTableUpdateCompanionBuilder =
    ProjectPlansCompanion Function({
      Value<String> id,
      Value<String> orgId,
      Value<DateTime> updatedAt,
      Value<String?> deviceId,
      Value<bool> dirty,
      Value<bool> retired,
      Value<String> projectId,
      Value<String> floorPlanId,
      Value<int> rowid,
    });

final class $$ProjectPlansTableReferences
    extends BaseReferences<_$AppDatabase, $ProjectPlansTable, ProjectPlan> {
  $$ProjectPlansTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SurveyProjectsTable _projectIdTable(_$AppDatabase db) => db
      .surveyProjects
      .createAlias('project_plans__project_id__survey_projects__id');

  $$SurveyProjectsTableProcessedTableManager get projectId {
    final $_column = $_itemColumn<String>('project_id')!;

    final manager = $$SurveyProjectsTableTableManager(
      $_db,
      $_db.surveyProjects,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_projectIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $FloorPlansTable _floorPlanIdTable(_$AppDatabase db) => db.floorPlans
      .createAlias('project_plans__floor_plan_id__floor_plans__id');

  $$FloorPlansTableProcessedTableManager get floorPlanId {
    final $_column = $_itemColumn<String>('floor_plan_id')!;

    final manager = $$FloorPlansTableTableManager(
      $_db,
      $_db.floorPlans,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_floorPlanIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProjectPlansTableFilterComposer
    extends Composer<_$AppDatabase, $ProjectPlansTable> {
  $$ProjectPlansTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnFilters(column),
  );

  $$SurveyProjectsTableFilterComposer get projectId {
    final $$SurveyProjectsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.surveyProjects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveyProjectsTableFilterComposer(
            $db: $db,
            $table: $db.surveyProjects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FloorPlansTableFilterComposer get floorPlanId {
    final $$FloorPlansTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.floorPlanId,
      referencedTable: $db.floorPlans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FloorPlansTableFilterComposer(
            $db: $db,
            $table: $db.floorPlans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectPlansTableOrderingComposer
    extends Composer<_$AppDatabase, $ProjectPlansTable> {
  $$ProjectPlansTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnOrderings(column),
  );

  $$SurveyProjectsTableOrderingComposer get projectId {
    final $$SurveyProjectsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.surveyProjects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveyProjectsTableOrderingComposer(
            $db: $db,
            $table: $db.surveyProjects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FloorPlansTableOrderingComposer get floorPlanId {
    final $$FloorPlansTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.floorPlanId,
      referencedTable: $db.floorPlans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FloorPlansTableOrderingComposer(
            $db: $db,
            $table: $db.floorPlans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectPlansTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProjectPlansTable> {
  $$ProjectPlansTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get orgId =>
      $composableBuilder(column: $table.orgId, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get dirty =>
      $composableBuilder(column: $table.dirty, builder: (column) => column);

  GeneratedColumn<bool> get retired =>
      $composableBuilder(column: $table.retired, builder: (column) => column);

  $$SurveyProjectsTableAnnotationComposer get projectId {
    final $$SurveyProjectsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.surveyProjects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveyProjectsTableAnnotationComposer(
            $db: $db,
            $table: $db.surveyProjects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FloorPlansTableAnnotationComposer get floorPlanId {
    final $$FloorPlansTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.floorPlanId,
      referencedTable: $db.floorPlans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FloorPlansTableAnnotationComposer(
            $db: $db,
            $table: $db.floorPlans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectPlansTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProjectPlansTable,
          ProjectPlan,
          $$ProjectPlansTableFilterComposer,
          $$ProjectPlansTableOrderingComposer,
          $$ProjectPlansTableAnnotationComposer,
          $$ProjectPlansTableCreateCompanionBuilder,
          $$ProjectPlansTableUpdateCompanionBuilder,
          (ProjectPlan, $$ProjectPlansTableReferences),
          ProjectPlan,
          PrefetchHooks Function({bool projectId, bool floorPlanId})
        > {
  $$ProjectPlansTableTableManager(_$AppDatabase db, $ProjectPlansTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProjectPlansTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProjectPlansTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProjectPlansTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> orgId = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                Value<String> projectId = const Value.absent(),
                Value<String> floorPlanId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProjectPlansCompanion(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                projectId: projectId,
                floorPlanId: floorPlanId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String orgId,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                required String projectId,
                required String floorPlanId,
                Value<int> rowid = const Value.absent(),
              }) => ProjectPlansCompanion.insert(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                projectId: projectId,
                floorPlanId: floorPlanId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProjectPlansTable, ProjectPlan>(table),
                  $$ProjectPlansTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({projectId = false, floorPlanId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (projectId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.projectId,
                        referencedTable: $$ProjectPlansTableReferences
                            ._projectIdTable(db),
                        referencedColumn: $$ProjectPlansTableReferences
                            ._projectIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (floorPlanId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.floorPlanId,
                        referencedTable: $$ProjectPlansTableReferences
                            ._floorPlanIdTable(db),
                        referencedColumn: $$ProjectPlansTableReferences
                            ._floorPlanIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ProjectPlansTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProjectPlansTable,
      ProjectPlan,
      $$ProjectPlansTableFilterComposer,
      $$ProjectPlansTableOrderingComposer,
      $$ProjectPlansTableAnnotationComposer,
      $$ProjectPlansTableCreateCompanionBuilder,
      $$ProjectPlansTableUpdateCompanionBuilder,
      (ProjectPlan, $$ProjectPlansTableReferences),
      ProjectPlan,
      PrefetchHooks Function({bool projectId, bool floorPlanId})
    >;
typedef $$ProjectMembersTableCreateCompanionBuilder =
    ProjectMembersCompanion Function({
      required String id,
      required String orgId,
      Value<DateTime> updatedAt,
      Value<String?> deviceId,
      Value<bool> dirty,
      Value<bool> retired,
      required String projectId,
      required String email,
      Value<String?> userId,
      required String projectRole,
      Value<int> rowid,
    });
typedef $$ProjectMembersTableUpdateCompanionBuilder =
    ProjectMembersCompanion Function({
      Value<String> id,
      Value<String> orgId,
      Value<DateTime> updatedAt,
      Value<String?> deviceId,
      Value<bool> dirty,
      Value<bool> retired,
      Value<String> projectId,
      Value<String> email,
      Value<String?> userId,
      Value<String> projectRole,
      Value<int> rowid,
    });

final class $$ProjectMembersTableReferences
    extends BaseReferences<_$AppDatabase, $ProjectMembersTable, ProjectMember> {
  $$ProjectMembersTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SurveyProjectsTable _projectIdTable(_$AppDatabase db) => db
      .surveyProjects
      .createAlias('project_members__project_id__survey_projects__id');

  $$SurveyProjectsTableProcessedTableManager get projectId {
    final $_column = $_itemColumn<String>('project_id')!;

    final manager = $$SurveyProjectsTableTableManager(
      $_db,
      $_db.surveyProjects,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_projectIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProjectMembersTableFilterComposer
    extends Composer<_$AppDatabase, $ProjectMembersTable> {
  $$ProjectMembersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get projectRole => $composableBuilder(
    column: $table.projectRole,
    builder: (column) => ColumnFilters(column),
  );

  $$SurveyProjectsTableFilterComposer get projectId {
    final $$SurveyProjectsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.surveyProjects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveyProjectsTableFilterComposer(
            $db: $db,
            $table: $db.surveyProjects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectMembersTableOrderingComposer
    extends Composer<_$AppDatabase, $ProjectMembersTable> {
  $$ProjectMembersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get projectRole => $composableBuilder(
    column: $table.projectRole,
    builder: (column) => ColumnOrderings(column),
  );

  $$SurveyProjectsTableOrderingComposer get projectId {
    final $$SurveyProjectsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.surveyProjects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveyProjectsTableOrderingComposer(
            $db: $db,
            $table: $db.surveyProjects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectMembersTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProjectMembersTable> {
  $$ProjectMembersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get orgId =>
      $composableBuilder(column: $table.orgId, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get dirty =>
      $composableBuilder(column: $table.dirty, builder: (column) => column);

  GeneratedColumn<bool> get retired =>
      $composableBuilder(column: $table.retired, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get projectRole => $composableBuilder(
    column: $table.projectRole,
    builder: (column) => column,
  );

  $$SurveyProjectsTableAnnotationComposer get projectId {
    final $$SurveyProjectsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.surveyProjects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveyProjectsTableAnnotationComposer(
            $db: $db,
            $table: $db.surveyProjects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectMembersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProjectMembersTable,
          ProjectMember,
          $$ProjectMembersTableFilterComposer,
          $$ProjectMembersTableOrderingComposer,
          $$ProjectMembersTableAnnotationComposer,
          $$ProjectMembersTableCreateCompanionBuilder,
          $$ProjectMembersTableUpdateCompanionBuilder,
          (ProjectMember, $$ProjectMembersTableReferences),
          ProjectMember,
          PrefetchHooks Function({bool projectId})
        > {
  $$ProjectMembersTableTableManager(
    _$AppDatabase db,
    $ProjectMembersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProjectMembersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProjectMembersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProjectMembersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> orgId = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                Value<String> projectId = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                Value<String> projectRole = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProjectMembersCompanion(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                projectId: projectId,
                email: email,
                userId: userId,
                projectRole: projectRole,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String orgId,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                required String projectId,
                required String email,
                Value<String?> userId = const Value.absent(),
                required String projectRole,
                Value<int> rowid = const Value.absent(),
              }) => ProjectMembersCompanion.insert(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                projectId: projectId,
                email: email,
                userId: userId,
                projectRole: projectRole,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProjectMembersTable, ProjectMember>(table),
                  $$ProjectMembersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({projectId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (projectId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.projectId,
                        referencedTable: $$ProjectMembersTableReferences
                            ._projectIdTable(db),
                        referencedColumn: $$ProjectMembersTableReferences
                            ._projectIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ProjectMembersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProjectMembersTable,
      ProjectMember,
      $$ProjectMembersTableFilterComposer,
      $$ProjectMembersTableOrderingComposer,
      $$ProjectMembersTableAnnotationComposer,
      $$ProjectMembersTableCreateCompanionBuilder,
      $$ProjectMembersTableUpdateCompanionBuilder,
      (ProjectMember, $$ProjectMembersTableReferences),
      ProjectMember,
      PrefetchHooks Function({bool projectId})
    >;
typedef $$RolePermissionsTableCreateCompanionBuilder =
    RolePermissionsCompanion Function({
      required String id,
      required String orgId,
      Value<DateTime> updatedAt,
      Value<String?> deviceId,
      Value<bool> dirty,
      Value<bool> retired,
      required String role,
      required String permission,
      required bool granted,
      Value<int> rowid,
    });
typedef $$RolePermissionsTableUpdateCompanionBuilder =
    RolePermissionsCompanion Function({
      Value<String> id,
      Value<String> orgId,
      Value<DateTime> updatedAt,
      Value<String?> deviceId,
      Value<bool> dirty,
      Value<bool> retired,
      Value<String> role,
      Value<String> permission,
      Value<bool> granted,
      Value<int> rowid,
    });

class $$RolePermissionsTableFilterComposer
    extends Composer<_$AppDatabase, $RolePermissionsTable> {
  $$RolePermissionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get permission => $composableBuilder(
    column: $table.permission,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get granted => $composableBuilder(
    column: $table.granted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RolePermissionsTableOrderingComposer
    extends Composer<_$AppDatabase, $RolePermissionsTable> {
  $$RolePermissionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get permission => $composableBuilder(
    column: $table.permission,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get granted => $composableBuilder(
    column: $table.granted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RolePermissionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RolePermissionsTable> {
  $$RolePermissionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get orgId =>
      $composableBuilder(column: $table.orgId, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get dirty =>
      $composableBuilder(column: $table.dirty, builder: (column) => column);

  GeneratedColumn<bool> get retired =>
      $composableBuilder(column: $table.retired, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get permission => $composableBuilder(
    column: $table.permission,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get granted =>
      $composableBuilder(column: $table.granted, builder: (column) => column);
}

class $$RolePermissionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RolePermissionsTable,
          RolePermission,
          $$RolePermissionsTableFilterComposer,
          $$RolePermissionsTableOrderingComposer,
          $$RolePermissionsTableAnnotationComposer,
          $$RolePermissionsTableCreateCompanionBuilder,
          $$RolePermissionsTableUpdateCompanionBuilder,
          (
            RolePermission,
            BaseReferences<
              _$AppDatabase,
              $RolePermissionsTable,
              RolePermission
            >,
          ),
          RolePermission,
          PrefetchHooks Function()
        > {
  $$RolePermissionsTableTableManager(
    _$AppDatabase db,
    $RolePermissionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RolePermissionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RolePermissionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RolePermissionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> orgId = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<String> permission = const Value.absent(),
                Value<bool> granted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RolePermissionsCompanion(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                role: role,
                permission: permission,
                granted: granted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String orgId,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                required String role,
                required String permission,
                required bool granted,
                Value<int> rowid = const Value.absent(),
              }) => RolePermissionsCompanion.insert(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                role: role,
                permission: permission,
                granted: granted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RolePermissionsTable, RolePermission>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $RolePermissionsTable,
                    RolePermission
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RolePermissionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RolePermissionsTable,
      RolePermission,
      $$RolePermissionsTableFilterComposer,
      $$RolePermissionsTableOrderingComposer,
      $$RolePermissionsTableAnnotationComposer,
      $$RolePermissionsTableCreateCompanionBuilder,
      $$RolePermissionsTableUpdateCompanionBuilder,
      (
        RolePermission,
        BaseReferences<_$AppDatabase, $RolePermissionsTable, RolePermission>,
      ),
      RolePermission,
      PrefetchHooks Function()
    >;
typedef $$CustomRolesTableCreateCompanionBuilder =
    CustomRolesCompanion Function({
      required String id,
      required String orgId,
      Value<DateTime> updatedAt,
      Value<String?> deviceId,
      Value<bool> dirty,
      Value<bool> retired,
      required String code,
      required String label,
      Value<String> description,
      Value<bool> externalVendor,
      Value<String?> basedOn,
      Value<int> rowid,
    });
typedef $$CustomRolesTableUpdateCompanionBuilder =
    CustomRolesCompanion Function({
      Value<String> id,
      Value<String> orgId,
      Value<DateTime> updatedAt,
      Value<String?> deviceId,
      Value<bool> dirty,
      Value<bool> retired,
      Value<String> code,
      Value<String> label,
      Value<String> description,
      Value<bool> externalVendor,
      Value<String?> basedOn,
      Value<int> rowid,
    });

class $$CustomRolesTableFilterComposer
    extends Composer<_$AppDatabase, $CustomRolesTable> {
  $$CustomRolesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get externalVendor => $composableBuilder(
    column: $table.externalVendor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get basedOn => $composableBuilder(
    column: $table.basedOn,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CustomRolesTableOrderingComposer
    extends Composer<_$AppDatabase, $CustomRolesTable> {
  $$CustomRolesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get externalVendor => $composableBuilder(
    column: $table.externalVendor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get basedOn => $composableBuilder(
    column: $table.basedOn,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CustomRolesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CustomRolesTable> {
  $$CustomRolesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get orgId =>
      $composableBuilder(column: $table.orgId, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get dirty =>
      $composableBuilder(column: $table.dirty, builder: (column) => column);

  GeneratedColumn<bool> get retired =>
      $composableBuilder(column: $table.retired, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get externalVendor => $composableBuilder(
    column: $table.externalVendor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get basedOn =>
      $composableBuilder(column: $table.basedOn, builder: (column) => column);
}

class $$CustomRolesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CustomRolesTable,
          CustomRole,
          $$CustomRolesTableFilterComposer,
          $$CustomRolesTableOrderingComposer,
          $$CustomRolesTableAnnotationComposer,
          $$CustomRolesTableCreateCompanionBuilder,
          $$CustomRolesTableUpdateCompanionBuilder,
          (
            CustomRole,
            BaseReferences<_$AppDatabase, $CustomRolesTable, CustomRole>,
          ),
          CustomRole,
          PrefetchHooks Function()
        > {
  $$CustomRolesTableTableManager(_$AppDatabase db, $CustomRolesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CustomRolesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CustomRolesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CustomRolesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> orgId = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<bool> externalVendor = const Value.absent(),
                Value<String?> basedOn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CustomRolesCompanion(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                code: code,
                label: label,
                description: description,
                externalVendor: externalVendor,
                basedOn: basedOn,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String orgId,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                required String code,
                required String label,
                Value<String> description = const Value.absent(),
                Value<bool> externalVendor = const Value.absent(),
                Value<String?> basedOn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CustomRolesCompanion.insert(
                id: id,
                orgId: orgId,
                updatedAt: updatedAt,
                deviceId: deviceId,
                dirty: dirty,
                retired: retired,
                code: code,
                label: label,
                description: description,
                externalVendor: externalVendor,
                basedOn: basedOn,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CustomRolesTable, CustomRole>(table),
                  BaseReferences<_$AppDatabase, $CustomRolesTable, CustomRole>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CustomRolesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CustomRolesTable,
      CustomRole,
      $$CustomRolesTableFilterComposer,
      $$CustomRolesTableOrderingComposer,
      $$CustomRolesTableAnnotationComposer,
      $$CustomRolesTableCreateCompanionBuilder,
      $$CustomRolesTableUpdateCompanionBuilder,
      (
        CustomRole,
        BaseReferences<_$AppDatabase, $CustomRolesTable, CustomRole>,
      ),
      CustomRole,
      PrefetchHooks Function()
    >;
typedef $$AuditEventsTableCreateCompanionBuilder =
    AuditEventsCompanion Function({
      required String id,
      required String orgId,
      required String userId,
      required String deviceId,
      required String entity,
      required String entityId,
      required String action,
      Value<String?> beforeJson,
      Value<String?> afterJson,
      required DateTime at,
      Value<bool> synced,
      Value<int> rowid,
    });
typedef $$AuditEventsTableUpdateCompanionBuilder =
    AuditEventsCompanion Function({
      Value<String> id,
      Value<String> orgId,
      Value<String> userId,
      Value<String> deviceId,
      Value<String> entity,
      Value<String> entityId,
      Value<String> action,
      Value<String?> beforeJson,
      Value<String?> afterJson,
      Value<DateTime> at,
      Value<bool> synced,
      Value<int> rowid,
    });

class $$AuditEventsTableFilterComposer
    extends Composer<_$AppDatabase, $AuditEventsTable> {
  $$AuditEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entity => $composableBuilder(
    column: $table.entity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get beforeJson => $composableBuilder(
    column: $table.beforeJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get afterJson => $composableBuilder(
    column: $table.afterJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AuditEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $AuditEventsTable> {
  $$AuditEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orgId => $composableBuilder(
    column: $table.orgId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entity => $composableBuilder(
    column: $table.entity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get beforeJson => $composableBuilder(
    column: $table.beforeJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get afterJson => $composableBuilder(
    column: $table.afterJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AuditEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AuditEventsTable> {
  $$AuditEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get orgId =>
      $composableBuilder(column: $table.orgId, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<String> get entity =>
      $composableBuilder(column: $table.entity, builder: (column) => column);

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get action =>
      $composableBuilder(column: $table.action, builder: (column) => column);

  GeneratedColumn<String> get beforeJson => $composableBuilder(
    column: $table.beforeJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get afterJson =>
      $composableBuilder(column: $table.afterJson, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<bool> get synced =>
      $composableBuilder(column: $table.synced, builder: (column) => column);
}

class $$AuditEventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AuditEventsTable,
          AuditEvent,
          $$AuditEventsTableFilterComposer,
          $$AuditEventsTableOrderingComposer,
          $$AuditEventsTableAnnotationComposer,
          $$AuditEventsTableCreateCompanionBuilder,
          $$AuditEventsTableUpdateCompanionBuilder,
          (
            AuditEvent,
            BaseReferences<_$AppDatabase, $AuditEventsTable, AuditEvent>,
          ),
          AuditEvent,
          PrefetchHooks Function()
        > {
  $$AuditEventsTableTableManager(_$AppDatabase db, $AuditEventsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AuditEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AuditEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AuditEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> orgId = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<String> entity = const Value.absent(),
                Value<String> entityId = const Value.absent(),
                Value<String> action = const Value.absent(),
                Value<String?> beforeJson = const Value.absent(),
                Value<String?> afterJson = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<bool> synced = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AuditEventsCompanion(
                id: id,
                orgId: orgId,
                userId: userId,
                deviceId: deviceId,
                entity: entity,
                entityId: entityId,
                action: action,
                beforeJson: beforeJson,
                afterJson: afterJson,
                at: at,
                synced: synced,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String orgId,
                required String userId,
                required String deviceId,
                required String entity,
                required String entityId,
                required String action,
                Value<String?> beforeJson = const Value.absent(),
                Value<String?> afterJson = const Value.absent(),
                required DateTime at,
                Value<bool> synced = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AuditEventsCompanion.insert(
                id: id,
                orgId: orgId,
                userId: userId,
                deviceId: deviceId,
                entity: entity,
                entityId: entityId,
                action: action,
                beforeJson: beforeJson,
                afterJson: afterJson,
                at: at,
                synced: synced,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AuditEventsTable, AuditEvent>(table),
                  BaseReferences<_$AppDatabase, $AuditEventsTable, AuditEvent>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AuditEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AuditEventsTable,
      AuditEvent,
      $$AuditEventsTableFilterComposer,
      $$AuditEventsTableOrderingComposer,
      $$AuditEventsTableAnnotationComposer,
      $$AuditEventsTableCreateCompanionBuilder,
      $$AuditEventsTableUpdateCompanionBuilder,
      (
        AuditEvent,
        BaseReferences<_$AppDatabase, $AuditEventsTable, AuditEvent>,
      ),
      AuditEvent,
      PrefetchHooks Function()
    >;
typedef $$OutboxTableCreateCompanionBuilder = OutboxCompanion Function({
  Value<int> seq,
  required String entity,
  required String entityId,
  required String op,
  required String payloadJson,
  Value<int> attempts,
  Value<String?> lastError,
  Value<DateTime> createdAt,
});
typedef $$OutboxTableUpdateCompanionBuilder = OutboxCompanion Function({
  Value<int> seq,
  Value<String> entity,
  Value<String> entityId,
  Value<String> op,
  Value<String> payloadJson,
  Value<int> attempts,
  Value<String?> lastError,
  Value<DateTime> createdAt,
});

class $$OutboxTableFilterComposer
    extends Composer<_$AppDatabase, $OutboxTable> {
  $$OutboxTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entity => $composableBuilder(
    column: $table.entity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get op => $composableBuilder(
    column: $table.op,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get attempts => $composableBuilder(
    column: $table.attempts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OutboxTableOrderingComposer
    extends Composer<_$AppDatabase, $OutboxTable> {
  $$OutboxTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entity => $composableBuilder(
    column: $table.entity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get op => $composableBuilder(
    column: $table.op,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get attempts => $composableBuilder(
    column: $table.attempts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OutboxTableAnnotationComposer
    extends Composer<_$AppDatabase, $OutboxTable> {
  $$OutboxTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get seq =>
      $composableBuilder(column: $table.seq, builder: (column) => column);

  GeneratedColumn<String> get entity =>
      $composableBuilder(column: $table.entity, builder: (column) => column);

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get op =>
      $composableBuilder(column: $table.op, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get attempts =>
      $composableBuilder(column: $table.attempts, builder: (column) => column);

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$OutboxTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OutboxTable,
          OutboxEntry,
          $$OutboxTableFilterComposer,
          $$OutboxTableOrderingComposer,
          $$OutboxTableAnnotationComposer,
          $$OutboxTableCreateCompanionBuilder,
          $$OutboxTableUpdateCompanionBuilder,
          (
            OutboxEntry,
            BaseReferences<_$AppDatabase, $OutboxTable, OutboxEntry>,
          ),
          OutboxEntry,
          PrefetchHooks Function()
        > {
  $$OutboxTableTableManager(_$AppDatabase db, $OutboxTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OutboxTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OutboxTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OutboxTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> seq = const Value.absent(),
                Value<String> entity = const Value.absent(),
                Value<String> entityId = const Value.absent(),
                Value<String> op = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<int> attempts = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => OutboxCompanion(
                seq: seq,
                entity: entity,
                entityId: entityId,
                op: op,
                payloadJson: payloadJson,
                attempts: attempts,
                lastError: lastError,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> seq = const Value.absent(),
                required String entity,
                required String entityId,
                required String op,
                required String payloadJson,
                Value<int> attempts = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => OutboxCompanion.insert(
                seq: seq,
                entity: entity,
                entityId: entityId,
                op: op,
                payloadJson: payloadJson,
                attempts: attempts,
                lastError: lastError,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OutboxTable, OutboxEntry>(table),
                  BaseReferences<_$AppDatabase, $OutboxTable, OutboxEntry>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OutboxTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OutboxTable,
      OutboxEntry,
      $$OutboxTableFilterComposer,
      $$OutboxTableOrderingComposer,
      $$OutboxTableAnnotationComposer,
      $$OutboxTableCreateCompanionBuilder,
      $$OutboxTableUpdateCompanionBuilder,
      (OutboxEntry, BaseReferences<_$AppDatabase, $OutboxTable, OutboxEntry>),
      OutboxEntry,
      PrefetchHooks Function()
    >;
typedef $$KeyValuesTableCreateCompanionBuilder = KeyValuesCompanion Function({
  required String key,
  required String value,
  Value<int> rowid,
});
typedef $$KeyValuesTableUpdateCompanionBuilder = KeyValuesCompanion Function({
  Value<String> key,
  Value<String> value,
  Value<int> rowid,
});

class $$KeyValuesTableFilterComposer
    extends Composer<_$AppDatabase, $KeyValuesTable> {
  $$KeyValuesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$KeyValuesTableOrderingComposer
    extends Composer<_$AppDatabase, $KeyValuesTable> {
  $$KeyValuesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$KeyValuesTableAnnotationComposer
    extends Composer<_$AppDatabase, $KeyValuesTable> {
  $$KeyValuesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$KeyValuesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $KeyValuesTable,
          KeyValue,
          $$KeyValuesTableFilterComposer,
          $$KeyValuesTableOrderingComposer,
          $$KeyValuesTableAnnotationComposer,
          $$KeyValuesTableCreateCompanionBuilder,
          $$KeyValuesTableUpdateCompanionBuilder,
          (KeyValue, BaseReferences<_$AppDatabase, $KeyValuesTable, KeyValue>),
          KeyValue,
          PrefetchHooks Function()
        > {
  $$KeyValuesTableTableManager(_$AppDatabase db, $KeyValuesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$KeyValuesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$KeyValuesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$KeyValuesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => KeyValuesCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback: ({
            required String key,
            required String value,
            Value<int> rowid = const Value.absent(),
          }) => KeyValuesCompanion.insert(key: key, value: value, rowid: rowid),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$KeyValuesTable, KeyValue>(table),
                  BaseReferences<_$AppDatabase, $KeyValuesTable, KeyValue>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$KeyValuesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $KeyValuesTable,
      KeyValue,
      $$KeyValuesTableFilterComposer,
      $$KeyValuesTableOrderingComposer,
      $$KeyValuesTableAnnotationComposer,
      $$KeyValuesTableCreateCompanionBuilder,
      $$KeyValuesTableUpdateCompanionBuilder,
      (KeyValue, BaseReferences<_$AppDatabase, $KeyValuesTable, KeyValue>),
      KeyValue,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$SitesTableTableManager get sites =>
      $$SitesTableTableManager(_db, _db.sites);
  $$BuildingsTableTableManager get buildings =>
      $$BuildingsTableTableManager(_db, _db.buildings);
  $$FloorsTableTableManager get floors =>
      $$FloorsTableTableManager(_db, _db.floors);
  $$UnitsTableTableManager get units =>
      $$UnitsTableTableManager(_db, _db.units);
  $$RoomsTableTableManager get rooms =>
      $$RoomsTableTableManager(_db, _db.rooms);
  $$ImportBatchesTableTableManager get importBatches =>
      $$ImportBatchesTableTableManager(_db, _db.importBatches);
  $$RatingScalesTableTableManager get ratingScales =>
      $$RatingScalesTableTableManager(_db, _db.ratingScales);
  $$TemplatesTableTableManager get templates =>
      $$TemplatesTableTableManager(_db, _db.templates);
  $$TemplateCategoriesTableTableManager get templateCategories =>
      $$TemplateCategoriesTableTableManager(_db, _db.templateCategories);
  $$TemplateItemsTableTableManager get templateItems =>
      $$TemplateItemsTableTableManager(_db, _db.templateItems);
  $$ParameterAssignmentsTableTableManager get parameterAssignments =>
      $$ParameterAssignmentsTableTableManager(_db, _db.parameterAssignments);
  $$SurveysTableTableManager get surveys =>
      $$SurveysTableTableManager(_db, _db.surveys);
  $$ObservationsTableTableManager get observations =>
      $$ObservationsTableTableManager(_db, _db.observations);
  $$PhotosTableTableManager get photos =>
      $$PhotosTableTableManager(_db, _db.photos);
  $$ChangeRequestsTableTableManager get changeRequests =>
      $$ChangeRequestsTableTableManager(_db, _db.changeRequests);
  $$FloorPlansTableTableManager get floorPlans =>
      $$FloorPlansTableTableManager(_db, _db.floorPlans);
  $$SurveyProjectsTableTableManager get surveyProjects =>
      $$SurveyProjectsTableTableManager(_db, _db.surveyProjects);
  $$ProjectLocationsTableTableManager get projectLocations =>
      $$ProjectLocationsTableTableManager(_db, _db.projectLocations);
  $$ProjectComponentsTableTableManager get projectComponents =>
      $$ProjectComponentsTableTableManager(_db, _db.projectComponents);
  $$ProjectPlansTableTableManager get projectPlans =>
      $$ProjectPlansTableTableManager(_db, _db.projectPlans);
  $$ProjectMembersTableTableManager get projectMembers =>
      $$ProjectMembersTableTableManager(_db, _db.projectMembers);
  $$RolePermissionsTableTableManager get rolePermissions =>
      $$RolePermissionsTableTableManager(_db, _db.rolePermissions);
  $$CustomRolesTableTableManager get customRoles =>
      $$CustomRolesTableTableManager(_db, _db.customRoles);
  $$AuditEventsTableTableManager get auditEvents =>
      $$AuditEventsTableTableManager(_db, _db.auditEvents);
  $$OutboxTableTableManager get outbox =>
      $$OutboxTableTableManager(_db, _db.outbox);
  $$KeyValuesTableTableManager get keyValues =>
      $$KeyValuesTableTableManager(_db, _db.keyValues);
}
