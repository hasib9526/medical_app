// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $PatientsTable extends Patients with TableInfo<$PatientsTable, Patient> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PatientsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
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
  static const VerificationMeta _profileLabelMeta = const VerificationMeta(
    'profileLabel',
  );
  @override
  late final GeneratedColumn<String> profileLabel = GeneratedColumn<String>(
    'profile_label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ageMeta = const VerificationMeta('age');
  @override
  late final GeneratedColumn<int> age = GeneratedColumn<int>(
    'age',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bloodGroupMeta = const VerificationMeta(
    'bloodGroup',
  );
  @override
  late final GeneratedColumn<String> bloodGroup = GeneratedColumn<String>(
    'blood_group',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _allergiesMeta = const VerificationMeta(
    'allergies',
  );
  @override
  late final GeneratedColumn<String> allergies = GeneratedColumn<String>(
    'allergies',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ongoingPrescriptionsMeta =
      const VerificationMeta('ongoingPrescriptions');
  @override
  late final GeneratedColumn<String> ongoingPrescriptions =
      GeneratedColumn<String>(
        'ongoing_prescriptions',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _photoPathMeta = const VerificationMeta(
    'photoPath',
  );
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
    'photo_path',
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    uuid,
    name,
    profileLabel,
    age,
    bloodGroup,
    allergies,
    ongoingPrescriptions,
    photoPath,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'patients';
  @override
  VerificationContext validateIntegrity(
    Insertable<Patient> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('profile_label')) {
      context.handle(
        _profileLabelMeta,
        profileLabel.isAcceptableOrUnknown(
          data['profile_label']!,
          _profileLabelMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_profileLabelMeta);
    }
    if (data.containsKey('age')) {
      context.handle(
        _ageMeta,
        age.isAcceptableOrUnknown(data['age']!, _ageMeta),
      );
    } else if (isInserting) {
      context.missing(_ageMeta);
    }
    if (data.containsKey('blood_group')) {
      context.handle(
        _bloodGroupMeta,
        bloodGroup.isAcceptableOrUnknown(data['blood_group']!, _bloodGroupMeta),
      );
    }
    if (data.containsKey('allergies')) {
      context.handle(
        _allergiesMeta,
        allergies.isAcceptableOrUnknown(data['allergies']!, _allergiesMeta),
      );
    }
    if (data.containsKey('ongoing_prescriptions')) {
      context.handle(
        _ongoingPrescriptionsMeta,
        ongoingPrescriptions.isAcceptableOrUnknown(
          data['ongoing_prescriptions']!,
          _ongoingPrescriptionsMeta,
        ),
      );
    }
    if (data.containsKey('photo_path')) {
      context.handle(
        _photoPathMeta,
        photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Patient map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Patient(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      profileLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_label'],
      )!,
      age: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}age'],
      )!,
      bloodGroup: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}blood_group'],
      ),
      allergies: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}allergies'],
      ),
      ongoingPrescriptions: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ongoing_prescriptions'],
      ),
      photoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_path'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $PatientsTable createAlias(String alias) {
    return $PatientsTable(attachedDatabase, alias);
  }
}

class Patient extends DataClass implements Insertable<Patient> {
  final int id;
  final String uuid;
  final String name;
  final String profileLabel;
  final int age;
  final String? bloodGroup;
  final String? allergies;
  final String? ongoingPrescriptions;
  final String? photoPath;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Patient({
    required this.id,
    required this.uuid,
    required this.name,
    required this.profileLabel,
    required this.age,
    this.bloodGroup,
    this.allergies,
    this.ongoingPrescriptions,
    this.photoPath,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['uuid'] = Variable<String>(uuid);
    map['name'] = Variable<String>(name);
    map['profile_label'] = Variable<String>(profileLabel);
    map['age'] = Variable<int>(age);
    if (!nullToAbsent || bloodGroup != null) {
      map['blood_group'] = Variable<String>(bloodGroup);
    }
    if (!nullToAbsent || allergies != null) {
      map['allergies'] = Variable<String>(allergies);
    }
    if (!nullToAbsent || ongoingPrescriptions != null) {
      map['ongoing_prescriptions'] = Variable<String>(ongoingPrescriptions);
    }
    if (!nullToAbsent || photoPath != null) {
      map['photo_path'] = Variable<String>(photoPath);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  PatientsCompanion toCompanion(bool nullToAbsent) {
    return PatientsCompanion(
      id: Value(id),
      uuid: Value(uuid),
      name: Value(name),
      profileLabel: Value(profileLabel),
      age: Value(age),
      bloodGroup: bloodGroup == null && nullToAbsent
          ? const Value.absent()
          : Value(bloodGroup),
      allergies: allergies == null && nullToAbsent
          ? const Value.absent()
          : Value(allergies),
      ongoingPrescriptions: ongoingPrescriptions == null && nullToAbsent
          ? const Value.absent()
          : Value(ongoingPrescriptions),
      photoPath: photoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoPath),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Patient.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Patient(
      id: serializer.fromJson<int>(json['id']),
      uuid: serializer.fromJson<String>(json['uuid']),
      name: serializer.fromJson<String>(json['name']),
      profileLabel: serializer.fromJson<String>(json['profileLabel']),
      age: serializer.fromJson<int>(json['age']),
      bloodGroup: serializer.fromJson<String?>(json['bloodGroup']),
      allergies: serializer.fromJson<String?>(json['allergies']),
      ongoingPrescriptions: serializer.fromJson<String?>(
        json['ongoingPrescriptions'],
      ),
      photoPath: serializer.fromJson<String?>(json['photoPath']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'uuid': serializer.toJson<String>(uuid),
      'name': serializer.toJson<String>(name),
      'profileLabel': serializer.toJson<String>(profileLabel),
      'age': serializer.toJson<int>(age),
      'bloodGroup': serializer.toJson<String?>(bloodGroup),
      'allergies': serializer.toJson<String?>(allergies),
      'ongoingPrescriptions': serializer.toJson<String?>(ongoingPrescriptions),
      'photoPath': serializer.toJson<String?>(photoPath),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Patient copyWith({
    int? id,
    String? uuid,
    String? name,
    String? profileLabel,
    int? age,
    Value<String?> bloodGroup = const Value.absent(),
    Value<String?> allergies = const Value.absent(),
    Value<String?> ongoingPrescriptions = const Value.absent(),
    Value<String?> photoPath = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Patient(
    id: id ?? this.id,
    uuid: uuid ?? this.uuid,
    name: name ?? this.name,
    profileLabel: profileLabel ?? this.profileLabel,
    age: age ?? this.age,
    bloodGroup: bloodGroup.present ? bloodGroup.value : this.bloodGroup,
    allergies: allergies.present ? allergies.value : this.allergies,
    ongoingPrescriptions: ongoingPrescriptions.present
        ? ongoingPrescriptions.value
        : this.ongoingPrescriptions,
    photoPath: photoPath.present ? photoPath.value : this.photoPath,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Patient copyWithCompanion(PatientsCompanion data) {
    return Patient(
      id: data.id.present ? data.id.value : this.id,
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      name: data.name.present ? data.name.value : this.name,
      profileLabel: data.profileLabel.present
          ? data.profileLabel.value
          : this.profileLabel,
      age: data.age.present ? data.age.value : this.age,
      bloodGroup: data.bloodGroup.present
          ? data.bloodGroup.value
          : this.bloodGroup,
      allergies: data.allergies.present ? data.allergies.value : this.allergies,
      ongoingPrescriptions: data.ongoingPrescriptions.present
          ? data.ongoingPrescriptions.value
          : this.ongoingPrescriptions,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Patient(')
          ..write('id: $id, ')
          ..write('uuid: $uuid, ')
          ..write('name: $name, ')
          ..write('profileLabel: $profileLabel, ')
          ..write('age: $age, ')
          ..write('bloodGroup: $bloodGroup, ')
          ..write('allergies: $allergies, ')
          ..write('ongoingPrescriptions: $ongoingPrescriptions, ')
          ..write('photoPath: $photoPath, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    uuid,
    name,
    profileLabel,
    age,
    bloodGroup,
    allergies,
    ongoingPrescriptions,
    photoPath,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Patient &&
          other.id == this.id &&
          other.uuid == this.uuid &&
          other.name == this.name &&
          other.profileLabel == this.profileLabel &&
          other.age == this.age &&
          other.bloodGroup == this.bloodGroup &&
          other.allergies == this.allergies &&
          other.ongoingPrescriptions == this.ongoingPrescriptions &&
          other.photoPath == this.photoPath &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class PatientsCompanion extends UpdateCompanion<Patient> {
  final Value<int> id;
  final Value<String> uuid;
  final Value<String> name;
  final Value<String> profileLabel;
  final Value<int> age;
  final Value<String?> bloodGroup;
  final Value<String?> allergies;
  final Value<String?> ongoingPrescriptions;
  final Value<String?> photoPath;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const PatientsCompanion({
    this.id = const Value.absent(),
    this.uuid = const Value.absent(),
    this.name = const Value.absent(),
    this.profileLabel = const Value.absent(),
    this.age = const Value.absent(),
    this.bloodGroup = const Value.absent(),
    this.allergies = const Value.absent(),
    this.ongoingPrescriptions = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  PatientsCompanion.insert({
    this.id = const Value.absent(),
    required String uuid,
    required String name,
    required String profileLabel,
    required int age,
    this.bloodGroup = const Value.absent(),
    this.allergies = const Value.absent(),
    this.ongoingPrescriptions = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : uuid = Value(uuid),
       name = Value(name),
       profileLabel = Value(profileLabel),
       age = Value(age);
  static Insertable<Patient> custom({
    Expression<int>? id,
    Expression<String>? uuid,
    Expression<String>? name,
    Expression<String>? profileLabel,
    Expression<int>? age,
    Expression<String>? bloodGroup,
    Expression<String>? allergies,
    Expression<String>? ongoingPrescriptions,
    Expression<String>? photoPath,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (uuid != null) 'uuid': uuid,
      if (name != null) 'name': name,
      if (profileLabel != null) 'profile_label': profileLabel,
      if (age != null) 'age': age,
      if (bloodGroup != null) 'blood_group': bloodGroup,
      if (allergies != null) 'allergies': allergies,
      if (ongoingPrescriptions != null)
        'ongoing_prescriptions': ongoingPrescriptions,
      if (photoPath != null) 'photo_path': photoPath,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  PatientsCompanion copyWith({
    Value<int>? id,
    Value<String>? uuid,
    Value<String>? name,
    Value<String>? profileLabel,
    Value<int>? age,
    Value<String?>? bloodGroup,
    Value<String?>? allergies,
    Value<String?>? ongoingPrescriptions,
    Value<String?>? photoPath,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return PatientsCompanion(
      id: id ?? this.id,
      uuid: uuid ?? this.uuid,
      name: name ?? this.name,
      profileLabel: profileLabel ?? this.profileLabel,
      age: age ?? this.age,
      bloodGroup: bloodGroup ?? this.bloodGroup,
      allergies: allergies ?? this.allergies,
      ongoingPrescriptions: ongoingPrescriptions ?? this.ongoingPrescriptions,
      photoPath: photoPath ?? this.photoPath,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (profileLabel.present) {
      map['profile_label'] = Variable<String>(profileLabel.value);
    }
    if (age.present) {
      map['age'] = Variable<int>(age.value);
    }
    if (bloodGroup.present) {
      map['blood_group'] = Variable<String>(bloodGroup.value);
    }
    if (allergies.present) {
      map['allergies'] = Variable<String>(allergies.value);
    }
    if (ongoingPrescriptions.present) {
      map['ongoing_prescriptions'] = Variable<String>(
        ongoingPrescriptions.value,
      );
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PatientsCompanion(')
          ..write('id: $id, ')
          ..write('uuid: $uuid, ')
          ..write('name: $name, ')
          ..write('profileLabel: $profileLabel, ')
          ..write('age: $age, ')
          ..write('bloodGroup: $bloodGroup, ')
          ..write('allergies: $allergies, ')
          ..write('ongoingPrescriptions: $ongoingPrescriptions, ')
          ..write('photoPath: $photoPath, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $DoctorsTable extends Doctors with TableInfo<$DoctorsTable, Doctor> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DoctorsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _patientIdMeta = const VerificationMeta(
    'patientId',
  );
  @override
  late final GeneratedColumn<int> patientId = GeneratedColumn<int>(
    'patient_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES patients (id)',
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
  static const VerificationMeta _specializationMeta = const VerificationMeta(
    'specialization',
  );
  @override
  late final GeneratedColumn<String> specialization = GeneratedColumn<String>(
    'specialization',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _chamberAddressMeta = const VerificationMeta(
    'chamberAddress',
  );
  @override
  late final GeneratedColumn<String> chamberAddress = GeneratedColumn<String>(
    'chamber_address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _phoneNumberMeta = const VerificationMeta(
    'phoneNumber',
  );
  @override
  late final GeneratedColumn<String> phoneNumber = GeneratedColumn<String>(
    'phone_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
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
    id,
    uuid,
    patientId,
    name,
    specialization,
    chamberAddress,
    phoneNumber,
    email,
    notes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'doctors';
  @override
  VerificationContext validateIntegrity(
    Insertable<Doctor> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('patient_id')) {
      context.handle(
        _patientIdMeta,
        patientId.isAcceptableOrUnknown(data['patient_id']!, _patientIdMeta),
      );
    } else if (isInserting) {
      context.missing(_patientIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('specialization')) {
      context.handle(
        _specializationMeta,
        specialization.isAcceptableOrUnknown(
          data['specialization']!,
          _specializationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_specializationMeta);
    }
    if (data.containsKey('chamber_address')) {
      context.handle(
        _chamberAddressMeta,
        chamberAddress.isAcceptableOrUnknown(
          data['chamber_address']!,
          _chamberAddressMeta,
        ),
      );
    }
    if (data.containsKey('phone_number')) {
      context.handle(
        _phoneNumberMeta,
        phoneNumber.isAcceptableOrUnknown(
          data['phone_number']!,
          _phoneNumberMeta,
        ),
      );
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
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
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Doctor map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Doctor(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      patientId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}patient_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      specialization: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}specialization'],
      )!,
      chamberAddress: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chamber_address'],
      ),
      phoneNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone_number'],
      ),
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $DoctorsTable createAlias(String alias) {
    return $DoctorsTable(attachedDatabase, alias);
  }
}

class Doctor extends DataClass implements Insertable<Doctor> {
  final int id;
  final String uuid;
  final int patientId;
  final String name;
  final String specialization;
  final String? chamberAddress;
  final String? phoneNumber;
  final String? email;
  final String? notes;
  final DateTime createdAt;
  const Doctor({
    required this.id,
    required this.uuid,
    required this.patientId,
    required this.name,
    required this.specialization,
    this.chamberAddress,
    this.phoneNumber,
    this.email,
    this.notes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['uuid'] = Variable<String>(uuid);
    map['patient_id'] = Variable<int>(patientId);
    map['name'] = Variable<String>(name);
    map['specialization'] = Variable<String>(specialization);
    if (!nullToAbsent || chamberAddress != null) {
      map['chamber_address'] = Variable<String>(chamberAddress);
    }
    if (!nullToAbsent || phoneNumber != null) {
      map['phone_number'] = Variable<String>(phoneNumber);
    }
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  DoctorsCompanion toCompanion(bool nullToAbsent) {
    return DoctorsCompanion(
      id: Value(id),
      uuid: Value(uuid),
      patientId: Value(patientId),
      name: Value(name),
      specialization: Value(specialization),
      chamberAddress: chamberAddress == null && nullToAbsent
          ? const Value.absent()
          : Value(chamberAddress),
      phoneNumber: phoneNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(phoneNumber),
      email: email == null && nullToAbsent
          ? const Value.absent()
          : Value(email),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory Doctor.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Doctor(
      id: serializer.fromJson<int>(json['id']),
      uuid: serializer.fromJson<String>(json['uuid']),
      patientId: serializer.fromJson<int>(json['patientId']),
      name: serializer.fromJson<String>(json['name']),
      specialization: serializer.fromJson<String>(json['specialization']),
      chamberAddress: serializer.fromJson<String?>(json['chamberAddress']),
      phoneNumber: serializer.fromJson<String?>(json['phoneNumber']),
      email: serializer.fromJson<String?>(json['email']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'uuid': serializer.toJson<String>(uuid),
      'patientId': serializer.toJson<int>(patientId),
      'name': serializer.toJson<String>(name),
      'specialization': serializer.toJson<String>(specialization),
      'chamberAddress': serializer.toJson<String?>(chamberAddress),
      'phoneNumber': serializer.toJson<String?>(phoneNumber),
      'email': serializer.toJson<String?>(email),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Doctor copyWith({
    int? id,
    String? uuid,
    int? patientId,
    String? name,
    String? specialization,
    Value<String?> chamberAddress = const Value.absent(),
    Value<String?> phoneNumber = const Value.absent(),
    Value<String?> email = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
  }) => Doctor(
    id: id ?? this.id,
    uuid: uuid ?? this.uuid,
    patientId: patientId ?? this.patientId,
    name: name ?? this.name,
    specialization: specialization ?? this.specialization,
    chamberAddress: chamberAddress.present
        ? chamberAddress.value
        : this.chamberAddress,
    phoneNumber: phoneNumber.present ? phoneNumber.value : this.phoneNumber,
    email: email.present ? email.value : this.email,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
  );
  Doctor copyWithCompanion(DoctorsCompanion data) {
    return Doctor(
      id: data.id.present ? data.id.value : this.id,
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      patientId: data.patientId.present ? data.patientId.value : this.patientId,
      name: data.name.present ? data.name.value : this.name,
      specialization: data.specialization.present
          ? data.specialization.value
          : this.specialization,
      chamberAddress: data.chamberAddress.present
          ? data.chamberAddress.value
          : this.chamberAddress,
      phoneNumber: data.phoneNumber.present
          ? data.phoneNumber.value
          : this.phoneNumber,
      email: data.email.present ? data.email.value : this.email,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Doctor(')
          ..write('id: $id, ')
          ..write('uuid: $uuid, ')
          ..write('patientId: $patientId, ')
          ..write('name: $name, ')
          ..write('specialization: $specialization, ')
          ..write('chamberAddress: $chamberAddress, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('email: $email, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    uuid,
    patientId,
    name,
    specialization,
    chamberAddress,
    phoneNumber,
    email,
    notes,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Doctor &&
          other.id == this.id &&
          other.uuid == this.uuid &&
          other.patientId == this.patientId &&
          other.name == this.name &&
          other.specialization == this.specialization &&
          other.chamberAddress == this.chamberAddress &&
          other.phoneNumber == this.phoneNumber &&
          other.email == this.email &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class DoctorsCompanion extends UpdateCompanion<Doctor> {
  final Value<int> id;
  final Value<String> uuid;
  final Value<int> patientId;
  final Value<String> name;
  final Value<String> specialization;
  final Value<String?> chamberAddress;
  final Value<String?> phoneNumber;
  final Value<String?> email;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  const DoctorsCompanion({
    this.id = const Value.absent(),
    this.uuid = const Value.absent(),
    this.patientId = const Value.absent(),
    this.name = const Value.absent(),
    this.specialization = const Value.absent(),
    this.chamberAddress = const Value.absent(),
    this.phoneNumber = const Value.absent(),
    this.email = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  DoctorsCompanion.insert({
    this.id = const Value.absent(),
    required String uuid,
    required int patientId,
    required String name,
    required String specialization,
    this.chamberAddress = const Value.absent(),
    this.phoneNumber = const Value.absent(),
    this.email = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : uuid = Value(uuid),
       patientId = Value(patientId),
       name = Value(name),
       specialization = Value(specialization);
  static Insertable<Doctor> custom({
    Expression<int>? id,
    Expression<String>? uuid,
    Expression<int>? patientId,
    Expression<String>? name,
    Expression<String>? specialization,
    Expression<String>? chamberAddress,
    Expression<String>? phoneNumber,
    Expression<String>? email,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (uuid != null) 'uuid': uuid,
      if (patientId != null) 'patient_id': patientId,
      if (name != null) 'name': name,
      if (specialization != null) 'specialization': specialization,
      if (chamberAddress != null) 'chamber_address': chamberAddress,
      if (phoneNumber != null) 'phone_number': phoneNumber,
      if (email != null) 'email': email,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  DoctorsCompanion copyWith({
    Value<int>? id,
    Value<String>? uuid,
    Value<int>? patientId,
    Value<String>? name,
    Value<String>? specialization,
    Value<String?>? chamberAddress,
    Value<String?>? phoneNumber,
    Value<String?>? email,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
  }) {
    return DoctorsCompanion(
      id: id ?? this.id,
      uuid: uuid ?? this.uuid,
      patientId: patientId ?? this.patientId,
      name: name ?? this.name,
      specialization: specialization ?? this.specialization,
      chamberAddress: chamberAddress ?? this.chamberAddress,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      email: email ?? this.email,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (patientId.present) {
      map['patient_id'] = Variable<int>(patientId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (specialization.present) {
      map['specialization'] = Variable<String>(specialization.value);
    }
    if (chamberAddress.present) {
      map['chamber_address'] = Variable<String>(chamberAddress.value);
    }
    if (phoneNumber.present) {
      map['phone_number'] = Variable<String>(phoneNumber.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DoctorsCompanion(')
          ..write('id: $id, ')
          ..write('uuid: $uuid, ')
          ..write('patientId: $patientId, ')
          ..write('name: $name, ')
          ..write('specialization: $specialization, ')
          ..write('chamberAddress: $chamberAddress, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('email: $email, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $MedicinesTable extends Medicines
    with TableInfo<$MedicinesTable, Medicine> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MedicinesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _brandNameMeta = const VerificationMeta(
    'brandName',
  );
  @override
  late final GeneratedColumn<String> brandName = GeneratedColumn<String>(
    'brand_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _genericNameMeta = const VerificationMeta(
    'genericName',
  );
  @override
  late final GeneratedColumn<String> genericName = GeneratedColumn<String>(
    'generic_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _manufacturerMeta = const VerificationMeta(
    'manufacturer',
  );
  @override
  late final GeneratedColumn<String> manufacturer = GeneratedColumn<String>(
    'manufacturer',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _strengthMeta = const VerificationMeta(
    'strength',
  );
  @override
  late final GeneratedColumn<String> strength = GeneratedColumn<String>(
    'strength',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _formMeta = const VerificationMeta('form');
  @override
  late final GeneratedColumn<String> form = GeneratedColumn<String>(
    'form',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _indicationsMeta = const VerificationMeta(
    'indications',
  );
  @override
  late final GeneratedColumn<String> indications = GeneratedColumn<String>(
    'indications',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sideEffectsMeta = const VerificationMeta(
    'sideEffects',
  );
  @override
  late final GeneratedColumn<String> sideEffects = GeneratedColumn<String>(
    'side_effects',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contraindicationsMeta = const VerificationMeta(
    'contraindications',
  );
  @override
  late final GeneratedColumn<String> contraindications =
      GeneratedColumn<String>(
        'contraindications',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _adultDosageMeta = const VerificationMeta(
    'adultDosage',
  );
  @override
  late final GeneratedColumn<String> adultDosage = GeneratedColumn<String>(
    'adult_dosage',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _childDosageMeta = const VerificationMeta(
    'childDosage',
  );
  @override
  late final GeneratedColumn<String> childDosage = GeneratedColumn<String>(
    'child_dosage',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fdaPregnancyCategoryMeta =
      const VerificationMeta('fdaPregnancyCategory');
  @override
  late final GeneratedColumn<String> fdaPregnancyCategory =
      GeneratedColumn<String>(
        'fda_pregnancy_category',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _storageInstructionsMeta =
      const VerificationMeta('storageInstructions');
  @override
  late final GeneratedColumn<String> storageInstructions =
      GeneratedColumn<String>(
        'storage_instructions',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _isOtcMeta = const VerificationMeta('isOtc');
  @override
  late final GeneratedColumn<bool> isOtc = GeneratedColumn<bool>(
    'is_otc',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_otc" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _searchTokensMeta = const VerificationMeta(
    'searchTokens',
  );
  @override
  late final GeneratedColumn<String> searchTokens = GeneratedColumn<String>(
    'search_tokens',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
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
    id,
    uuid,
    brandName,
    genericName,
    manufacturer,
    strength,
    form,
    indications,
    sideEffects,
    contraindications,
    adultDosage,
    childDosage,
    fdaPregnancyCategory,
    storageInstructions,
    isOtc,
    searchTokens,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'medicines';
  @override
  VerificationContext validateIntegrity(
    Insertable<Medicine> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('brand_name')) {
      context.handle(
        _brandNameMeta,
        brandName.isAcceptableOrUnknown(data['brand_name']!, _brandNameMeta),
      );
    } else if (isInserting) {
      context.missing(_brandNameMeta);
    }
    if (data.containsKey('generic_name')) {
      context.handle(
        _genericNameMeta,
        genericName.isAcceptableOrUnknown(
          data['generic_name']!,
          _genericNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_genericNameMeta);
    }
    if (data.containsKey('manufacturer')) {
      context.handle(
        _manufacturerMeta,
        manufacturer.isAcceptableOrUnknown(
          data['manufacturer']!,
          _manufacturerMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_manufacturerMeta);
    }
    if (data.containsKey('strength')) {
      context.handle(
        _strengthMeta,
        strength.isAcceptableOrUnknown(data['strength']!, _strengthMeta),
      );
    } else if (isInserting) {
      context.missing(_strengthMeta);
    }
    if (data.containsKey('form')) {
      context.handle(
        _formMeta,
        form.isAcceptableOrUnknown(data['form']!, _formMeta),
      );
    } else if (isInserting) {
      context.missing(_formMeta);
    }
    if (data.containsKey('indications')) {
      context.handle(
        _indicationsMeta,
        indications.isAcceptableOrUnknown(
          data['indications']!,
          _indicationsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_indicationsMeta);
    }
    if (data.containsKey('side_effects')) {
      context.handle(
        _sideEffectsMeta,
        sideEffects.isAcceptableOrUnknown(
          data['side_effects']!,
          _sideEffectsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sideEffectsMeta);
    }
    if (data.containsKey('contraindications')) {
      context.handle(
        _contraindicationsMeta,
        contraindications.isAcceptableOrUnknown(
          data['contraindications']!,
          _contraindicationsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contraindicationsMeta);
    }
    if (data.containsKey('adult_dosage')) {
      context.handle(
        _adultDosageMeta,
        adultDosage.isAcceptableOrUnknown(
          data['adult_dosage']!,
          _adultDosageMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_adultDosageMeta);
    }
    if (data.containsKey('child_dosage')) {
      context.handle(
        _childDosageMeta,
        childDosage.isAcceptableOrUnknown(
          data['child_dosage']!,
          _childDosageMeta,
        ),
      );
    }
    if (data.containsKey('fda_pregnancy_category')) {
      context.handle(
        _fdaPregnancyCategoryMeta,
        fdaPregnancyCategory.isAcceptableOrUnknown(
          data['fda_pregnancy_category']!,
          _fdaPregnancyCategoryMeta,
        ),
      );
    }
    if (data.containsKey('storage_instructions')) {
      context.handle(
        _storageInstructionsMeta,
        storageInstructions.isAcceptableOrUnknown(
          data['storage_instructions']!,
          _storageInstructionsMeta,
        ),
      );
    }
    if (data.containsKey('is_otc')) {
      context.handle(
        _isOtcMeta,
        isOtc.isAcceptableOrUnknown(data['is_otc']!, _isOtcMeta),
      );
    }
    if (data.containsKey('search_tokens')) {
      context.handle(
        _searchTokensMeta,
        searchTokens.isAcceptableOrUnknown(
          data['search_tokens']!,
          _searchTokensMeta,
        ),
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
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Medicine map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Medicine(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      brandName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}brand_name'],
      )!,
      genericName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}generic_name'],
      )!,
      manufacturer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}manufacturer'],
      )!,
      strength: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}strength'],
      )!,
      form: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}form'],
      )!,
      indications: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}indications'],
      )!,
      sideEffects: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}side_effects'],
      )!,
      contraindications: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}contraindications'],
      )!,
      adultDosage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}adult_dosage'],
      )!,
      childDosage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}child_dosage'],
      ),
      fdaPregnancyCategory: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fda_pregnancy_category'],
      ),
      storageInstructions: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}storage_instructions'],
      ),
      isOtc: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_otc'],
      )!,
      searchTokens: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}search_tokens'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $MedicinesTable createAlias(String alias) {
    return $MedicinesTable(attachedDatabase, alias);
  }
}

class Medicine extends DataClass implements Insertable<Medicine> {
  final int id;
  final String uuid;
  final String brandName;
  final String genericName;
  final String manufacturer;
  final String strength;
  final String form;
  final String indications;
  final String sideEffects;
  final String contraindications;
  final String adultDosage;
  final String? childDosage;
  final String? fdaPregnancyCategory;
  final String? storageInstructions;
  final bool isOtc;
  final String searchTokens;
  final DateTime createdAt;
  const Medicine({
    required this.id,
    required this.uuid,
    required this.brandName,
    required this.genericName,
    required this.manufacturer,
    required this.strength,
    required this.form,
    required this.indications,
    required this.sideEffects,
    required this.contraindications,
    required this.adultDosage,
    this.childDosage,
    this.fdaPregnancyCategory,
    this.storageInstructions,
    required this.isOtc,
    required this.searchTokens,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['uuid'] = Variable<String>(uuid);
    map['brand_name'] = Variable<String>(brandName);
    map['generic_name'] = Variable<String>(genericName);
    map['manufacturer'] = Variable<String>(manufacturer);
    map['strength'] = Variable<String>(strength);
    map['form'] = Variable<String>(form);
    map['indications'] = Variable<String>(indications);
    map['side_effects'] = Variable<String>(sideEffects);
    map['contraindications'] = Variable<String>(contraindications);
    map['adult_dosage'] = Variable<String>(adultDosage);
    if (!nullToAbsent || childDosage != null) {
      map['child_dosage'] = Variable<String>(childDosage);
    }
    if (!nullToAbsent || fdaPregnancyCategory != null) {
      map['fda_pregnancy_category'] = Variable<String>(fdaPregnancyCategory);
    }
    if (!nullToAbsent || storageInstructions != null) {
      map['storage_instructions'] = Variable<String>(storageInstructions);
    }
    map['is_otc'] = Variable<bool>(isOtc);
    map['search_tokens'] = Variable<String>(searchTokens);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  MedicinesCompanion toCompanion(bool nullToAbsent) {
    return MedicinesCompanion(
      id: Value(id),
      uuid: Value(uuid),
      brandName: Value(brandName),
      genericName: Value(genericName),
      manufacturer: Value(manufacturer),
      strength: Value(strength),
      form: Value(form),
      indications: Value(indications),
      sideEffects: Value(sideEffects),
      contraindications: Value(contraindications),
      adultDosage: Value(adultDosage),
      childDosage: childDosage == null && nullToAbsent
          ? const Value.absent()
          : Value(childDosage),
      fdaPregnancyCategory: fdaPregnancyCategory == null && nullToAbsent
          ? const Value.absent()
          : Value(fdaPregnancyCategory),
      storageInstructions: storageInstructions == null && nullToAbsent
          ? const Value.absent()
          : Value(storageInstructions),
      isOtc: Value(isOtc),
      searchTokens: Value(searchTokens),
      createdAt: Value(createdAt),
    );
  }

  factory Medicine.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Medicine(
      id: serializer.fromJson<int>(json['id']),
      uuid: serializer.fromJson<String>(json['uuid']),
      brandName: serializer.fromJson<String>(json['brandName']),
      genericName: serializer.fromJson<String>(json['genericName']),
      manufacturer: serializer.fromJson<String>(json['manufacturer']),
      strength: serializer.fromJson<String>(json['strength']),
      form: serializer.fromJson<String>(json['form']),
      indications: serializer.fromJson<String>(json['indications']),
      sideEffects: serializer.fromJson<String>(json['sideEffects']),
      contraindications: serializer.fromJson<String>(json['contraindications']),
      adultDosage: serializer.fromJson<String>(json['adultDosage']),
      childDosage: serializer.fromJson<String?>(json['childDosage']),
      fdaPregnancyCategory: serializer.fromJson<String?>(
        json['fdaPregnancyCategory'],
      ),
      storageInstructions: serializer.fromJson<String?>(
        json['storageInstructions'],
      ),
      isOtc: serializer.fromJson<bool>(json['isOtc']),
      searchTokens: serializer.fromJson<String>(json['searchTokens']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'uuid': serializer.toJson<String>(uuid),
      'brandName': serializer.toJson<String>(brandName),
      'genericName': serializer.toJson<String>(genericName),
      'manufacturer': serializer.toJson<String>(manufacturer),
      'strength': serializer.toJson<String>(strength),
      'form': serializer.toJson<String>(form),
      'indications': serializer.toJson<String>(indications),
      'sideEffects': serializer.toJson<String>(sideEffects),
      'contraindications': serializer.toJson<String>(contraindications),
      'adultDosage': serializer.toJson<String>(adultDosage),
      'childDosage': serializer.toJson<String?>(childDosage),
      'fdaPregnancyCategory': serializer.toJson<String?>(fdaPregnancyCategory),
      'storageInstructions': serializer.toJson<String?>(storageInstructions),
      'isOtc': serializer.toJson<bool>(isOtc),
      'searchTokens': serializer.toJson<String>(searchTokens),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Medicine copyWith({
    int? id,
    String? uuid,
    String? brandName,
    String? genericName,
    String? manufacturer,
    String? strength,
    String? form,
    String? indications,
    String? sideEffects,
    String? contraindications,
    String? adultDosage,
    Value<String?> childDosage = const Value.absent(),
    Value<String?> fdaPregnancyCategory = const Value.absent(),
    Value<String?> storageInstructions = const Value.absent(),
    bool? isOtc,
    String? searchTokens,
    DateTime? createdAt,
  }) => Medicine(
    id: id ?? this.id,
    uuid: uuid ?? this.uuid,
    brandName: brandName ?? this.brandName,
    genericName: genericName ?? this.genericName,
    manufacturer: manufacturer ?? this.manufacturer,
    strength: strength ?? this.strength,
    form: form ?? this.form,
    indications: indications ?? this.indications,
    sideEffects: sideEffects ?? this.sideEffects,
    contraindications: contraindications ?? this.contraindications,
    adultDosage: adultDosage ?? this.adultDosage,
    childDosage: childDosage.present ? childDosage.value : this.childDosage,
    fdaPregnancyCategory: fdaPregnancyCategory.present
        ? fdaPregnancyCategory.value
        : this.fdaPregnancyCategory,
    storageInstructions: storageInstructions.present
        ? storageInstructions.value
        : this.storageInstructions,
    isOtc: isOtc ?? this.isOtc,
    searchTokens: searchTokens ?? this.searchTokens,
    createdAt: createdAt ?? this.createdAt,
  );
  Medicine copyWithCompanion(MedicinesCompanion data) {
    return Medicine(
      id: data.id.present ? data.id.value : this.id,
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      brandName: data.brandName.present ? data.brandName.value : this.brandName,
      genericName: data.genericName.present
          ? data.genericName.value
          : this.genericName,
      manufacturer: data.manufacturer.present
          ? data.manufacturer.value
          : this.manufacturer,
      strength: data.strength.present ? data.strength.value : this.strength,
      form: data.form.present ? data.form.value : this.form,
      indications: data.indications.present
          ? data.indications.value
          : this.indications,
      sideEffects: data.sideEffects.present
          ? data.sideEffects.value
          : this.sideEffects,
      contraindications: data.contraindications.present
          ? data.contraindications.value
          : this.contraindications,
      adultDosage: data.adultDosage.present
          ? data.adultDosage.value
          : this.adultDosage,
      childDosage: data.childDosage.present
          ? data.childDosage.value
          : this.childDosage,
      fdaPregnancyCategory: data.fdaPregnancyCategory.present
          ? data.fdaPregnancyCategory.value
          : this.fdaPregnancyCategory,
      storageInstructions: data.storageInstructions.present
          ? data.storageInstructions.value
          : this.storageInstructions,
      isOtc: data.isOtc.present ? data.isOtc.value : this.isOtc,
      searchTokens: data.searchTokens.present
          ? data.searchTokens.value
          : this.searchTokens,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Medicine(')
          ..write('id: $id, ')
          ..write('uuid: $uuid, ')
          ..write('brandName: $brandName, ')
          ..write('genericName: $genericName, ')
          ..write('manufacturer: $manufacturer, ')
          ..write('strength: $strength, ')
          ..write('form: $form, ')
          ..write('indications: $indications, ')
          ..write('sideEffects: $sideEffects, ')
          ..write('contraindications: $contraindications, ')
          ..write('adultDosage: $adultDosage, ')
          ..write('childDosage: $childDosage, ')
          ..write('fdaPregnancyCategory: $fdaPregnancyCategory, ')
          ..write('storageInstructions: $storageInstructions, ')
          ..write('isOtc: $isOtc, ')
          ..write('searchTokens: $searchTokens, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    uuid,
    brandName,
    genericName,
    manufacturer,
    strength,
    form,
    indications,
    sideEffects,
    contraindications,
    adultDosage,
    childDosage,
    fdaPregnancyCategory,
    storageInstructions,
    isOtc,
    searchTokens,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Medicine &&
          other.id == this.id &&
          other.uuid == this.uuid &&
          other.brandName == this.brandName &&
          other.genericName == this.genericName &&
          other.manufacturer == this.manufacturer &&
          other.strength == this.strength &&
          other.form == this.form &&
          other.indications == this.indications &&
          other.sideEffects == this.sideEffects &&
          other.contraindications == this.contraindications &&
          other.adultDosage == this.adultDosage &&
          other.childDosage == this.childDosage &&
          other.fdaPregnancyCategory == this.fdaPregnancyCategory &&
          other.storageInstructions == this.storageInstructions &&
          other.isOtc == this.isOtc &&
          other.searchTokens == this.searchTokens &&
          other.createdAt == this.createdAt);
}

class MedicinesCompanion extends UpdateCompanion<Medicine> {
  final Value<int> id;
  final Value<String> uuid;
  final Value<String> brandName;
  final Value<String> genericName;
  final Value<String> manufacturer;
  final Value<String> strength;
  final Value<String> form;
  final Value<String> indications;
  final Value<String> sideEffects;
  final Value<String> contraindications;
  final Value<String> adultDosage;
  final Value<String?> childDosage;
  final Value<String?> fdaPregnancyCategory;
  final Value<String?> storageInstructions;
  final Value<bool> isOtc;
  final Value<String> searchTokens;
  final Value<DateTime> createdAt;
  const MedicinesCompanion({
    this.id = const Value.absent(),
    this.uuid = const Value.absent(),
    this.brandName = const Value.absent(),
    this.genericName = const Value.absent(),
    this.manufacturer = const Value.absent(),
    this.strength = const Value.absent(),
    this.form = const Value.absent(),
    this.indications = const Value.absent(),
    this.sideEffects = const Value.absent(),
    this.contraindications = const Value.absent(),
    this.adultDosage = const Value.absent(),
    this.childDosage = const Value.absent(),
    this.fdaPregnancyCategory = const Value.absent(),
    this.storageInstructions = const Value.absent(),
    this.isOtc = const Value.absent(),
    this.searchTokens = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  MedicinesCompanion.insert({
    this.id = const Value.absent(),
    required String uuid,
    required String brandName,
    required String genericName,
    required String manufacturer,
    required String strength,
    required String form,
    required String indications,
    required String sideEffects,
    required String contraindications,
    required String adultDosage,
    this.childDosage = const Value.absent(),
    this.fdaPregnancyCategory = const Value.absent(),
    this.storageInstructions = const Value.absent(),
    this.isOtc = const Value.absent(),
    this.searchTokens = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : uuid = Value(uuid),
       brandName = Value(brandName),
       genericName = Value(genericName),
       manufacturer = Value(manufacturer),
       strength = Value(strength),
       form = Value(form),
       indications = Value(indications),
       sideEffects = Value(sideEffects),
       contraindications = Value(contraindications),
       adultDosage = Value(adultDosage);
  static Insertable<Medicine> custom({
    Expression<int>? id,
    Expression<String>? uuid,
    Expression<String>? brandName,
    Expression<String>? genericName,
    Expression<String>? manufacturer,
    Expression<String>? strength,
    Expression<String>? form,
    Expression<String>? indications,
    Expression<String>? sideEffects,
    Expression<String>? contraindications,
    Expression<String>? adultDosage,
    Expression<String>? childDosage,
    Expression<String>? fdaPregnancyCategory,
    Expression<String>? storageInstructions,
    Expression<bool>? isOtc,
    Expression<String>? searchTokens,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (uuid != null) 'uuid': uuid,
      if (brandName != null) 'brand_name': brandName,
      if (genericName != null) 'generic_name': genericName,
      if (manufacturer != null) 'manufacturer': manufacturer,
      if (strength != null) 'strength': strength,
      if (form != null) 'form': form,
      if (indications != null) 'indications': indications,
      if (sideEffects != null) 'side_effects': sideEffects,
      if (contraindications != null) 'contraindications': contraindications,
      if (adultDosage != null) 'adult_dosage': adultDosage,
      if (childDosage != null) 'child_dosage': childDosage,
      if (fdaPregnancyCategory != null)
        'fda_pregnancy_category': fdaPregnancyCategory,
      if (storageInstructions != null)
        'storage_instructions': storageInstructions,
      if (isOtc != null) 'is_otc': isOtc,
      if (searchTokens != null) 'search_tokens': searchTokens,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  MedicinesCompanion copyWith({
    Value<int>? id,
    Value<String>? uuid,
    Value<String>? brandName,
    Value<String>? genericName,
    Value<String>? manufacturer,
    Value<String>? strength,
    Value<String>? form,
    Value<String>? indications,
    Value<String>? sideEffects,
    Value<String>? contraindications,
    Value<String>? adultDosage,
    Value<String?>? childDosage,
    Value<String?>? fdaPregnancyCategory,
    Value<String?>? storageInstructions,
    Value<bool>? isOtc,
    Value<String>? searchTokens,
    Value<DateTime>? createdAt,
  }) {
    return MedicinesCompanion(
      id: id ?? this.id,
      uuid: uuid ?? this.uuid,
      brandName: brandName ?? this.brandName,
      genericName: genericName ?? this.genericName,
      manufacturer: manufacturer ?? this.manufacturer,
      strength: strength ?? this.strength,
      form: form ?? this.form,
      indications: indications ?? this.indications,
      sideEffects: sideEffects ?? this.sideEffects,
      contraindications: contraindications ?? this.contraindications,
      adultDosage: adultDosage ?? this.adultDosage,
      childDosage: childDosage ?? this.childDosage,
      fdaPregnancyCategory: fdaPregnancyCategory ?? this.fdaPregnancyCategory,
      storageInstructions: storageInstructions ?? this.storageInstructions,
      isOtc: isOtc ?? this.isOtc,
      searchTokens: searchTokens ?? this.searchTokens,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (brandName.present) {
      map['brand_name'] = Variable<String>(brandName.value);
    }
    if (genericName.present) {
      map['generic_name'] = Variable<String>(genericName.value);
    }
    if (manufacturer.present) {
      map['manufacturer'] = Variable<String>(manufacturer.value);
    }
    if (strength.present) {
      map['strength'] = Variable<String>(strength.value);
    }
    if (form.present) {
      map['form'] = Variable<String>(form.value);
    }
    if (indications.present) {
      map['indications'] = Variable<String>(indications.value);
    }
    if (sideEffects.present) {
      map['side_effects'] = Variable<String>(sideEffects.value);
    }
    if (contraindications.present) {
      map['contraindications'] = Variable<String>(contraindications.value);
    }
    if (adultDosage.present) {
      map['adult_dosage'] = Variable<String>(adultDosage.value);
    }
    if (childDosage.present) {
      map['child_dosage'] = Variable<String>(childDosage.value);
    }
    if (fdaPregnancyCategory.present) {
      map['fda_pregnancy_category'] = Variable<String>(
        fdaPregnancyCategory.value,
      );
    }
    if (storageInstructions.present) {
      map['storage_instructions'] = Variable<String>(storageInstructions.value);
    }
    if (isOtc.present) {
      map['is_otc'] = Variable<bool>(isOtc.value);
    }
    if (searchTokens.present) {
      map['search_tokens'] = Variable<String>(searchTokens.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MedicinesCompanion(')
          ..write('id: $id, ')
          ..write('uuid: $uuid, ')
          ..write('brandName: $brandName, ')
          ..write('genericName: $genericName, ')
          ..write('manufacturer: $manufacturer, ')
          ..write('strength: $strength, ')
          ..write('form: $form, ')
          ..write('indications: $indications, ')
          ..write('sideEffects: $sideEffects, ')
          ..write('contraindications: $contraindications, ')
          ..write('adultDosage: $adultDosage, ')
          ..write('childDosage: $childDosage, ')
          ..write('fdaPregnancyCategory: $fdaPregnancyCategory, ')
          ..write('storageInstructions: $storageInstructions, ')
          ..write('isOtc: $isOtc, ')
          ..write('searchTokens: $searchTokens, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $AlarmsTable extends Alarms with TableInfo<$AlarmsTable, Alarm> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AlarmsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _patientIdMeta = const VerificationMeta(
    'patientId',
  );
  @override
  late final GeneratedColumn<int> patientId = GeneratedColumn<int>(
    'patient_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES patients (id)',
    ),
  );
  static const VerificationMeta _medicineIdMeta = const VerificationMeta(
    'medicineId',
  );
  @override
  late final GeneratedColumn<int> medicineId = GeneratedColumn<int>(
    'medicine_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES medicines (id)',
    ),
  );
  static const VerificationMeta _mealTimingMeta = const VerificationMeta(
    'mealTiming',
  );
  @override
  late final GeneratedColumn<String> mealTiming = GeneratedColumn<String>(
    'meal_timing',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dosageAmountMeta = const VerificationMeta(
    'dosageAmount',
  );
  @override
  late final GeneratedColumn<String> dosageAmount = GeneratedColumn<String>(
    'dosage_amount',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scheduledHourMeta = const VerificationMeta(
    'scheduledHour',
  );
  @override
  late final GeneratedColumn<int> scheduledHour = GeneratedColumn<int>(
    'scheduled_hour',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scheduledMinuteMeta = const VerificationMeta(
    'scheduledMinute',
  );
  @override
  late final GeneratedColumn<int> scheduledMinute = GeneratedColumn<int>(
    'scheduled_minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _repeatDaysMeta = const VerificationMeta(
    'repeatDays',
  );
  @override
  late final GeneratedColumn<String> repeatDays = GeneratedColumn<String>(
    'repeat_days',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
    'end_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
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
    id,
    uuid,
    patientId,
    medicineId,
    mealTiming,
    dosageAmount,
    scheduledHour,
    scheduledMinute,
    repeatDays,
    isActive,
    notes,
    startDate,
    endDate,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'alarms';
  @override
  VerificationContext validateIntegrity(
    Insertable<Alarm> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('patient_id')) {
      context.handle(
        _patientIdMeta,
        patientId.isAcceptableOrUnknown(data['patient_id']!, _patientIdMeta),
      );
    } else if (isInserting) {
      context.missing(_patientIdMeta);
    }
    if (data.containsKey('medicine_id')) {
      context.handle(
        _medicineIdMeta,
        medicineId.isAcceptableOrUnknown(data['medicine_id']!, _medicineIdMeta),
      );
    } else if (isInserting) {
      context.missing(_medicineIdMeta);
    }
    if (data.containsKey('meal_timing')) {
      context.handle(
        _mealTimingMeta,
        mealTiming.isAcceptableOrUnknown(data['meal_timing']!, _mealTimingMeta),
      );
    } else if (isInserting) {
      context.missing(_mealTimingMeta);
    }
    if (data.containsKey('dosage_amount')) {
      context.handle(
        _dosageAmountMeta,
        dosageAmount.isAcceptableOrUnknown(
          data['dosage_amount']!,
          _dosageAmountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dosageAmountMeta);
    }
    if (data.containsKey('scheduled_hour')) {
      context.handle(
        _scheduledHourMeta,
        scheduledHour.isAcceptableOrUnknown(
          data['scheduled_hour']!,
          _scheduledHourMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scheduledHourMeta);
    }
    if (data.containsKey('scheduled_minute')) {
      context.handle(
        _scheduledMinuteMeta,
        scheduledMinute.isAcceptableOrUnknown(
          data['scheduled_minute']!,
          _scheduledMinuteMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scheduledMinuteMeta);
    }
    if (data.containsKey('repeat_days')) {
      context.handle(
        _repeatDaysMeta,
        repeatDays.isAcceptableOrUnknown(data['repeat_days']!, _repeatDaysMeta),
      );
    } else if (isInserting) {
      context.missing(_repeatDaysMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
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
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Alarm map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Alarm(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      patientId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}patient_id'],
      )!,
      medicineId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}medicine_id'],
      )!,
      mealTiming: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal_timing'],
      )!,
      dosageAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dosage_amount'],
      )!,
      scheduledHour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}scheduled_hour'],
      )!,
      scheduledMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}scheduled_minute'],
      )!,
      repeatDays: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}repeat_days'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_date'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $AlarmsTable createAlias(String alias) {
    return $AlarmsTable(attachedDatabase, alias);
  }
}

class Alarm extends DataClass implements Insertable<Alarm> {
  final int id;
  final String uuid;
  final int patientId;
  final int medicineId;
  final String mealTiming;
  final String dosageAmount;
  final int scheduledHour;
  final int scheduledMinute;
  final String repeatDays;
  final bool isActive;
  final String? notes;
  final DateTime startDate;
  final DateTime? endDate;
  final DateTime createdAt;
  const Alarm({
    required this.id,
    required this.uuid,
    required this.patientId,
    required this.medicineId,
    required this.mealTiming,
    required this.dosageAmount,
    required this.scheduledHour,
    required this.scheduledMinute,
    required this.repeatDays,
    required this.isActive,
    this.notes,
    required this.startDate,
    this.endDate,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['uuid'] = Variable<String>(uuid);
    map['patient_id'] = Variable<int>(patientId);
    map['medicine_id'] = Variable<int>(medicineId);
    map['meal_timing'] = Variable<String>(mealTiming);
    map['dosage_amount'] = Variable<String>(dosageAmount);
    map['scheduled_hour'] = Variable<int>(scheduledHour);
    map['scheduled_minute'] = Variable<int>(scheduledMinute);
    map['repeat_days'] = Variable<String>(repeatDays);
    map['is_active'] = Variable<bool>(isActive);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['start_date'] = Variable<DateTime>(startDate);
    if (!nullToAbsent || endDate != null) {
      map['end_date'] = Variable<DateTime>(endDate);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  AlarmsCompanion toCompanion(bool nullToAbsent) {
    return AlarmsCompanion(
      id: Value(id),
      uuid: Value(uuid),
      patientId: Value(patientId),
      medicineId: Value(medicineId),
      mealTiming: Value(mealTiming),
      dosageAmount: Value(dosageAmount),
      scheduledHour: Value(scheduledHour),
      scheduledMinute: Value(scheduledMinute),
      repeatDays: Value(repeatDays),
      isActive: Value(isActive),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      startDate: Value(startDate),
      endDate: endDate == null && nullToAbsent
          ? const Value.absent()
          : Value(endDate),
      createdAt: Value(createdAt),
    );
  }

  factory Alarm.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Alarm(
      id: serializer.fromJson<int>(json['id']),
      uuid: serializer.fromJson<String>(json['uuid']),
      patientId: serializer.fromJson<int>(json['patientId']),
      medicineId: serializer.fromJson<int>(json['medicineId']),
      mealTiming: serializer.fromJson<String>(json['mealTiming']),
      dosageAmount: serializer.fromJson<String>(json['dosageAmount']),
      scheduledHour: serializer.fromJson<int>(json['scheduledHour']),
      scheduledMinute: serializer.fromJson<int>(json['scheduledMinute']),
      repeatDays: serializer.fromJson<String>(json['repeatDays']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      notes: serializer.fromJson<String?>(json['notes']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime?>(json['endDate']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'uuid': serializer.toJson<String>(uuid),
      'patientId': serializer.toJson<int>(patientId),
      'medicineId': serializer.toJson<int>(medicineId),
      'mealTiming': serializer.toJson<String>(mealTiming),
      'dosageAmount': serializer.toJson<String>(dosageAmount),
      'scheduledHour': serializer.toJson<int>(scheduledHour),
      'scheduledMinute': serializer.toJson<int>(scheduledMinute),
      'repeatDays': serializer.toJson<String>(repeatDays),
      'isActive': serializer.toJson<bool>(isActive),
      'notes': serializer.toJson<String?>(notes),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime?>(endDate),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Alarm copyWith({
    int? id,
    String? uuid,
    int? patientId,
    int? medicineId,
    String? mealTiming,
    String? dosageAmount,
    int? scheduledHour,
    int? scheduledMinute,
    String? repeatDays,
    bool? isActive,
    Value<String?> notes = const Value.absent(),
    DateTime? startDate,
    Value<DateTime?> endDate = const Value.absent(),
    DateTime? createdAt,
  }) => Alarm(
    id: id ?? this.id,
    uuid: uuid ?? this.uuid,
    patientId: patientId ?? this.patientId,
    medicineId: medicineId ?? this.medicineId,
    mealTiming: mealTiming ?? this.mealTiming,
    dosageAmount: dosageAmount ?? this.dosageAmount,
    scheduledHour: scheduledHour ?? this.scheduledHour,
    scheduledMinute: scheduledMinute ?? this.scheduledMinute,
    repeatDays: repeatDays ?? this.repeatDays,
    isActive: isActive ?? this.isActive,
    notes: notes.present ? notes.value : this.notes,
    startDate: startDate ?? this.startDate,
    endDate: endDate.present ? endDate.value : this.endDate,
    createdAt: createdAt ?? this.createdAt,
  );
  Alarm copyWithCompanion(AlarmsCompanion data) {
    return Alarm(
      id: data.id.present ? data.id.value : this.id,
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      patientId: data.patientId.present ? data.patientId.value : this.patientId,
      medicineId: data.medicineId.present
          ? data.medicineId.value
          : this.medicineId,
      mealTiming: data.mealTiming.present
          ? data.mealTiming.value
          : this.mealTiming,
      dosageAmount: data.dosageAmount.present
          ? data.dosageAmount.value
          : this.dosageAmount,
      scheduledHour: data.scheduledHour.present
          ? data.scheduledHour.value
          : this.scheduledHour,
      scheduledMinute: data.scheduledMinute.present
          ? data.scheduledMinute.value
          : this.scheduledMinute,
      repeatDays: data.repeatDays.present
          ? data.repeatDays.value
          : this.repeatDays,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      notes: data.notes.present ? data.notes.value : this.notes,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Alarm(')
          ..write('id: $id, ')
          ..write('uuid: $uuid, ')
          ..write('patientId: $patientId, ')
          ..write('medicineId: $medicineId, ')
          ..write('mealTiming: $mealTiming, ')
          ..write('dosageAmount: $dosageAmount, ')
          ..write('scheduledHour: $scheduledHour, ')
          ..write('scheduledMinute: $scheduledMinute, ')
          ..write('repeatDays: $repeatDays, ')
          ..write('isActive: $isActive, ')
          ..write('notes: $notes, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    uuid,
    patientId,
    medicineId,
    mealTiming,
    dosageAmount,
    scheduledHour,
    scheduledMinute,
    repeatDays,
    isActive,
    notes,
    startDate,
    endDate,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Alarm &&
          other.id == this.id &&
          other.uuid == this.uuid &&
          other.patientId == this.patientId &&
          other.medicineId == this.medicineId &&
          other.mealTiming == this.mealTiming &&
          other.dosageAmount == this.dosageAmount &&
          other.scheduledHour == this.scheduledHour &&
          other.scheduledMinute == this.scheduledMinute &&
          other.repeatDays == this.repeatDays &&
          other.isActive == this.isActive &&
          other.notes == this.notes &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.createdAt == this.createdAt);
}

class AlarmsCompanion extends UpdateCompanion<Alarm> {
  final Value<int> id;
  final Value<String> uuid;
  final Value<int> patientId;
  final Value<int> medicineId;
  final Value<String> mealTiming;
  final Value<String> dosageAmount;
  final Value<int> scheduledHour;
  final Value<int> scheduledMinute;
  final Value<String> repeatDays;
  final Value<bool> isActive;
  final Value<String?> notes;
  final Value<DateTime> startDate;
  final Value<DateTime?> endDate;
  final Value<DateTime> createdAt;
  const AlarmsCompanion({
    this.id = const Value.absent(),
    this.uuid = const Value.absent(),
    this.patientId = const Value.absent(),
    this.medicineId = const Value.absent(),
    this.mealTiming = const Value.absent(),
    this.dosageAmount = const Value.absent(),
    this.scheduledHour = const Value.absent(),
    this.scheduledMinute = const Value.absent(),
    this.repeatDays = const Value.absent(),
    this.isActive = const Value.absent(),
    this.notes = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  AlarmsCompanion.insert({
    this.id = const Value.absent(),
    required String uuid,
    required int patientId,
    required int medicineId,
    required String mealTiming,
    required String dosageAmount,
    required int scheduledHour,
    required int scheduledMinute,
    required String repeatDays,
    this.isActive = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime startDate,
    this.endDate = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : uuid = Value(uuid),
       patientId = Value(patientId),
       medicineId = Value(medicineId),
       mealTiming = Value(mealTiming),
       dosageAmount = Value(dosageAmount),
       scheduledHour = Value(scheduledHour),
       scheduledMinute = Value(scheduledMinute),
       repeatDays = Value(repeatDays),
       startDate = Value(startDate);
  static Insertable<Alarm> custom({
    Expression<int>? id,
    Expression<String>? uuid,
    Expression<int>? patientId,
    Expression<int>? medicineId,
    Expression<String>? mealTiming,
    Expression<String>? dosageAmount,
    Expression<int>? scheduledHour,
    Expression<int>? scheduledMinute,
    Expression<String>? repeatDays,
    Expression<bool>? isActive,
    Expression<String>? notes,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (uuid != null) 'uuid': uuid,
      if (patientId != null) 'patient_id': patientId,
      if (medicineId != null) 'medicine_id': medicineId,
      if (mealTiming != null) 'meal_timing': mealTiming,
      if (dosageAmount != null) 'dosage_amount': dosageAmount,
      if (scheduledHour != null) 'scheduled_hour': scheduledHour,
      if (scheduledMinute != null) 'scheduled_minute': scheduledMinute,
      if (repeatDays != null) 'repeat_days': repeatDays,
      if (isActive != null) 'is_active': isActive,
      if (notes != null) 'notes': notes,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  AlarmsCompanion copyWith({
    Value<int>? id,
    Value<String>? uuid,
    Value<int>? patientId,
    Value<int>? medicineId,
    Value<String>? mealTiming,
    Value<String>? dosageAmount,
    Value<int>? scheduledHour,
    Value<int>? scheduledMinute,
    Value<String>? repeatDays,
    Value<bool>? isActive,
    Value<String?>? notes,
    Value<DateTime>? startDate,
    Value<DateTime?>? endDate,
    Value<DateTime>? createdAt,
  }) {
    return AlarmsCompanion(
      id: id ?? this.id,
      uuid: uuid ?? this.uuid,
      patientId: patientId ?? this.patientId,
      medicineId: medicineId ?? this.medicineId,
      mealTiming: mealTiming ?? this.mealTiming,
      dosageAmount: dosageAmount ?? this.dosageAmount,
      scheduledHour: scheduledHour ?? this.scheduledHour,
      scheduledMinute: scheduledMinute ?? this.scheduledMinute,
      repeatDays: repeatDays ?? this.repeatDays,
      isActive: isActive ?? this.isActive,
      notes: notes ?? this.notes,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (patientId.present) {
      map['patient_id'] = Variable<int>(patientId.value);
    }
    if (medicineId.present) {
      map['medicine_id'] = Variable<int>(medicineId.value);
    }
    if (mealTiming.present) {
      map['meal_timing'] = Variable<String>(mealTiming.value);
    }
    if (dosageAmount.present) {
      map['dosage_amount'] = Variable<String>(dosageAmount.value);
    }
    if (scheduledHour.present) {
      map['scheduled_hour'] = Variable<int>(scheduledHour.value);
    }
    if (scheduledMinute.present) {
      map['scheduled_minute'] = Variable<int>(scheduledMinute.value);
    }
    if (repeatDays.present) {
      map['repeat_days'] = Variable<String>(repeatDays.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AlarmsCompanion(')
          ..write('id: $id, ')
          ..write('uuid: $uuid, ')
          ..write('patientId: $patientId, ')
          ..write('medicineId: $medicineId, ')
          ..write('mealTiming: $mealTiming, ')
          ..write('dosageAmount: $dosageAmount, ')
          ..write('scheduledHour: $scheduledHour, ')
          ..write('scheduledMinute: $scheduledMinute, ')
          ..write('repeatDays: $repeatDays, ')
          ..write('isActive: $isActive, ')
          ..write('notes: $notes, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $VisitHistoriesTable extends VisitHistories
    with TableInfo<$VisitHistoriesTable, VisitHistory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VisitHistoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _patientIdMeta = const VerificationMeta(
    'patientId',
  );
  @override
  late final GeneratedColumn<int> patientId = GeneratedColumn<int>(
    'patient_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES patients (id)',
    ),
  );
  static const VerificationMeta _doctorIdMeta = const VerificationMeta(
    'doctorId',
  );
  @override
  late final GeneratedColumn<int> doctorId = GeneratedColumn<int>(
    'doctor_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES doctors (id)',
    ),
  );
  static const VerificationMeta _visitDateMeta = const VerificationMeta(
    'visitDate',
  );
  @override
  late final GeneratedColumn<DateTime> visitDate = GeneratedColumn<DateTime>(
    'visit_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _chiefComplaintMeta = const VerificationMeta(
    'chiefComplaint',
  );
  @override
  late final GeneratedColumn<String> chiefComplaint = GeneratedColumn<String>(
    'chief_complaint',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _diagnosisMeta = const VerificationMeta(
    'diagnosis',
  );
  @override
  late final GeneratedColumn<String> diagnosis = GeneratedColumn<String>(
    'diagnosis',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _prescriptionNotesMeta = const VerificationMeta(
    'prescriptionNotes',
  );
  @override
  late final GeneratedColumn<String> prescriptionNotes =
      GeneratedColumn<String>(
        'prescription_notes',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _followUpInstructionsMeta =
      const VerificationMeta('followUpInstructions');
  @override
  late final GeneratedColumn<String> followUpInstructions =
      GeneratedColumn<String>(
        'follow_up_instructions',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _nextVisitDateMeta = const VerificationMeta(
    'nextVisitDate',
  );
  @override
  late final GeneratedColumn<DateTime> nextVisitDate =
      GeneratedColumn<DateTime>(
        'next_visit_date',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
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
    id,
    uuid,
    patientId,
    doctorId,
    visitDate,
    chiefComplaint,
    diagnosis,
    prescriptionNotes,
    followUpInstructions,
    nextVisitDate,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'visit_histories';
  @override
  VerificationContext validateIntegrity(
    Insertable<VisitHistory> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('patient_id')) {
      context.handle(
        _patientIdMeta,
        patientId.isAcceptableOrUnknown(data['patient_id']!, _patientIdMeta),
      );
    } else if (isInserting) {
      context.missing(_patientIdMeta);
    }
    if (data.containsKey('doctor_id')) {
      context.handle(
        _doctorIdMeta,
        doctorId.isAcceptableOrUnknown(data['doctor_id']!, _doctorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_doctorIdMeta);
    }
    if (data.containsKey('visit_date')) {
      context.handle(
        _visitDateMeta,
        visitDate.isAcceptableOrUnknown(data['visit_date']!, _visitDateMeta),
      );
    } else if (isInserting) {
      context.missing(_visitDateMeta);
    }
    if (data.containsKey('chief_complaint')) {
      context.handle(
        _chiefComplaintMeta,
        chiefComplaint.isAcceptableOrUnknown(
          data['chief_complaint']!,
          _chiefComplaintMeta,
        ),
      );
    }
    if (data.containsKey('diagnosis')) {
      context.handle(
        _diagnosisMeta,
        diagnosis.isAcceptableOrUnknown(data['diagnosis']!, _diagnosisMeta),
      );
    }
    if (data.containsKey('prescription_notes')) {
      context.handle(
        _prescriptionNotesMeta,
        prescriptionNotes.isAcceptableOrUnknown(
          data['prescription_notes']!,
          _prescriptionNotesMeta,
        ),
      );
    }
    if (data.containsKey('follow_up_instructions')) {
      context.handle(
        _followUpInstructionsMeta,
        followUpInstructions.isAcceptableOrUnknown(
          data['follow_up_instructions']!,
          _followUpInstructionsMeta,
        ),
      );
    }
    if (data.containsKey('next_visit_date')) {
      context.handle(
        _nextVisitDateMeta,
        nextVisitDate.isAcceptableOrUnknown(
          data['next_visit_date']!,
          _nextVisitDateMeta,
        ),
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
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VisitHistory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VisitHistory(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      patientId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}patient_id'],
      )!,
      doctorId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}doctor_id'],
      )!,
      visitDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}visit_date'],
      )!,
      chiefComplaint: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chief_complaint'],
      ),
      diagnosis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diagnosis'],
      ),
      prescriptionNotes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prescription_notes'],
      ),
      followUpInstructions: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}follow_up_instructions'],
      ),
      nextVisitDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_visit_date'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $VisitHistoriesTable createAlias(String alias) {
    return $VisitHistoriesTable(attachedDatabase, alias);
  }
}

class VisitHistory extends DataClass implements Insertable<VisitHistory> {
  final int id;
  final String uuid;
  final int patientId;
  final int doctorId;
  final DateTime visitDate;
  final String? chiefComplaint;
  final String? diagnosis;
  final String? prescriptionNotes;
  final String? followUpInstructions;
  final DateTime? nextVisitDate;
  final DateTime createdAt;
  const VisitHistory({
    required this.id,
    required this.uuid,
    required this.patientId,
    required this.doctorId,
    required this.visitDate,
    this.chiefComplaint,
    this.diagnosis,
    this.prescriptionNotes,
    this.followUpInstructions,
    this.nextVisitDate,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['uuid'] = Variable<String>(uuid);
    map['patient_id'] = Variable<int>(patientId);
    map['doctor_id'] = Variable<int>(doctorId);
    map['visit_date'] = Variable<DateTime>(visitDate);
    if (!nullToAbsent || chiefComplaint != null) {
      map['chief_complaint'] = Variable<String>(chiefComplaint);
    }
    if (!nullToAbsent || diagnosis != null) {
      map['diagnosis'] = Variable<String>(diagnosis);
    }
    if (!nullToAbsent || prescriptionNotes != null) {
      map['prescription_notes'] = Variable<String>(prescriptionNotes);
    }
    if (!nullToAbsent || followUpInstructions != null) {
      map['follow_up_instructions'] = Variable<String>(followUpInstructions);
    }
    if (!nullToAbsent || nextVisitDate != null) {
      map['next_visit_date'] = Variable<DateTime>(nextVisitDate);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  VisitHistoriesCompanion toCompanion(bool nullToAbsent) {
    return VisitHistoriesCompanion(
      id: Value(id),
      uuid: Value(uuid),
      patientId: Value(patientId),
      doctorId: Value(doctorId),
      visitDate: Value(visitDate),
      chiefComplaint: chiefComplaint == null && nullToAbsent
          ? const Value.absent()
          : Value(chiefComplaint),
      diagnosis: diagnosis == null && nullToAbsent
          ? const Value.absent()
          : Value(diagnosis),
      prescriptionNotes: prescriptionNotes == null && nullToAbsent
          ? const Value.absent()
          : Value(prescriptionNotes),
      followUpInstructions: followUpInstructions == null && nullToAbsent
          ? const Value.absent()
          : Value(followUpInstructions),
      nextVisitDate: nextVisitDate == null && nullToAbsent
          ? const Value.absent()
          : Value(nextVisitDate),
      createdAt: Value(createdAt),
    );
  }

  factory VisitHistory.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VisitHistory(
      id: serializer.fromJson<int>(json['id']),
      uuid: serializer.fromJson<String>(json['uuid']),
      patientId: serializer.fromJson<int>(json['patientId']),
      doctorId: serializer.fromJson<int>(json['doctorId']),
      visitDate: serializer.fromJson<DateTime>(json['visitDate']),
      chiefComplaint: serializer.fromJson<String?>(json['chiefComplaint']),
      diagnosis: serializer.fromJson<String?>(json['diagnosis']),
      prescriptionNotes: serializer.fromJson<String?>(
        json['prescriptionNotes'],
      ),
      followUpInstructions: serializer.fromJson<String?>(
        json['followUpInstructions'],
      ),
      nextVisitDate: serializer.fromJson<DateTime?>(json['nextVisitDate']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'uuid': serializer.toJson<String>(uuid),
      'patientId': serializer.toJson<int>(patientId),
      'doctorId': serializer.toJson<int>(doctorId),
      'visitDate': serializer.toJson<DateTime>(visitDate),
      'chiefComplaint': serializer.toJson<String?>(chiefComplaint),
      'diagnosis': serializer.toJson<String?>(diagnosis),
      'prescriptionNotes': serializer.toJson<String?>(prescriptionNotes),
      'followUpInstructions': serializer.toJson<String?>(followUpInstructions),
      'nextVisitDate': serializer.toJson<DateTime?>(nextVisitDate),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  VisitHistory copyWith({
    int? id,
    String? uuid,
    int? patientId,
    int? doctorId,
    DateTime? visitDate,
    Value<String?> chiefComplaint = const Value.absent(),
    Value<String?> diagnosis = const Value.absent(),
    Value<String?> prescriptionNotes = const Value.absent(),
    Value<String?> followUpInstructions = const Value.absent(),
    Value<DateTime?> nextVisitDate = const Value.absent(),
    DateTime? createdAt,
  }) => VisitHistory(
    id: id ?? this.id,
    uuid: uuid ?? this.uuid,
    patientId: patientId ?? this.patientId,
    doctorId: doctorId ?? this.doctorId,
    visitDate: visitDate ?? this.visitDate,
    chiefComplaint: chiefComplaint.present
        ? chiefComplaint.value
        : this.chiefComplaint,
    diagnosis: diagnosis.present ? diagnosis.value : this.diagnosis,
    prescriptionNotes: prescriptionNotes.present
        ? prescriptionNotes.value
        : this.prescriptionNotes,
    followUpInstructions: followUpInstructions.present
        ? followUpInstructions.value
        : this.followUpInstructions,
    nextVisitDate: nextVisitDate.present
        ? nextVisitDate.value
        : this.nextVisitDate,
    createdAt: createdAt ?? this.createdAt,
  );
  VisitHistory copyWithCompanion(VisitHistoriesCompanion data) {
    return VisitHistory(
      id: data.id.present ? data.id.value : this.id,
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      patientId: data.patientId.present ? data.patientId.value : this.patientId,
      doctorId: data.doctorId.present ? data.doctorId.value : this.doctorId,
      visitDate: data.visitDate.present ? data.visitDate.value : this.visitDate,
      chiefComplaint: data.chiefComplaint.present
          ? data.chiefComplaint.value
          : this.chiefComplaint,
      diagnosis: data.diagnosis.present ? data.diagnosis.value : this.diagnosis,
      prescriptionNotes: data.prescriptionNotes.present
          ? data.prescriptionNotes.value
          : this.prescriptionNotes,
      followUpInstructions: data.followUpInstructions.present
          ? data.followUpInstructions.value
          : this.followUpInstructions,
      nextVisitDate: data.nextVisitDate.present
          ? data.nextVisitDate.value
          : this.nextVisitDate,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VisitHistory(')
          ..write('id: $id, ')
          ..write('uuid: $uuid, ')
          ..write('patientId: $patientId, ')
          ..write('doctorId: $doctorId, ')
          ..write('visitDate: $visitDate, ')
          ..write('chiefComplaint: $chiefComplaint, ')
          ..write('diagnosis: $diagnosis, ')
          ..write('prescriptionNotes: $prescriptionNotes, ')
          ..write('followUpInstructions: $followUpInstructions, ')
          ..write('nextVisitDate: $nextVisitDate, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    uuid,
    patientId,
    doctorId,
    visitDate,
    chiefComplaint,
    diagnosis,
    prescriptionNotes,
    followUpInstructions,
    nextVisitDate,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VisitHistory &&
          other.id == this.id &&
          other.uuid == this.uuid &&
          other.patientId == this.patientId &&
          other.doctorId == this.doctorId &&
          other.visitDate == this.visitDate &&
          other.chiefComplaint == this.chiefComplaint &&
          other.diagnosis == this.diagnosis &&
          other.prescriptionNotes == this.prescriptionNotes &&
          other.followUpInstructions == this.followUpInstructions &&
          other.nextVisitDate == this.nextVisitDate &&
          other.createdAt == this.createdAt);
}

class VisitHistoriesCompanion extends UpdateCompanion<VisitHistory> {
  final Value<int> id;
  final Value<String> uuid;
  final Value<int> patientId;
  final Value<int> doctorId;
  final Value<DateTime> visitDate;
  final Value<String?> chiefComplaint;
  final Value<String?> diagnosis;
  final Value<String?> prescriptionNotes;
  final Value<String?> followUpInstructions;
  final Value<DateTime?> nextVisitDate;
  final Value<DateTime> createdAt;
  const VisitHistoriesCompanion({
    this.id = const Value.absent(),
    this.uuid = const Value.absent(),
    this.patientId = const Value.absent(),
    this.doctorId = const Value.absent(),
    this.visitDate = const Value.absent(),
    this.chiefComplaint = const Value.absent(),
    this.diagnosis = const Value.absent(),
    this.prescriptionNotes = const Value.absent(),
    this.followUpInstructions = const Value.absent(),
    this.nextVisitDate = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  VisitHistoriesCompanion.insert({
    this.id = const Value.absent(),
    required String uuid,
    required int patientId,
    required int doctorId,
    required DateTime visitDate,
    this.chiefComplaint = const Value.absent(),
    this.diagnosis = const Value.absent(),
    this.prescriptionNotes = const Value.absent(),
    this.followUpInstructions = const Value.absent(),
    this.nextVisitDate = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : uuid = Value(uuid),
       patientId = Value(patientId),
       doctorId = Value(doctorId),
       visitDate = Value(visitDate);
  static Insertable<VisitHistory> custom({
    Expression<int>? id,
    Expression<String>? uuid,
    Expression<int>? patientId,
    Expression<int>? doctorId,
    Expression<DateTime>? visitDate,
    Expression<String>? chiefComplaint,
    Expression<String>? diagnosis,
    Expression<String>? prescriptionNotes,
    Expression<String>? followUpInstructions,
    Expression<DateTime>? nextVisitDate,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (uuid != null) 'uuid': uuid,
      if (patientId != null) 'patient_id': patientId,
      if (doctorId != null) 'doctor_id': doctorId,
      if (visitDate != null) 'visit_date': visitDate,
      if (chiefComplaint != null) 'chief_complaint': chiefComplaint,
      if (diagnosis != null) 'diagnosis': diagnosis,
      if (prescriptionNotes != null) 'prescription_notes': prescriptionNotes,
      if (followUpInstructions != null)
        'follow_up_instructions': followUpInstructions,
      if (nextVisitDate != null) 'next_visit_date': nextVisitDate,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  VisitHistoriesCompanion copyWith({
    Value<int>? id,
    Value<String>? uuid,
    Value<int>? patientId,
    Value<int>? doctorId,
    Value<DateTime>? visitDate,
    Value<String?>? chiefComplaint,
    Value<String?>? diagnosis,
    Value<String?>? prescriptionNotes,
    Value<String?>? followUpInstructions,
    Value<DateTime?>? nextVisitDate,
    Value<DateTime>? createdAt,
  }) {
    return VisitHistoriesCompanion(
      id: id ?? this.id,
      uuid: uuid ?? this.uuid,
      patientId: patientId ?? this.patientId,
      doctorId: doctorId ?? this.doctorId,
      visitDate: visitDate ?? this.visitDate,
      chiefComplaint: chiefComplaint ?? this.chiefComplaint,
      diagnosis: diagnosis ?? this.diagnosis,
      prescriptionNotes: prescriptionNotes ?? this.prescriptionNotes,
      followUpInstructions: followUpInstructions ?? this.followUpInstructions,
      nextVisitDate: nextVisitDate ?? this.nextVisitDate,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (patientId.present) {
      map['patient_id'] = Variable<int>(patientId.value);
    }
    if (doctorId.present) {
      map['doctor_id'] = Variable<int>(doctorId.value);
    }
    if (visitDate.present) {
      map['visit_date'] = Variable<DateTime>(visitDate.value);
    }
    if (chiefComplaint.present) {
      map['chief_complaint'] = Variable<String>(chiefComplaint.value);
    }
    if (diagnosis.present) {
      map['diagnosis'] = Variable<String>(diagnosis.value);
    }
    if (prescriptionNotes.present) {
      map['prescription_notes'] = Variable<String>(prescriptionNotes.value);
    }
    if (followUpInstructions.present) {
      map['follow_up_instructions'] = Variable<String>(
        followUpInstructions.value,
      );
    }
    if (nextVisitDate.present) {
      map['next_visit_date'] = Variable<DateTime>(nextVisitDate.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VisitHistoriesCompanion(')
          ..write('id: $id, ')
          ..write('uuid: $uuid, ')
          ..write('patientId: $patientId, ')
          ..write('doctorId: $doctorId, ')
          ..write('visitDate: $visitDate, ')
          ..write('chiefComplaint: $chiefComplaint, ')
          ..write('diagnosis: $diagnosis, ')
          ..write('prescriptionNotes: $prescriptionNotes, ')
          ..write('followUpInstructions: $followUpInstructions, ')
          ..write('nextVisitDate: $nextVisitDate, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $PatientsTable patients = $PatientsTable(this);
  late final $DoctorsTable doctors = $DoctorsTable(this);
  late final $MedicinesTable medicines = $MedicinesTable(this);
  late final $AlarmsTable alarms = $AlarmsTable(this);
  late final $VisitHistoriesTable visitHistories = $VisitHistoriesTable(this);
  late final PatientDao patientDao = PatientDao(this as AppDatabase);
  late final DoctorDao doctorDao = DoctorDao(this as AppDatabase);
  late final MedicineDao medicineDao = MedicineDao(this as AppDatabase);
  late final AlarmDao alarmDao = AlarmDao(this as AppDatabase);
  late final VisitHistoryDao visitHistoryDao = VisitHistoryDao(
    this as AppDatabase,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    patients,
    doctors,
    medicines,
    alarms,
    visitHistories,
  ];
}

typedef $$PatientsTableCreateCompanionBuilder =
    PatientsCompanion Function({
      Value<int> id,
      required String uuid,
      required String name,
      required String profileLabel,
      required int age,
      Value<String?> bloodGroup,
      Value<String?> allergies,
      Value<String?> ongoingPrescriptions,
      Value<String?> photoPath,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$PatientsTableUpdateCompanionBuilder =
    PatientsCompanion Function({
      Value<int> id,
      Value<String> uuid,
      Value<String> name,
      Value<String> profileLabel,
      Value<int> age,
      Value<String?> bloodGroup,
      Value<String?> allergies,
      Value<String?> ongoingPrescriptions,
      Value<String?> photoPath,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$PatientsTableReferences
    extends BaseReferences<_$AppDatabase, $PatientsTable, Patient> {
  $$PatientsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$DoctorsTable, List<Doctor>> _doctorsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.doctors,
    aliasName: $_aliasNameGenerator(db.patients.id, db.doctors.patientId),
  );

  $$DoctorsTableProcessedTableManager get doctorsRefs {
    final manager = $$DoctorsTableTableManager(
      $_db,
      $_db.doctors,
    ).filter((f) => f.patientId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_doctorsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AlarmsTable, List<Alarm>> _alarmsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.alarms,
    aliasName: $_aliasNameGenerator(db.patients.id, db.alarms.patientId),
  );

  $$AlarmsTableProcessedTableManager get alarmsRefs {
    final manager = $$AlarmsTableTableManager(
      $_db,
      $_db.alarms,
    ).filter((f) => f.patientId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_alarmsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$VisitHistoriesTable, List<VisitHistory>>
  _visitHistoriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.visitHistories,
    aliasName: $_aliasNameGenerator(
      db.patients.id,
      db.visitHistories.patientId,
    ),
  );

  $$VisitHistoriesTableProcessedTableManager get visitHistoriesRefs {
    final manager = $$VisitHistoriesTableTableManager(
      $_db,
      $_db.visitHistories,
    ).filter((f) => f.patientId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_visitHistoriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PatientsTableFilterComposer
    extends Composer<_$AppDatabase, $PatientsTable> {
  $$PatientsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get profileLabel => $composableBuilder(
    column: $table.profileLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get age => $composableBuilder(
    column: $table.age,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bloodGroup => $composableBuilder(
    column: $table.bloodGroup,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get allergies => $composableBuilder(
    column: $table.allergies,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ongoingPrescriptions => $composableBuilder(
    column: $table.ongoingPrescriptions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> doctorsRefs(
    Expression<bool> Function($$DoctorsTableFilterComposer f) f,
  ) {
    final $$DoctorsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.doctors,
      getReferencedColumn: (t) => t.patientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DoctorsTableFilterComposer(
            $db: $db,
            $table: $db.doctors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> alarmsRefs(
    Expression<bool> Function($$AlarmsTableFilterComposer f) f,
  ) {
    final $$AlarmsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.alarms,
      getReferencedColumn: (t) => t.patientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AlarmsTableFilterComposer(
            $db: $db,
            $table: $db.alarms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> visitHistoriesRefs(
    Expression<bool> Function($$VisitHistoriesTableFilterComposer f) f,
  ) {
    final $$VisitHistoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.visitHistories,
      getReferencedColumn: (t) => t.patientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VisitHistoriesTableFilterComposer(
            $db: $db,
            $table: $db.visitHistories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PatientsTableOrderingComposer
    extends Composer<_$AppDatabase, $PatientsTable> {
  $$PatientsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get profileLabel => $composableBuilder(
    column: $table.profileLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get age => $composableBuilder(
    column: $table.age,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bloodGroup => $composableBuilder(
    column: $table.bloodGroup,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get allergies => $composableBuilder(
    column: $table.allergies,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ongoingPrescriptions => $composableBuilder(
    column: $table.ongoingPrescriptions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PatientsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PatientsTable> {
  $$PatientsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get profileLabel => $composableBuilder(
    column: $table.profileLabel,
    builder: (column) => column,
  );

  GeneratedColumn<int> get age =>
      $composableBuilder(column: $table.age, builder: (column) => column);

  GeneratedColumn<String> get bloodGroup => $composableBuilder(
    column: $table.bloodGroup,
    builder: (column) => column,
  );

  GeneratedColumn<String> get allergies =>
      $composableBuilder(column: $table.allergies, builder: (column) => column);

  GeneratedColumn<String> get ongoingPrescriptions => $composableBuilder(
    column: $table.ongoingPrescriptions,
    builder: (column) => column,
  );

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> doctorsRefs<T extends Object>(
    Expression<T> Function($$DoctorsTableAnnotationComposer a) f,
  ) {
    final $$DoctorsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.doctors,
      getReferencedColumn: (t) => t.patientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DoctorsTableAnnotationComposer(
            $db: $db,
            $table: $db.doctors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> alarmsRefs<T extends Object>(
    Expression<T> Function($$AlarmsTableAnnotationComposer a) f,
  ) {
    final $$AlarmsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.alarms,
      getReferencedColumn: (t) => t.patientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AlarmsTableAnnotationComposer(
            $db: $db,
            $table: $db.alarms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> visitHistoriesRefs<T extends Object>(
    Expression<T> Function($$VisitHistoriesTableAnnotationComposer a) f,
  ) {
    final $$VisitHistoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.visitHistories,
      getReferencedColumn: (t) => t.patientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VisitHistoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.visitHistories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PatientsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PatientsTable,
          Patient,
          $$PatientsTableFilterComposer,
          $$PatientsTableOrderingComposer,
          $$PatientsTableAnnotationComposer,
          $$PatientsTableCreateCompanionBuilder,
          $$PatientsTableUpdateCompanionBuilder,
          (Patient, $$PatientsTableReferences),
          Patient,
          PrefetchHooks Function({
            bool doctorsRefs,
            bool alarmsRefs,
            bool visitHistoriesRefs,
          })
        > {
  $$PatientsTableTableManager(_$AppDatabase db, $PatientsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PatientsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PatientsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PatientsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> uuid = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> profileLabel = const Value.absent(),
                Value<int> age = const Value.absent(),
                Value<String?> bloodGroup = const Value.absent(),
                Value<String?> allergies = const Value.absent(),
                Value<String?> ongoingPrescriptions = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => PatientsCompanion(
                id: id,
                uuid: uuid,
                name: name,
                profileLabel: profileLabel,
                age: age,
                bloodGroup: bloodGroup,
                allergies: allergies,
                ongoingPrescriptions: ongoingPrescriptions,
                photoPath: photoPath,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String uuid,
                required String name,
                required String profileLabel,
                required int age,
                Value<String?> bloodGroup = const Value.absent(),
                Value<String?> allergies = const Value.absent(),
                Value<String?> ongoingPrescriptions = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => PatientsCompanion.insert(
                id: id,
                uuid: uuid,
                name: name,
                profileLabel: profileLabel,
                age: age,
                bloodGroup: bloodGroup,
                allergies: allergies,
                ongoingPrescriptions: ongoingPrescriptions,
                photoPath: photoPath,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PatientsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                doctorsRefs = false,
                alarmsRefs = false,
                visitHistoriesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (doctorsRefs) db.doctors,
                    if (alarmsRefs) db.alarms,
                    if (visitHistoriesRefs) db.visitHistories,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (doctorsRefs)
                        await $_getPrefetchedData<
                          Patient,
                          $PatientsTable,
                          Doctor
                        >(
                          currentTable: table,
                          referencedTable: $$PatientsTableReferences
                              ._doctorsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PatientsTableReferences(
                                db,
                                table,
                                p0,
                              ).doctorsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.patientId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (alarmsRefs)
                        await $_getPrefetchedData<
                          Patient,
                          $PatientsTable,
                          Alarm
                        >(
                          currentTable: table,
                          referencedTable: $$PatientsTableReferences
                              ._alarmsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PatientsTableReferences(
                                db,
                                table,
                                p0,
                              ).alarmsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.patientId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (visitHistoriesRefs)
                        await $_getPrefetchedData<
                          Patient,
                          $PatientsTable,
                          VisitHistory
                        >(
                          currentTable: table,
                          referencedTable: $$PatientsTableReferences
                              ._visitHistoriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PatientsTableReferences(
                                db,
                                table,
                                p0,
                              ).visitHistoriesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.patientId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PatientsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PatientsTable,
      Patient,
      $$PatientsTableFilterComposer,
      $$PatientsTableOrderingComposer,
      $$PatientsTableAnnotationComposer,
      $$PatientsTableCreateCompanionBuilder,
      $$PatientsTableUpdateCompanionBuilder,
      (Patient, $$PatientsTableReferences),
      Patient,
      PrefetchHooks Function({
        bool doctorsRefs,
        bool alarmsRefs,
        bool visitHistoriesRefs,
      })
    >;
typedef $$DoctorsTableCreateCompanionBuilder =
    DoctorsCompanion Function({
      Value<int> id,
      required String uuid,
      required int patientId,
      required String name,
      required String specialization,
      Value<String?> chamberAddress,
      Value<String?> phoneNumber,
      Value<String?> email,
      Value<String?> notes,
      Value<DateTime> createdAt,
    });
typedef $$DoctorsTableUpdateCompanionBuilder =
    DoctorsCompanion Function({
      Value<int> id,
      Value<String> uuid,
      Value<int> patientId,
      Value<String> name,
      Value<String> specialization,
      Value<String?> chamberAddress,
      Value<String?> phoneNumber,
      Value<String?> email,
      Value<String?> notes,
      Value<DateTime> createdAt,
    });

final class $$DoctorsTableReferences
    extends BaseReferences<_$AppDatabase, $DoctorsTable, Doctor> {
  $$DoctorsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PatientsTable _patientIdTable(_$AppDatabase db) => db.patients
      .createAlias($_aliasNameGenerator(db.doctors.patientId, db.patients.id));

  $$PatientsTableProcessedTableManager get patientId {
    final $_column = $_itemColumn<int>('patient_id')!;

    final manager = $$PatientsTableTableManager(
      $_db,
      $_db.patients,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_patientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$VisitHistoriesTable, List<VisitHistory>>
  _visitHistoriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.visitHistories,
    aliasName: $_aliasNameGenerator(db.doctors.id, db.visitHistories.doctorId),
  );

  $$VisitHistoriesTableProcessedTableManager get visitHistoriesRefs {
    final manager = $$VisitHistoriesTableTableManager(
      $_db,
      $_db.visitHistories,
    ).filter((f) => f.doctorId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_visitHistoriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$DoctorsTableFilterComposer
    extends Composer<_$AppDatabase, $DoctorsTable> {
  $$DoctorsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get specialization => $composableBuilder(
    column: $table.specialization,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get chamberAddress => $composableBuilder(
    column: $table.chamberAddress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$PatientsTableFilterComposer get patientId {
    final $$PatientsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableFilterComposer(
            $db: $db,
            $table: $db.patients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> visitHistoriesRefs(
    Expression<bool> Function($$VisitHistoriesTableFilterComposer f) f,
  ) {
    final $$VisitHistoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.visitHistories,
      getReferencedColumn: (t) => t.doctorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VisitHistoriesTableFilterComposer(
            $db: $db,
            $table: $db.visitHistories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DoctorsTableOrderingComposer
    extends Composer<_$AppDatabase, $DoctorsTable> {
  $$DoctorsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get specialization => $composableBuilder(
    column: $table.specialization,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get chamberAddress => $composableBuilder(
    column: $table.chamberAddress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$PatientsTableOrderingComposer get patientId {
    final $$PatientsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableOrderingComposer(
            $db: $db,
            $table: $db.patients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DoctorsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DoctorsTable> {
  $$DoctorsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get specialization => $composableBuilder(
    column: $table.specialization,
    builder: (column) => column,
  );

  GeneratedColumn<String> get chamberAddress => $composableBuilder(
    column: $table.chamberAddress,
    builder: (column) => column,
  );

  GeneratedColumn<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$PatientsTableAnnotationComposer get patientId {
    final $$PatientsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableAnnotationComposer(
            $db: $db,
            $table: $db.patients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> visitHistoriesRefs<T extends Object>(
    Expression<T> Function($$VisitHistoriesTableAnnotationComposer a) f,
  ) {
    final $$VisitHistoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.visitHistories,
      getReferencedColumn: (t) => t.doctorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VisitHistoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.visitHistories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DoctorsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DoctorsTable,
          Doctor,
          $$DoctorsTableFilterComposer,
          $$DoctorsTableOrderingComposer,
          $$DoctorsTableAnnotationComposer,
          $$DoctorsTableCreateCompanionBuilder,
          $$DoctorsTableUpdateCompanionBuilder,
          (Doctor, $$DoctorsTableReferences),
          Doctor,
          PrefetchHooks Function({bool patientId, bool visitHistoriesRefs})
        > {
  $$DoctorsTableTableManager(_$AppDatabase db, $DoctorsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DoctorsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DoctorsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DoctorsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> uuid = const Value.absent(),
                Value<int> patientId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> specialization = const Value.absent(),
                Value<String?> chamberAddress = const Value.absent(),
                Value<String?> phoneNumber = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => DoctorsCompanion(
                id: id,
                uuid: uuid,
                patientId: patientId,
                name: name,
                specialization: specialization,
                chamberAddress: chamberAddress,
                phoneNumber: phoneNumber,
                email: email,
                notes: notes,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String uuid,
                required int patientId,
                required String name,
                required String specialization,
                Value<String?> chamberAddress = const Value.absent(),
                Value<String?> phoneNumber = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => DoctorsCompanion.insert(
                id: id,
                uuid: uuid,
                patientId: patientId,
                name: name,
                specialization: specialization,
                chamberAddress: chamberAddress,
                phoneNumber: phoneNumber,
                email: email,
                notes: notes,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$DoctorsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({patientId = false, visitHistoriesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (visitHistoriesRefs) db.visitHistories,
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
                        if (patientId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.patientId,
                                    referencedTable: $$DoctorsTableReferences
                                        ._patientIdTable(db),
                                    referencedColumn: $$DoctorsTableReferences
                                        ._patientIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (visitHistoriesRefs)
                        await $_getPrefetchedData<
                          Doctor,
                          $DoctorsTable,
                          VisitHistory
                        >(
                          currentTable: table,
                          referencedTable: $$DoctorsTableReferences
                              ._visitHistoriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DoctorsTableReferences(
                                db,
                                table,
                                p0,
                              ).visitHistoriesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.doctorId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$DoctorsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DoctorsTable,
      Doctor,
      $$DoctorsTableFilterComposer,
      $$DoctorsTableOrderingComposer,
      $$DoctorsTableAnnotationComposer,
      $$DoctorsTableCreateCompanionBuilder,
      $$DoctorsTableUpdateCompanionBuilder,
      (Doctor, $$DoctorsTableReferences),
      Doctor,
      PrefetchHooks Function({bool patientId, bool visitHistoriesRefs})
    >;
typedef $$MedicinesTableCreateCompanionBuilder =
    MedicinesCompanion Function({
      Value<int> id,
      required String uuid,
      required String brandName,
      required String genericName,
      required String manufacturer,
      required String strength,
      required String form,
      required String indications,
      required String sideEffects,
      required String contraindications,
      required String adultDosage,
      Value<String?> childDosage,
      Value<String?> fdaPregnancyCategory,
      Value<String?> storageInstructions,
      Value<bool> isOtc,
      Value<String> searchTokens,
      Value<DateTime> createdAt,
    });
typedef $$MedicinesTableUpdateCompanionBuilder =
    MedicinesCompanion Function({
      Value<int> id,
      Value<String> uuid,
      Value<String> brandName,
      Value<String> genericName,
      Value<String> manufacturer,
      Value<String> strength,
      Value<String> form,
      Value<String> indications,
      Value<String> sideEffects,
      Value<String> contraindications,
      Value<String> adultDosage,
      Value<String?> childDosage,
      Value<String?> fdaPregnancyCategory,
      Value<String?> storageInstructions,
      Value<bool> isOtc,
      Value<String> searchTokens,
      Value<DateTime> createdAt,
    });

final class $$MedicinesTableReferences
    extends BaseReferences<_$AppDatabase, $MedicinesTable, Medicine> {
  $$MedicinesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$AlarmsTable, List<Alarm>> _alarmsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.alarms,
    aliasName: $_aliasNameGenerator(db.medicines.id, db.alarms.medicineId),
  );

  $$AlarmsTableProcessedTableManager get alarmsRefs {
    final manager = $$AlarmsTableTableManager(
      $_db,
      $_db.alarms,
    ).filter((f) => f.medicineId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_alarmsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MedicinesTableFilterComposer
    extends Composer<_$AppDatabase, $MedicinesTable> {
  $$MedicinesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get brandName => $composableBuilder(
    column: $table.brandName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get genericName => $composableBuilder(
    column: $table.genericName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get strength => $composableBuilder(
    column: $table.strength,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get form => $composableBuilder(
    column: $table.form,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get indications => $composableBuilder(
    column: $table.indications,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sideEffects => $composableBuilder(
    column: $table.sideEffects,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contraindications => $composableBuilder(
    column: $table.contraindications,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get adultDosage => $composableBuilder(
    column: $table.adultDosage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get childDosage => $composableBuilder(
    column: $table.childDosage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fdaPregnancyCategory => $composableBuilder(
    column: $table.fdaPregnancyCategory,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get storageInstructions => $composableBuilder(
    column: $table.storageInstructions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isOtc => $composableBuilder(
    column: $table.isOtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get searchTokens => $composableBuilder(
    column: $table.searchTokens,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> alarmsRefs(
    Expression<bool> Function($$AlarmsTableFilterComposer f) f,
  ) {
    final $$AlarmsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.alarms,
      getReferencedColumn: (t) => t.medicineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AlarmsTableFilterComposer(
            $db: $db,
            $table: $db.alarms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MedicinesTableOrderingComposer
    extends Composer<_$AppDatabase, $MedicinesTable> {
  $$MedicinesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get brandName => $composableBuilder(
    column: $table.brandName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get genericName => $composableBuilder(
    column: $table.genericName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get strength => $composableBuilder(
    column: $table.strength,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get form => $composableBuilder(
    column: $table.form,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get indications => $composableBuilder(
    column: $table.indications,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sideEffects => $composableBuilder(
    column: $table.sideEffects,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contraindications => $composableBuilder(
    column: $table.contraindications,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get adultDosage => $composableBuilder(
    column: $table.adultDosage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get childDosage => $composableBuilder(
    column: $table.childDosage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fdaPregnancyCategory => $composableBuilder(
    column: $table.fdaPregnancyCategory,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get storageInstructions => $composableBuilder(
    column: $table.storageInstructions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isOtc => $composableBuilder(
    column: $table.isOtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get searchTokens => $composableBuilder(
    column: $table.searchTokens,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MedicinesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MedicinesTable> {
  $$MedicinesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get brandName =>
      $composableBuilder(column: $table.brandName, builder: (column) => column);

  GeneratedColumn<String> get genericName => $composableBuilder(
    column: $table.genericName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => column,
  );

  GeneratedColumn<String> get strength =>
      $composableBuilder(column: $table.strength, builder: (column) => column);

  GeneratedColumn<String> get form =>
      $composableBuilder(column: $table.form, builder: (column) => column);

  GeneratedColumn<String> get indications => $composableBuilder(
    column: $table.indications,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sideEffects => $composableBuilder(
    column: $table.sideEffects,
    builder: (column) => column,
  );

  GeneratedColumn<String> get contraindications => $composableBuilder(
    column: $table.contraindications,
    builder: (column) => column,
  );

  GeneratedColumn<String> get adultDosage => $composableBuilder(
    column: $table.adultDosage,
    builder: (column) => column,
  );

  GeneratedColumn<String> get childDosage => $composableBuilder(
    column: $table.childDosage,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fdaPregnancyCategory => $composableBuilder(
    column: $table.fdaPregnancyCategory,
    builder: (column) => column,
  );

  GeneratedColumn<String> get storageInstructions => $composableBuilder(
    column: $table.storageInstructions,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isOtc =>
      $composableBuilder(column: $table.isOtc, builder: (column) => column);

  GeneratedColumn<String> get searchTokens => $composableBuilder(
    column: $table.searchTokens,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> alarmsRefs<T extends Object>(
    Expression<T> Function($$AlarmsTableAnnotationComposer a) f,
  ) {
    final $$AlarmsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.alarms,
      getReferencedColumn: (t) => t.medicineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AlarmsTableAnnotationComposer(
            $db: $db,
            $table: $db.alarms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MedicinesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MedicinesTable,
          Medicine,
          $$MedicinesTableFilterComposer,
          $$MedicinesTableOrderingComposer,
          $$MedicinesTableAnnotationComposer,
          $$MedicinesTableCreateCompanionBuilder,
          $$MedicinesTableUpdateCompanionBuilder,
          (Medicine, $$MedicinesTableReferences),
          Medicine,
          PrefetchHooks Function({bool alarmsRefs})
        > {
  $$MedicinesTableTableManager(_$AppDatabase db, $MedicinesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MedicinesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MedicinesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MedicinesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> uuid = const Value.absent(),
                Value<String> brandName = const Value.absent(),
                Value<String> genericName = const Value.absent(),
                Value<String> manufacturer = const Value.absent(),
                Value<String> strength = const Value.absent(),
                Value<String> form = const Value.absent(),
                Value<String> indications = const Value.absent(),
                Value<String> sideEffects = const Value.absent(),
                Value<String> contraindications = const Value.absent(),
                Value<String> adultDosage = const Value.absent(),
                Value<String?> childDosage = const Value.absent(),
                Value<String?> fdaPregnancyCategory = const Value.absent(),
                Value<String?> storageInstructions = const Value.absent(),
                Value<bool> isOtc = const Value.absent(),
                Value<String> searchTokens = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => MedicinesCompanion(
                id: id,
                uuid: uuid,
                brandName: brandName,
                genericName: genericName,
                manufacturer: manufacturer,
                strength: strength,
                form: form,
                indications: indications,
                sideEffects: sideEffects,
                contraindications: contraindications,
                adultDosage: adultDosage,
                childDosage: childDosage,
                fdaPregnancyCategory: fdaPregnancyCategory,
                storageInstructions: storageInstructions,
                isOtc: isOtc,
                searchTokens: searchTokens,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String uuid,
                required String brandName,
                required String genericName,
                required String manufacturer,
                required String strength,
                required String form,
                required String indications,
                required String sideEffects,
                required String contraindications,
                required String adultDosage,
                Value<String?> childDosage = const Value.absent(),
                Value<String?> fdaPregnancyCategory = const Value.absent(),
                Value<String?> storageInstructions = const Value.absent(),
                Value<bool> isOtc = const Value.absent(),
                Value<String> searchTokens = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => MedicinesCompanion.insert(
                id: id,
                uuid: uuid,
                brandName: brandName,
                genericName: genericName,
                manufacturer: manufacturer,
                strength: strength,
                form: form,
                indications: indications,
                sideEffects: sideEffects,
                contraindications: contraindications,
                adultDosage: adultDosage,
                childDosage: childDosage,
                fdaPregnancyCategory: fdaPregnancyCategory,
                storageInstructions: storageInstructions,
                isOtc: isOtc,
                searchTokens: searchTokens,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$MedicinesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({alarmsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (alarmsRefs) db.alarms],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (alarmsRefs)
                    await $_getPrefetchedData<Medicine, $MedicinesTable, Alarm>(
                      currentTable: table,
                      referencedTable: $$MedicinesTableReferences
                          ._alarmsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$MedicinesTableReferences(db, table, p0).alarmsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.medicineId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$MedicinesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MedicinesTable,
      Medicine,
      $$MedicinesTableFilterComposer,
      $$MedicinesTableOrderingComposer,
      $$MedicinesTableAnnotationComposer,
      $$MedicinesTableCreateCompanionBuilder,
      $$MedicinesTableUpdateCompanionBuilder,
      (Medicine, $$MedicinesTableReferences),
      Medicine,
      PrefetchHooks Function({bool alarmsRefs})
    >;
typedef $$AlarmsTableCreateCompanionBuilder =
    AlarmsCompanion Function({
      Value<int> id,
      required String uuid,
      required int patientId,
      required int medicineId,
      required String mealTiming,
      required String dosageAmount,
      required int scheduledHour,
      required int scheduledMinute,
      required String repeatDays,
      Value<bool> isActive,
      Value<String?> notes,
      required DateTime startDate,
      Value<DateTime?> endDate,
      Value<DateTime> createdAt,
    });
typedef $$AlarmsTableUpdateCompanionBuilder =
    AlarmsCompanion Function({
      Value<int> id,
      Value<String> uuid,
      Value<int> patientId,
      Value<int> medicineId,
      Value<String> mealTiming,
      Value<String> dosageAmount,
      Value<int> scheduledHour,
      Value<int> scheduledMinute,
      Value<String> repeatDays,
      Value<bool> isActive,
      Value<String?> notes,
      Value<DateTime> startDate,
      Value<DateTime?> endDate,
      Value<DateTime> createdAt,
    });

final class $$AlarmsTableReferences
    extends BaseReferences<_$AppDatabase, $AlarmsTable, Alarm> {
  $$AlarmsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PatientsTable _patientIdTable(_$AppDatabase db) => db.patients
      .createAlias($_aliasNameGenerator(db.alarms.patientId, db.patients.id));

  $$PatientsTableProcessedTableManager get patientId {
    final $_column = $_itemColumn<int>('patient_id')!;

    final manager = $$PatientsTableTableManager(
      $_db,
      $_db.patients,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_patientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MedicinesTable _medicineIdTable(_$AppDatabase db) => db.medicines
      .createAlias($_aliasNameGenerator(db.alarms.medicineId, db.medicines.id));

  $$MedicinesTableProcessedTableManager get medicineId {
    final $_column = $_itemColumn<int>('medicine_id')!;

    final manager = $$MedicinesTableTableManager(
      $_db,
      $_db.medicines,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_medicineIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AlarmsTableFilterComposer
    extends Composer<_$AppDatabase, $AlarmsTable> {
  $$AlarmsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mealTiming => $composableBuilder(
    column: $table.mealTiming,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dosageAmount => $composableBuilder(
    column: $table.dosageAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get scheduledHour => $composableBuilder(
    column: $table.scheduledHour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get scheduledMinute => $composableBuilder(
    column: $table.scheduledMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get repeatDays => $composableBuilder(
    column: $table.repeatDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$PatientsTableFilterComposer get patientId {
    final $$PatientsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableFilterComposer(
            $db: $db,
            $table: $db.patients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MedicinesTableFilterComposer get medicineId {
    final $$MedicinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.medicineId,
      referencedTable: $db.medicines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MedicinesTableFilterComposer(
            $db: $db,
            $table: $db.medicines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AlarmsTableOrderingComposer
    extends Composer<_$AppDatabase, $AlarmsTable> {
  $$AlarmsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mealTiming => $composableBuilder(
    column: $table.mealTiming,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dosageAmount => $composableBuilder(
    column: $table.dosageAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get scheduledHour => $composableBuilder(
    column: $table.scheduledHour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get scheduledMinute => $composableBuilder(
    column: $table.scheduledMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get repeatDays => $composableBuilder(
    column: $table.repeatDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$PatientsTableOrderingComposer get patientId {
    final $$PatientsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableOrderingComposer(
            $db: $db,
            $table: $db.patients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MedicinesTableOrderingComposer get medicineId {
    final $$MedicinesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.medicineId,
      referencedTable: $db.medicines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MedicinesTableOrderingComposer(
            $db: $db,
            $table: $db.medicines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AlarmsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AlarmsTable> {
  $$AlarmsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get mealTiming => $composableBuilder(
    column: $table.mealTiming,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dosageAmount => $composableBuilder(
    column: $table.dosageAmount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get scheduledHour => $composableBuilder(
    column: $table.scheduledHour,
    builder: (column) => column,
  );

  GeneratedColumn<int> get scheduledMinute => $composableBuilder(
    column: $table.scheduledMinute,
    builder: (column) => column,
  );

  GeneratedColumn<String> get repeatDays => $composableBuilder(
    column: $table.repeatDays,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$PatientsTableAnnotationComposer get patientId {
    final $$PatientsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableAnnotationComposer(
            $db: $db,
            $table: $db.patients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MedicinesTableAnnotationComposer get medicineId {
    final $$MedicinesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.medicineId,
      referencedTable: $db.medicines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MedicinesTableAnnotationComposer(
            $db: $db,
            $table: $db.medicines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AlarmsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AlarmsTable,
          Alarm,
          $$AlarmsTableFilterComposer,
          $$AlarmsTableOrderingComposer,
          $$AlarmsTableAnnotationComposer,
          $$AlarmsTableCreateCompanionBuilder,
          $$AlarmsTableUpdateCompanionBuilder,
          (Alarm, $$AlarmsTableReferences),
          Alarm,
          PrefetchHooks Function({bool patientId, bool medicineId})
        > {
  $$AlarmsTableTableManager(_$AppDatabase db, $AlarmsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AlarmsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AlarmsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AlarmsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> uuid = const Value.absent(),
                Value<int> patientId = const Value.absent(),
                Value<int> medicineId = const Value.absent(),
                Value<String> mealTiming = const Value.absent(),
                Value<String> dosageAmount = const Value.absent(),
                Value<int> scheduledHour = const Value.absent(),
                Value<int> scheduledMinute = const Value.absent(),
                Value<String> repeatDays = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime?> endDate = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => AlarmsCompanion(
                id: id,
                uuid: uuid,
                patientId: patientId,
                medicineId: medicineId,
                mealTiming: mealTiming,
                dosageAmount: dosageAmount,
                scheduledHour: scheduledHour,
                scheduledMinute: scheduledMinute,
                repeatDays: repeatDays,
                isActive: isActive,
                notes: notes,
                startDate: startDate,
                endDate: endDate,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String uuid,
                required int patientId,
                required int medicineId,
                required String mealTiming,
                required String dosageAmount,
                required int scheduledHour,
                required int scheduledMinute,
                required String repeatDays,
                Value<bool> isActive = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required DateTime startDate,
                Value<DateTime?> endDate = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => AlarmsCompanion.insert(
                id: id,
                uuid: uuid,
                patientId: patientId,
                medicineId: medicineId,
                mealTiming: mealTiming,
                dosageAmount: dosageAmount,
                scheduledHour: scheduledHour,
                scheduledMinute: scheduledMinute,
                repeatDays: repeatDays,
                isActive: isActive,
                notes: notes,
                startDate: startDate,
                endDate: endDate,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$AlarmsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({patientId = false, medicineId = false}) {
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
                    if (patientId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.patientId,
                                referencedTable: $$AlarmsTableReferences
                                    ._patientIdTable(db),
                                referencedColumn: $$AlarmsTableReferences
                                    ._patientIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (medicineId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.medicineId,
                                referencedTable: $$AlarmsTableReferences
                                    ._medicineIdTable(db),
                                referencedColumn: $$AlarmsTableReferences
                                    ._medicineIdTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$AlarmsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AlarmsTable,
      Alarm,
      $$AlarmsTableFilterComposer,
      $$AlarmsTableOrderingComposer,
      $$AlarmsTableAnnotationComposer,
      $$AlarmsTableCreateCompanionBuilder,
      $$AlarmsTableUpdateCompanionBuilder,
      (Alarm, $$AlarmsTableReferences),
      Alarm,
      PrefetchHooks Function({bool patientId, bool medicineId})
    >;
typedef $$VisitHistoriesTableCreateCompanionBuilder =
    VisitHistoriesCompanion Function({
      Value<int> id,
      required String uuid,
      required int patientId,
      required int doctorId,
      required DateTime visitDate,
      Value<String?> chiefComplaint,
      Value<String?> diagnosis,
      Value<String?> prescriptionNotes,
      Value<String?> followUpInstructions,
      Value<DateTime?> nextVisitDate,
      Value<DateTime> createdAt,
    });
typedef $$VisitHistoriesTableUpdateCompanionBuilder =
    VisitHistoriesCompanion Function({
      Value<int> id,
      Value<String> uuid,
      Value<int> patientId,
      Value<int> doctorId,
      Value<DateTime> visitDate,
      Value<String?> chiefComplaint,
      Value<String?> diagnosis,
      Value<String?> prescriptionNotes,
      Value<String?> followUpInstructions,
      Value<DateTime?> nextVisitDate,
      Value<DateTime> createdAt,
    });

final class $$VisitHistoriesTableReferences
    extends BaseReferences<_$AppDatabase, $VisitHistoriesTable, VisitHistory> {
  $$VisitHistoriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PatientsTable _patientIdTable(_$AppDatabase db) =>
      db.patients.createAlias(
        $_aliasNameGenerator(db.visitHistories.patientId, db.patients.id),
      );

  $$PatientsTableProcessedTableManager get patientId {
    final $_column = $_itemColumn<int>('patient_id')!;

    final manager = $$PatientsTableTableManager(
      $_db,
      $_db.patients,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_patientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $DoctorsTable _doctorIdTable(_$AppDatabase db) =>
      db.doctors.createAlias(
        $_aliasNameGenerator(db.visitHistories.doctorId, db.doctors.id),
      );

  $$DoctorsTableProcessedTableManager get doctorId {
    final $_column = $_itemColumn<int>('doctor_id')!;

    final manager = $$DoctorsTableTableManager(
      $_db,
      $_db.doctors,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_doctorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$VisitHistoriesTableFilterComposer
    extends Composer<_$AppDatabase, $VisitHistoriesTable> {
  $$VisitHistoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get visitDate => $composableBuilder(
    column: $table.visitDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get chiefComplaint => $composableBuilder(
    column: $table.chiefComplaint,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get diagnosis => $composableBuilder(
    column: $table.diagnosis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get prescriptionNotes => $composableBuilder(
    column: $table.prescriptionNotes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get followUpInstructions => $composableBuilder(
    column: $table.followUpInstructions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextVisitDate => $composableBuilder(
    column: $table.nextVisitDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$PatientsTableFilterComposer get patientId {
    final $$PatientsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableFilterComposer(
            $db: $db,
            $table: $db.patients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DoctorsTableFilterComposer get doctorId {
    final $$DoctorsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.doctorId,
      referencedTable: $db.doctors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DoctorsTableFilterComposer(
            $db: $db,
            $table: $db.doctors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VisitHistoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $VisitHistoriesTable> {
  $$VisitHistoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get visitDate => $composableBuilder(
    column: $table.visitDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get chiefComplaint => $composableBuilder(
    column: $table.chiefComplaint,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diagnosis => $composableBuilder(
    column: $table.diagnosis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get prescriptionNotes => $composableBuilder(
    column: $table.prescriptionNotes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get followUpInstructions => $composableBuilder(
    column: $table.followUpInstructions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextVisitDate => $composableBuilder(
    column: $table.nextVisitDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$PatientsTableOrderingComposer get patientId {
    final $$PatientsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableOrderingComposer(
            $db: $db,
            $table: $db.patients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DoctorsTableOrderingComposer get doctorId {
    final $$DoctorsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.doctorId,
      referencedTable: $db.doctors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DoctorsTableOrderingComposer(
            $db: $db,
            $table: $db.doctors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VisitHistoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $VisitHistoriesTable> {
  $$VisitHistoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<DateTime> get visitDate =>
      $composableBuilder(column: $table.visitDate, builder: (column) => column);

  GeneratedColumn<String> get chiefComplaint => $composableBuilder(
    column: $table.chiefComplaint,
    builder: (column) => column,
  );

  GeneratedColumn<String> get diagnosis =>
      $composableBuilder(column: $table.diagnosis, builder: (column) => column);

  GeneratedColumn<String> get prescriptionNotes => $composableBuilder(
    column: $table.prescriptionNotes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get followUpInstructions => $composableBuilder(
    column: $table.followUpInstructions,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get nextVisitDate => $composableBuilder(
    column: $table.nextVisitDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$PatientsTableAnnotationComposer get patientId {
    final $$PatientsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableAnnotationComposer(
            $db: $db,
            $table: $db.patients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DoctorsTableAnnotationComposer get doctorId {
    final $$DoctorsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.doctorId,
      referencedTable: $db.doctors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DoctorsTableAnnotationComposer(
            $db: $db,
            $table: $db.doctors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VisitHistoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VisitHistoriesTable,
          VisitHistory,
          $$VisitHistoriesTableFilterComposer,
          $$VisitHistoriesTableOrderingComposer,
          $$VisitHistoriesTableAnnotationComposer,
          $$VisitHistoriesTableCreateCompanionBuilder,
          $$VisitHistoriesTableUpdateCompanionBuilder,
          (VisitHistory, $$VisitHistoriesTableReferences),
          VisitHistory,
          PrefetchHooks Function({bool patientId, bool doctorId})
        > {
  $$VisitHistoriesTableTableManager(
    _$AppDatabase db,
    $VisitHistoriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VisitHistoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VisitHistoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VisitHistoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> uuid = const Value.absent(),
                Value<int> patientId = const Value.absent(),
                Value<int> doctorId = const Value.absent(),
                Value<DateTime> visitDate = const Value.absent(),
                Value<String?> chiefComplaint = const Value.absent(),
                Value<String?> diagnosis = const Value.absent(),
                Value<String?> prescriptionNotes = const Value.absent(),
                Value<String?> followUpInstructions = const Value.absent(),
                Value<DateTime?> nextVisitDate = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => VisitHistoriesCompanion(
                id: id,
                uuid: uuid,
                patientId: patientId,
                doctorId: doctorId,
                visitDate: visitDate,
                chiefComplaint: chiefComplaint,
                diagnosis: diagnosis,
                prescriptionNotes: prescriptionNotes,
                followUpInstructions: followUpInstructions,
                nextVisitDate: nextVisitDate,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String uuid,
                required int patientId,
                required int doctorId,
                required DateTime visitDate,
                Value<String?> chiefComplaint = const Value.absent(),
                Value<String?> diagnosis = const Value.absent(),
                Value<String?> prescriptionNotes = const Value.absent(),
                Value<String?> followUpInstructions = const Value.absent(),
                Value<DateTime?> nextVisitDate = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => VisitHistoriesCompanion.insert(
                id: id,
                uuid: uuid,
                patientId: patientId,
                doctorId: doctorId,
                visitDate: visitDate,
                chiefComplaint: chiefComplaint,
                diagnosis: diagnosis,
                prescriptionNotes: prescriptionNotes,
                followUpInstructions: followUpInstructions,
                nextVisitDate: nextVisitDate,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$VisitHistoriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({patientId = false, doctorId = false}) {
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
                    if (patientId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.patientId,
                                referencedTable: $$VisitHistoriesTableReferences
                                    ._patientIdTable(db),
                                referencedColumn:
                                    $$VisitHistoriesTableReferences
                                        ._patientIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (doctorId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.doctorId,
                                referencedTable: $$VisitHistoriesTableReferences
                                    ._doctorIdTable(db),
                                referencedColumn:
                                    $$VisitHistoriesTableReferences
                                        ._doctorIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$VisitHistoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VisitHistoriesTable,
      VisitHistory,
      $$VisitHistoriesTableFilterComposer,
      $$VisitHistoriesTableOrderingComposer,
      $$VisitHistoriesTableAnnotationComposer,
      $$VisitHistoriesTableCreateCompanionBuilder,
      $$VisitHistoriesTableUpdateCompanionBuilder,
      (VisitHistory, $$VisitHistoriesTableReferences),
      VisitHistory,
      PrefetchHooks Function({bool patientId, bool doctorId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$PatientsTableTableManager get patients =>
      $$PatientsTableTableManager(_db, _db.patients);
  $$DoctorsTableTableManager get doctors =>
      $$DoctorsTableTableManager(_db, _db.doctors);
  $$MedicinesTableTableManager get medicines =>
      $$MedicinesTableTableManager(_db, _db.medicines);
  $$AlarmsTableTableManager get alarms =>
      $$AlarmsTableTableManager(_db, _db.alarms);
  $$VisitHistoriesTableTableManager get visitHistories =>
      $$VisitHistoriesTableTableManager(_db, _db.visitHistories);
}
