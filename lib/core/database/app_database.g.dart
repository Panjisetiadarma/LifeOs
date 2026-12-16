// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $UsersTable extends Users with TableInfo<$UsersTable, User> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UsersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _namaMeta = const VerificationMeta('nama');
  @override
  late final GeneratedColumn<String> nama = GeneratedColumn<String>(
    'nama',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 120),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _programStudiMeta = const VerificationMeta(
    'programStudi',
  );
  @override
  late final GeneratedColumn<String> programStudi = GeneratedColumn<String>(
    'program_studi',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 80),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _semesterMeta = const VerificationMeta(
    'semester',
  );
  @override
  late final GeneratedColumn<int> semester = GeneratedColumn<int>(
    'semester',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fotoMeta = const VerificationMeta('foto');
  @override
  late final GeneratedColumn<String> foto = GeneratedColumn<String>(
    'foto',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 255),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hashPinMeta = const VerificationMeta(
    'hashPin',
  );
  @override
  late final GeneratedColumn<String> hashPin = GeneratedColumn<String>(
    'hash_pin',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 255),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _saltPinMeta = const VerificationMeta(
    'saltPin',
  );
  @override
  late final GeneratedColumn<String> saltPin = GeneratedColumn<String>(
    'salt_pin',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 64),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _biometrikAktifMeta = const VerificationMeta(
    'biometrikAktif',
  );
  @override
  late final GeneratedColumn<bool> biometrikAktif = GeneratedColumn<bool>(
    'biometrik_aktif',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("biometrik_aktif" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _mataUangMeta = const VerificationMeta(
    'mataUang',
  );
  @override
  late final GeneratedColumn<String> mataUang = GeneratedColumn<String>(
    'mata_uang',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 8),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('IDR'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nama,
    email,
    programStudi,
    semester,
    foto,
    hashPin,
    saltPin,
    biometrikAktif,
    mataUang,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'users';
  @override
  VerificationContext validateIntegrity(
    Insertable<User> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('nama')) {
      context.handle(
        _namaMeta,
        nama.isAcceptableOrUnknown(data['nama']!, _namaMeta),
      );
    } else if (isInserting) {
      context.missing(_namaMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('program_studi')) {
      context.handle(
        _programStudiMeta,
        programStudi.isAcceptableOrUnknown(
          data['program_studi']!,
          _programStudiMeta,
        ),
      );
    }
    if (data.containsKey('semester')) {
      context.handle(
        _semesterMeta,
        semester.isAcceptableOrUnknown(data['semester']!, _semesterMeta),
      );
    }
    if (data.containsKey('foto')) {
      context.handle(
        _fotoMeta,
        foto.isAcceptableOrUnknown(data['foto']!, _fotoMeta),
      );
    }
    if (data.containsKey('hash_pin')) {
      context.handle(
        _hashPinMeta,
        hashPin.isAcceptableOrUnknown(data['hash_pin']!, _hashPinMeta),
      );
    } else if (isInserting) {
      context.missing(_hashPinMeta);
    }
    if (data.containsKey('salt_pin')) {
      context.handle(
        _saltPinMeta,
        saltPin.isAcceptableOrUnknown(data['salt_pin']!, _saltPinMeta),
      );
    } else if (isInserting) {
      context.missing(_saltPinMeta);
    }
    if (data.containsKey('biometrik_aktif')) {
      context.handle(
        _biometrikAktifMeta,
        biometrikAktif.isAcceptableOrUnknown(
          data['biometrik_aktif']!,
          _biometrikAktifMeta,
        ),
      );
    }
    if (data.containsKey('mata_uang')) {
      context.handle(
        _mataUangMeta,
        mataUang.isAcceptableOrUnknown(data['mata_uang']!, _mataUangMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  User map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return User(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      nama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      ),
      programStudi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}program_studi'],
      ),
      semester: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}semester'],
      ),
      foto: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}foto'],
      ),
      hashPin: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hash_pin'],
      )!,
      saltPin: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}salt_pin'],
      )!,
      biometrikAktif: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}biometrik_aktif'],
      )!,
      mataUang: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mata_uang'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $UsersTable createAlias(String alias) {
    return $UsersTable(attachedDatabase, alias);
  }
}

class User extends DataClass implements Insertable<User> {
  final String id;
  final String nama;
  final String? email;
  final String? programStudi;
  final int? semester;
  final String? foto;
  final String hashPin;
  final String saltPin;
  final bool biometrikAktif;
  final String mataUang;
  final String createdAt;
  final String updatedAt;
  final String? deletedAt;
  const User({
    required this.id,
    required this.nama,
    this.email,
    this.programStudi,
    this.semester,
    this.foto,
    required this.hashPin,
    required this.saltPin,
    required this.biometrikAktif,
    required this.mataUang,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['nama'] = Variable<String>(nama);
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || programStudi != null) {
      map['program_studi'] = Variable<String>(programStudi);
    }
    if (!nullToAbsent || semester != null) {
      map['semester'] = Variable<int>(semester);
    }
    if (!nullToAbsent || foto != null) {
      map['foto'] = Variable<String>(foto);
    }
    map['hash_pin'] = Variable<String>(hashPin);
    map['salt_pin'] = Variable<String>(saltPin);
    map['biometrik_aktif'] = Variable<bool>(biometrikAktif);
    map['mata_uang'] = Variable<String>(mataUang);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<String>(deletedAt);
    }
    return map;
  }

  UsersCompanion toCompanion(bool nullToAbsent) {
    return UsersCompanion(
      id: Value(id),
      nama: Value(nama),
      email: email == null && nullToAbsent
          ? const Value.absent()
          : Value(email),
      programStudi: programStudi == null && nullToAbsent
          ? const Value.absent()
          : Value(programStudi),
      semester: semester == null && nullToAbsent
          ? const Value.absent()
          : Value(semester),
      foto: foto == null && nullToAbsent ? const Value.absent() : Value(foto),
      hashPin: Value(hashPin),
      saltPin: Value(saltPin),
      biometrikAktif: Value(biometrikAktif),
      mataUang: Value(mataUang),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory User.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return User(
      id: serializer.fromJson<String>(json['id']),
      nama: serializer.fromJson<String>(json['nama']),
      email: serializer.fromJson<String?>(json['email']),
      programStudi: serializer.fromJson<String?>(json['programStudi']),
      semester: serializer.fromJson<int?>(json['semester']),
      foto: serializer.fromJson<String?>(json['foto']),
      hashPin: serializer.fromJson<String>(json['hashPin']),
      saltPin: serializer.fromJson<String>(json['saltPin']),
      biometrikAktif: serializer.fromJson<bool>(json['biometrikAktif']),
      mataUang: serializer.fromJson<String>(json['mataUang']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
      deletedAt: serializer.fromJson<String?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nama': serializer.toJson<String>(nama),
      'email': serializer.toJson<String?>(email),
      'programStudi': serializer.toJson<String?>(programStudi),
      'semester': serializer.toJson<int?>(semester),
      'foto': serializer.toJson<String?>(foto),
      'hashPin': serializer.toJson<String>(hashPin),
      'saltPin': serializer.toJson<String>(saltPin),
      'biometrikAktif': serializer.toJson<bool>(biometrikAktif),
      'mataUang': serializer.toJson<String>(mataUang),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
      'deletedAt': serializer.toJson<String?>(deletedAt),
    };
  }

  User copyWith({
    String? id,
    String? nama,
    Value<String?> email = const Value.absent(),
    Value<String?> programStudi = const Value.absent(),
    Value<int?> semester = const Value.absent(),
    Value<String?> foto = const Value.absent(),
    String? hashPin,
    String? saltPin,
    bool? biometrikAktif,
    String? mataUang,
    String? createdAt,
    String? updatedAt,
    Value<String?> deletedAt = const Value.absent(),
  }) => User(
    id: id ?? this.id,
    nama: nama ?? this.nama,
    email: email.present ? email.value : this.email,
    programStudi: programStudi.present ? programStudi.value : this.programStudi,
    semester: semester.present ? semester.value : this.semester,
    foto: foto.present ? foto.value : this.foto,
    hashPin: hashPin ?? this.hashPin,
    saltPin: saltPin ?? this.saltPin,
    biometrikAktif: biometrikAktif ?? this.biometrikAktif,
    mataUang: mataUang ?? this.mataUang,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  User copyWithCompanion(UsersCompanion data) {
    return User(
      id: data.id.present ? data.id.value : this.id,
      nama: data.nama.present ? data.nama.value : this.nama,
      email: data.email.present ? data.email.value : this.email,
      programStudi: data.programStudi.present
          ? data.programStudi.value
          : this.programStudi,
      semester: data.semester.present ? data.semester.value : this.semester,
      foto: data.foto.present ? data.foto.value : this.foto,
      hashPin: data.hashPin.present ? data.hashPin.value : this.hashPin,
      saltPin: data.saltPin.present ? data.saltPin.value : this.saltPin,
      biometrikAktif: data.biometrikAktif.present
          ? data.biometrikAktif.value
          : this.biometrikAktif,
      mataUang: data.mataUang.present ? data.mataUang.value : this.mataUang,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('User(')
          ..write('id: $id, ')
          ..write('nama: $nama, ')
          ..write('email: $email, ')
          ..write('programStudi: $programStudi, ')
          ..write('semester: $semester, ')
          ..write('foto: $foto, ')
          ..write('hashPin: $hashPin, ')
          ..write('saltPin: $saltPin, ')
          ..write('biometrikAktif: $biometrikAktif, ')
          ..write('mataUang: $mataUang, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nama,
    email,
    programStudi,
    semester,
    foto,
    hashPin,
    saltPin,
    biometrikAktif,
    mataUang,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is User &&
          other.id == this.id &&
          other.nama == this.nama &&
          other.email == this.email &&
          other.programStudi == this.programStudi &&
          other.semester == this.semester &&
          other.foto == this.foto &&
          other.hashPin == this.hashPin &&
          other.saltPin == this.saltPin &&
          other.biometrikAktif == this.biometrikAktif &&
          other.mataUang == this.mataUang &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class UsersCompanion extends UpdateCompanion<User> {
  final Value<String> id;
  final Value<String> nama;
  final Value<String?> email;
  final Value<String?> programStudi;
  final Value<int?> semester;
  final Value<String?> foto;
  final Value<String> hashPin;
  final Value<String> saltPin;
  final Value<bool> biometrikAktif;
  final Value<String> mataUang;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<String?> deletedAt;
  final Value<int> rowid;
  const UsersCompanion({
    this.id = const Value.absent(),
    this.nama = const Value.absent(),
    this.email = const Value.absent(),
    this.programStudi = const Value.absent(),
    this.semester = const Value.absent(),
    this.foto = const Value.absent(),
    this.hashPin = const Value.absent(),
    this.saltPin = const Value.absent(),
    this.biometrikAktif = const Value.absent(),
    this.mataUang = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UsersCompanion.insert({
    required String id,
    required String nama,
    this.email = const Value.absent(),
    this.programStudi = const Value.absent(),
    this.semester = const Value.absent(),
    this.foto = const Value.absent(),
    required String hashPin,
    required String saltPin,
    this.biometrikAktif = const Value.absent(),
    this.mataUang = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       nama = Value(nama),
       hashPin = Value(hashPin),
       saltPin = Value(saltPin),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<User> custom({
    Expression<String>? id,
    Expression<String>? nama,
    Expression<String>? email,
    Expression<String>? programStudi,
    Expression<int>? semester,
    Expression<String>? foto,
    Expression<String>? hashPin,
    Expression<String>? saltPin,
    Expression<bool>? biometrikAktif,
    Expression<String>? mataUang,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<String>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nama != null) 'nama': nama,
      if (email != null) 'email': email,
      if (programStudi != null) 'program_studi': programStudi,
      if (semester != null) 'semester': semester,
      if (foto != null) 'foto': foto,
      if (hashPin != null) 'hash_pin': hashPin,
      if (saltPin != null) 'salt_pin': saltPin,
      if (biometrikAktif != null) 'biometrik_aktif': biometrikAktif,
      if (mataUang != null) 'mata_uang': mataUang,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UsersCompanion copyWith({
    Value<String>? id,
    Value<String>? nama,
    Value<String?>? email,
    Value<String?>? programStudi,
    Value<int?>? semester,
    Value<String?>? foto,
    Value<String>? hashPin,
    Value<String>? saltPin,
    Value<bool>? biometrikAktif,
    Value<String>? mataUang,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<String?>? deletedAt,
    Value<int>? rowid,
  }) {
    return UsersCompanion(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      email: email ?? this.email,
      programStudi: programStudi ?? this.programStudi,
      semester: semester ?? this.semester,
      foto: foto ?? this.foto,
      hashPin: hashPin ?? this.hashPin,
      saltPin: saltPin ?? this.saltPin,
      biometrikAktif: biometrikAktif ?? this.biometrikAktif,
      mataUang: mataUang ?? this.mataUang,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nama.present) {
      map['nama'] = Variable<String>(nama.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (programStudi.present) {
      map['program_studi'] = Variable<String>(programStudi.value);
    }
    if (semester.present) {
      map['semester'] = Variable<int>(semester.value);
    }
    if (foto.present) {
      map['foto'] = Variable<String>(foto.value);
    }
    if (hashPin.present) {
      map['hash_pin'] = Variable<String>(hashPin.value);
    }
    if (saltPin.present) {
      map['salt_pin'] = Variable<String>(saltPin.value);
    }
    if (biometrikAktif.present) {
      map['biometrik_aktif'] = Variable<bool>(biometrikAktif.value);
    }
    if (mataUang.present) {
      map['mata_uang'] = Variable<String>(mataUang.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UsersCompanion(')
          ..write('id: $id, ')
          ..write('nama: $nama, ')
          ..write('email: $email, ')
          ..write('programStudi: $programStudi, ')
          ..write('semester: $semester, ')
          ..write('foto: $foto, ')
          ..write('hashPin: $hashPin, ')
          ..write('saltPin: $saltPin, ')
          ..write('biometrikAktif: $biometrikAktif, ')
          ..write('mataUang: $mataUang, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WalletsTable extends Wallets with TableInfo<$WalletsTable, Wallet> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WalletsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id)',
    ),
  );
  static const VerificationMeta _namaDompetMeta = const VerificationMeta(
    'namaDompet',
  );
  @override
  late final GeneratedColumn<String> namaDompet = GeneratedColumn<String>(
    'nama_dompet',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 60,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _jenisMeta = const VerificationMeta('jenis');
  @override
  late final GeneratedColumn<String> jenis = GeneratedColumn<String>(
    'jenis',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 16),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _saldoAwalMeta = const VerificationMeta(
    'saldoAwal',
  );
  @override
  late final GeneratedColumn<double> saldoAwal = GeneratedColumn<double>(
    'saldo_awal',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _ikonMeta = const VerificationMeta('ikon');
  @override
  late final GeneratedColumn<String> ikon = GeneratedColumn<String>(
    'ikon',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 32),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _warnaMeta = const VerificationMeta('warna');
  @override
  late final GeneratedColumn<String> warna = GeneratedColumn<String>(
    'warna',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 32),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _diarsipkanMeta = const VerificationMeta(
    'diarsipkan',
  );
  @override
  late final GeneratedColumn<bool> diarsipkan = GeneratedColumn<bool>(
    'diarsipkan',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("diarsipkan" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    namaDompet,
    jenis,
    saldoAwal,
    ikon,
    warna,
    diarsipkan,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'wallets';
  @override
  VerificationContext validateIntegrity(
    Insertable<Wallet> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('nama_dompet')) {
      context.handle(
        _namaDompetMeta,
        namaDompet.isAcceptableOrUnknown(data['nama_dompet']!, _namaDompetMeta),
      );
    } else if (isInserting) {
      context.missing(_namaDompetMeta);
    }
    if (data.containsKey('jenis')) {
      context.handle(
        _jenisMeta,
        jenis.isAcceptableOrUnknown(data['jenis']!, _jenisMeta),
      );
    } else if (isInserting) {
      context.missing(_jenisMeta);
    }
    if (data.containsKey('saldo_awal')) {
      context.handle(
        _saldoAwalMeta,
        saldoAwal.isAcceptableOrUnknown(data['saldo_awal']!, _saldoAwalMeta),
      );
    }
    if (data.containsKey('ikon')) {
      context.handle(
        _ikonMeta,
        ikon.isAcceptableOrUnknown(data['ikon']!, _ikonMeta),
      );
    }
    if (data.containsKey('warna')) {
      context.handle(
        _warnaMeta,
        warna.isAcceptableOrUnknown(data['warna']!, _warnaMeta),
      );
    }
    if (data.containsKey('diarsipkan')) {
      context.handle(
        _diarsipkanMeta,
        diarsipkan.isAcceptableOrUnknown(data['diarsipkan']!, _diarsipkanMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Wallet map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Wallet(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      namaDompet: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama_dompet'],
      )!,
      jenis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}jenis'],
      )!,
      saldoAwal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}saldo_awal'],
      )!,
      ikon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ikon'],
      ),
      warna: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}warna'],
      ),
      diarsipkan: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}diarsipkan'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $WalletsTable createAlias(String alias) {
    return $WalletsTable(attachedDatabase, alias);
  }
}

class Wallet extends DataClass implements Insertable<Wallet> {
  final String id;
  final String userId;
  final String namaDompet;
  final String jenis;
  final double saldoAwal;
  final String? ikon;
  final String? warna;
  final bool diarsipkan;
  final String createdAt;
  final String updatedAt;
  final String? deletedAt;
  const Wallet({
    required this.id,
    required this.userId,
    required this.namaDompet,
    required this.jenis,
    required this.saldoAwal,
    this.ikon,
    this.warna,
    required this.diarsipkan,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['nama_dompet'] = Variable<String>(namaDompet);
    map['jenis'] = Variable<String>(jenis);
    map['saldo_awal'] = Variable<double>(saldoAwal);
    if (!nullToAbsent || ikon != null) {
      map['ikon'] = Variable<String>(ikon);
    }
    if (!nullToAbsent || warna != null) {
      map['warna'] = Variable<String>(warna);
    }
    map['diarsipkan'] = Variable<bool>(diarsipkan);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<String>(deletedAt);
    }
    return map;
  }

  WalletsCompanion toCompanion(bool nullToAbsent) {
    return WalletsCompanion(
      id: Value(id),
      userId: Value(userId),
      namaDompet: Value(namaDompet),
      jenis: Value(jenis),
      saldoAwal: Value(saldoAwal),
      ikon: ikon == null && nullToAbsent ? const Value.absent() : Value(ikon),
      warna: warna == null && nullToAbsent
          ? const Value.absent()
          : Value(warna),
      diarsipkan: Value(diarsipkan),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory Wallet.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Wallet(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      namaDompet: serializer.fromJson<String>(json['namaDompet']),
      jenis: serializer.fromJson<String>(json['jenis']),
      saldoAwal: serializer.fromJson<double>(json['saldoAwal']),
      ikon: serializer.fromJson<String?>(json['ikon']),
      warna: serializer.fromJson<String?>(json['warna']),
      diarsipkan: serializer.fromJson<bool>(json['diarsipkan']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
      deletedAt: serializer.fromJson<String?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'namaDompet': serializer.toJson<String>(namaDompet),
      'jenis': serializer.toJson<String>(jenis),
      'saldoAwal': serializer.toJson<double>(saldoAwal),
      'ikon': serializer.toJson<String?>(ikon),
      'warna': serializer.toJson<String?>(warna),
      'diarsipkan': serializer.toJson<bool>(diarsipkan),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
      'deletedAt': serializer.toJson<String?>(deletedAt),
    };
  }

  Wallet copyWith({
    String? id,
    String? userId,
    String? namaDompet,
    String? jenis,
    double? saldoAwal,
    Value<String?> ikon = const Value.absent(),
    Value<String?> warna = const Value.absent(),
    bool? diarsipkan,
    String? createdAt,
    String? updatedAt,
    Value<String?> deletedAt = const Value.absent(),
  }) => Wallet(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    namaDompet: namaDompet ?? this.namaDompet,
    jenis: jenis ?? this.jenis,
    saldoAwal: saldoAwal ?? this.saldoAwal,
    ikon: ikon.present ? ikon.value : this.ikon,
    warna: warna.present ? warna.value : this.warna,
    diarsipkan: diarsipkan ?? this.diarsipkan,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  Wallet copyWithCompanion(WalletsCompanion data) {
    return Wallet(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      namaDompet: data.namaDompet.present
          ? data.namaDompet.value
          : this.namaDompet,
      jenis: data.jenis.present ? data.jenis.value : this.jenis,
      saldoAwal: data.saldoAwal.present ? data.saldoAwal.value : this.saldoAwal,
      ikon: data.ikon.present ? data.ikon.value : this.ikon,
      warna: data.warna.present ? data.warna.value : this.warna,
      diarsipkan: data.diarsipkan.present
          ? data.diarsipkan.value
          : this.diarsipkan,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Wallet(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('namaDompet: $namaDompet, ')
          ..write('jenis: $jenis, ')
          ..write('saldoAwal: $saldoAwal, ')
          ..write('ikon: $ikon, ')
          ..write('warna: $warna, ')
          ..write('diarsipkan: $diarsipkan, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    namaDompet,
    jenis,
    saldoAwal,
    ikon,
    warna,
    diarsipkan,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Wallet &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.namaDompet == this.namaDompet &&
          other.jenis == this.jenis &&
          other.saldoAwal == this.saldoAwal &&
          other.ikon == this.ikon &&
          other.warna == this.warna &&
          other.diarsipkan == this.diarsipkan &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class WalletsCompanion extends UpdateCompanion<Wallet> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> namaDompet;
  final Value<String> jenis;
  final Value<double> saldoAwal;
  final Value<String?> ikon;
  final Value<String?> warna;
  final Value<bool> diarsipkan;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<String?> deletedAt;
  final Value<int> rowid;
  const WalletsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.namaDompet = const Value.absent(),
    this.jenis = const Value.absent(),
    this.saldoAwal = const Value.absent(),
    this.ikon = const Value.absent(),
    this.warna = const Value.absent(),
    this.diarsipkan = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WalletsCompanion.insert({
    required String id,
    required String userId,
    required String namaDompet,
    required String jenis,
    this.saldoAwal = const Value.absent(),
    this.ikon = const Value.absent(),
    this.warna = const Value.absent(),
    this.diarsipkan = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       namaDompet = Value(namaDompet),
       jenis = Value(jenis),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Wallet> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? namaDompet,
    Expression<String>? jenis,
    Expression<double>? saldoAwal,
    Expression<String>? ikon,
    Expression<String>? warna,
    Expression<bool>? diarsipkan,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<String>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (namaDompet != null) 'nama_dompet': namaDompet,
      if (jenis != null) 'jenis': jenis,
      if (saldoAwal != null) 'saldo_awal': saldoAwal,
      if (ikon != null) 'ikon': ikon,
      if (warna != null) 'warna': warna,
      if (diarsipkan != null) 'diarsipkan': diarsipkan,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WalletsCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? namaDompet,
    Value<String>? jenis,
    Value<double>? saldoAwal,
    Value<String?>? ikon,
    Value<String?>? warna,
    Value<bool>? diarsipkan,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<String?>? deletedAt,
    Value<int>? rowid,
  }) {
    return WalletsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      namaDompet: namaDompet ?? this.namaDompet,
      jenis: jenis ?? this.jenis,
      saldoAwal: saldoAwal ?? this.saldoAwal,
      ikon: ikon ?? this.ikon,
      warna: warna ?? this.warna,
      diarsipkan: diarsipkan ?? this.diarsipkan,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (namaDompet.present) {
      map['nama_dompet'] = Variable<String>(namaDompet.value);
    }
    if (jenis.present) {
      map['jenis'] = Variable<String>(jenis.value);
    }
    if (saldoAwal.present) {
      map['saldo_awal'] = Variable<double>(saldoAwal.value);
    }
    if (ikon.present) {
      map['ikon'] = Variable<String>(ikon.value);
    }
    if (warna.present) {
      map['warna'] = Variable<String>(warna.value);
    }
    if (diarsipkan.present) {
      map['diarsipkan'] = Variable<bool>(diarsipkan.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WalletsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('namaDompet: $namaDompet, ')
          ..write('jenis: $jenis, ')
          ..write('saldoAwal: $saldoAwal, ')
          ..write('ikon: $ikon, ')
          ..write('warna: $warna, ')
          ..write('diarsipkan: $diarsipkan, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CategoriesTable extends Categories
    with TableInfo<$CategoriesTable, Category> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id)',
    ),
  );
  static const VerificationMeta _namaKategoriMeta = const VerificationMeta(
    'namaKategori',
  );
  @override
  late final GeneratedColumn<String> namaKategori = GeneratedColumn<String>(
    'nama_kategori',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 60,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tipeMeta = const VerificationMeta('tipe');
  @override
  late final GeneratedColumn<String> tipe = GeneratedColumn<String>(
    'tipe',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 12),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ikonMeta = const VerificationMeta('ikon');
  @override
  late final GeneratedColumn<String> ikon = GeneratedColumn<String>(
    'ikon',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 32),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _warnaMeta = const VerificationMeta('warna');
  @override
  late final GeneratedColumn<String> warna = GeneratedColumn<String>(
    'warna',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 32),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idIndukMeta = const VerificationMeta(
    'idInduk',
  );
  @override
  late final GeneratedColumn<String> idInduk = GeneratedColumn<String>(
    'id_induk',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _urutanMeta = const VerificationMeta('urutan');
  @override
  late final GeneratedColumn<int> urutan = GeneratedColumn<int>(
    'urutan',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _bawaanMeta = const VerificationMeta('bawaan');
  @override
  late final GeneratedColumn<bool> bawaan = GeneratedColumn<bool>(
    'bawaan',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("bawaan" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _diarsipkanMeta = const VerificationMeta(
    'diarsipkan',
  );
  @override
  late final GeneratedColumn<bool> diarsipkan = GeneratedColumn<bool>(
    'diarsipkan',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("diarsipkan" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    namaKategori,
    tipe,
    ikon,
    warna,
    idInduk,
    urutan,
    bawaan,
    diarsipkan,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<Category> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('nama_kategori')) {
      context.handle(
        _namaKategoriMeta,
        namaKategori.isAcceptableOrUnknown(
          data['nama_kategori']!,
          _namaKategoriMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_namaKategoriMeta);
    }
    if (data.containsKey('tipe')) {
      context.handle(
        _tipeMeta,
        tipe.isAcceptableOrUnknown(data['tipe']!, _tipeMeta),
      );
    } else if (isInserting) {
      context.missing(_tipeMeta);
    }
    if (data.containsKey('ikon')) {
      context.handle(
        _ikonMeta,
        ikon.isAcceptableOrUnknown(data['ikon']!, _ikonMeta),
      );
    }
    if (data.containsKey('warna')) {
      context.handle(
        _warnaMeta,
        warna.isAcceptableOrUnknown(data['warna']!, _warnaMeta),
      );
    }
    if (data.containsKey('id_induk')) {
      context.handle(
        _idIndukMeta,
        idInduk.isAcceptableOrUnknown(data['id_induk']!, _idIndukMeta),
      );
    }
    if (data.containsKey('urutan')) {
      context.handle(
        _urutanMeta,
        urutan.isAcceptableOrUnknown(data['urutan']!, _urutanMeta),
      );
    }
    if (data.containsKey('bawaan')) {
      context.handle(
        _bawaanMeta,
        bawaan.isAcceptableOrUnknown(data['bawaan']!, _bawaanMeta),
      );
    }
    if (data.containsKey('diarsipkan')) {
      context.handle(
        _diarsipkanMeta,
        diarsipkan.isAcceptableOrUnknown(data['diarsipkan']!, _diarsipkanMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Category map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Category(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      namaKategori: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama_kategori'],
      )!,
      tipe: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipe'],
      )!,
      ikon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ikon'],
      ),
      warna: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}warna'],
      ),
      idInduk: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_induk'],
      ),
      urutan: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}urutan'],
      )!,
      bawaan: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}bawaan'],
      )!,
      diarsipkan: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}diarsipkan'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $CategoriesTable createAlias(String alias) {
    return $CategoriesTable(attachedDatabase, alias);
  }
}

class Category extends DataClass implements Insertable<Category> {
  final String id;
  final String userId;
  final String namaKategori;
  final String tipe;
  final String? ikon;
  final String? warna;
  final String? idInduk;
  final int urutan;
  final bool bawaan;
  final bool diarsipkan;
  final String createdAt;
  final String updatedAt;
  final String? deletedAt;
  const Category({
    required this.id,
    required this.userId,
    required this.namaKategori,
    required this.tipe,
    this.ikon,
    this.warna,
    this.idInduk,
    required this.urutan,
    required this.bawaan,
    required this.diarsipkan,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['nama_kategori'] = Variable<String>(namaKategori);
    map['tipe'] = Variable<String>(tipe);
    if (!nullToAbsent || ikon != null) {
      map['ikon'] = Variable<String>(ikon);
    }
    if (!nullToAbsent || warna != null) {
      map['warna'] = Variable<String>(warna);
    }
    if (!nullToAbsent || idInduk != null) {
      map['id_induk'] = Variable<String>(idInduk);
    }
    map['urutan'] = Variable<int>(urutan);
    map['bawaan'] = Variable<bool>(bawaan);
    map['diarsipkan'] = Variable<bool>(diarsipkan);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<String>(deletedAt);
    }
    return map;
  }

  CategoriesCompanion toCompanion(bool nullToAbsent) {
    return CategoriesCompanion(
      id: Value(id),
      userId: Value(userId),
      namaKategori: Value(namaKategori),
      tipe: Value(tipe),
      ikon: ikon == null && nullToAbsent ? const Value.absent() : Value(ikon),
      warna: warna == null && nullToAbsent
          ? const Value.absent()
          : Value(warna),
      idInduk: idInduk == null && nullToAbsent
          ? const Value.absent()
          : Value(idInduk),
      urutan: Value(urutan),
      bawaan: Value(bawaan),
      diarsipkan: Value(diarsipkan),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory Category.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Category(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      namaKategori: serializer.fromJson<String>(json['namaKategori']),
      tipe: serializer.fromJson<String>(json['tipe']),
      ikon: serializer.fromJson<String?>(json['ikon']),
      warna: serializer.fromJson<String?>(json['warna']),
      idInduk: serializer.fromJson<String?>(json['idInduk']),
      urutan: serializer.fromJson<int>(json['urutan']),
      bawaan: serializer.fromJson<bool>(json['bawaan']),
      diarsipkan: serializer.fromJson<bool>(json['diarsipkan']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
      deletedAt: serializer.fromJson<String?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'namaKategori': serializer.toJson<String>(namaKategori),
      'tipe': serializer.toJson<String>(tipe),
      'ikon': serializer.toJson<String?>(ikon),
      'warna': serializer.toJson<String?>(warna),
      'idInduk': serializer.toJson<String?>(idInduk),
      'urutan': serializer.toJson<int>(urutan),
      'bawaan': serializer.toJson<bool>(bawaan),
      'diarsipkan': serializer.toJson<bool>(diarsipkan),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
      'deletedAt': serializer.toJson<String?>(deletedAt),
    };
  }

  Category copyWith({
    String? id,
    String? userId,
    String? namaKategori,
    String? tipe,
    Value<String?> ikon = const Value.absent(),
    Value<String?> warna = const Value.absent(),
    Value<String?> idInduk = const Value.absent(),
    int? urutan,
    bool? bawaan,
    bool? diarsipkan,
    String? createdAt,
    String? updatedAt,
    Value<String?> deletedAt = const Value.absent(),
  }) => Category(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    namaKategori: namaKategori ?? this.namaKategori,
    tipe: tipe ?? this.tipe,
    ikon: ikon.present ? ikon.value : this.ikon,
    warna: warna.present ? warna.value : this.warna,
    idInduk: idInduk.present ? idInduk.value : this.idInduk,
    urutan: urutan ?? this.urutan,
    bawaan: bawaan ?? this.bawaan,
    diarsipkan: diarsipkan ?? this.diarsipkan,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  Category copyWithCompanion(CategoriesCompanion data) {
    return Category(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      namaKategori: data.namaKategori.present
          ? data.namaKategori.value
          : this.namaKategori,
      tipe: data.tipe.present ? data.tipe.value : this.tipe,
      ikon: data.ikon.present ? data.ikon.value : this.ikon,
      warna: data.warna.present ? data.warna.value : this.warna,
      idInduk: data.idInduk.present ? data.idInduk.value : this.idInduk,
      urutan: data.urutan.present ? data.urutan.value : this.urutan,
      bawaan: data.bawaan.present ? data.bawaan.value : this.bawaan,
      diarsipkan: data.diarsipkan.present
          ? data.diarsipkan.value
          : this.diarsipkan,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Category(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('namaKategori: $namaKategori, ')
          ..write('tipe: $tipe, ')
          ..write('ikon: $ikon, ')
          ..write('warna: $warna, ')
          ..write('idInduk: $idInduk, ')
          ..write('urutan: $urutan, ')
          ..write('bawaan: $bawaan, ')
          ..write('diarsipkan: $diarsipkan, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    namaKategori,
    tipe,
    ikon,
    warna,
    idInduk,
    urutan,
    bawaan,
    diarsipkan,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Category &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.namaKategori == this.namaKategori &&
          other.tipe == this.tipe &&
          other.ikon == this.ikon &&
          other.warna == this.warna &&
          other.idInduk == this.idInduk &&
          other.urutan == this.urutan &&
          other.bawaan == this.bawaan &&
          other.diarsipkan == this.diarsipkan &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class CategoriesCompanion extends UpdateCompanion<Category> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> namaKategori;
  final Value<String> tipe;
  final Value<String?> ikon;
  final Value<String?> warna;
  final Value<String?> idInduk;
  final Value<int> urutan;
  final Value<bool> bawaan;
  final Value<bool> diarsipkan;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<String?> deletedAt;
  final Value<int> rowid;
  const CategoriesCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.namaKategori = const Value.absent(),
    this.tipe = const Value.absent(),
    this.ikon = const Value.absent(),
    this.warna = const Value.absent(),
    this.idInduk = const Value.absent(),
    this.urutan = const Value.absent(),
    this.bawaan = const Value.absent(),
    this.diarsipkan = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CategoriesCompanion.insert({
    required String id,
    required String userId,
    required String namaKategori,
    required String tipe,
    this.ikon = const Value.absent(),
    this.warna = const Value.absent(),
    this.idInduk = const Value.absent(),
    this.urutan = const Value.absent(),
    this.bawaan = const Value.absent(),
    this.diarsipkan = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       namaKategori = Value(namaKategori),
       tipe = Value(tipe),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Category> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? namaKategori,
    Expression<String>? tipe,
    Expression<String>? ikon,
    Expression<String>? warna,
    Expression<String>? idInduk,
    Expression<int>? urutan,
    Expression<bool>? bawaan,
    Expression<bool>? diarsipkan,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<String>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (namaKategori != null) 'nama_kategori': namaKategori,
      if (tipe != null) 'tipe': tipe,
      if (ikon != null) 'ikon': ikon,
      if (warna != null) 'warna': warna,
      if (idInduk != null) 'id_induk': idInduk,
      if (urutan != null) 'urutan': urutan,
      if (bawaan != null) 'bawaan': bawaan,
      if (diarsipkan != null) 'diarsipkan': diarsipkan,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CategoriesCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? namaKategori,
    Value<String>? tipe,
    Value<String?>? ikon,
    Value<String?>? warna,
    Value<String?>? idInduk,
    Value<int>? urutan,
    Value<bool>? bawaan,
    Value<bool>? diarsipkan,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<String?>? deletedAt,
    Value<int>? rowid,
  }) {
    return CategoriesCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      namaKategori: namaKategori ?? this.namaKategori,
      tipe: tipe ?? this.tipe,
      ikon: ikon ?? this.ikon,
      warna: warna ?? this.warna,
      idInduk: idInduk ?? this.idInduk,
      urutan: urutan ?? this.urutan,
      bawaan: bawaan ?? this.bawaan,
      diarsipkan: diarsipkan ?? this.diarsipkan,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (namaKategori.present) {
      map['nama_kategori'] = Variable<String>(namaKategori.value);
    }
    if (tipe.present) {
      map['tipe'] = Variable<String>(tipe.value);
    }
    if (ikon.present) {
      map['ikon'] = Variable<String>(ikon.value);
    }
    if (warna.present) {
      map['warna'] = Variable<String>(warna.value);
    }
    if (idInduk.present) {
      map['id_induk'] = Variable<String>(idInduk.value);
    }
    if (urutan.present) {
      map['urutan'] = Variable<int>(urutan.value);
    }
    if (bawaan.present) {
      map['bawaan'] = Variable<bool>(bawaan.value);
    }
    if (diarsipkan.present) {
      map['diarsipkan'] = Variable<bool>(diarsipkan.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriesCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('namaKategori: $namaKategori, ')
          ..write('tipe: $tipe, ')
          ..write('ikon: $ikon, ')
          ..write('warna: $warna, ')
          ..write('idInduk: $idInduk, ')
          ..write('urutan: $urutan, ')
          ..write('bawaan: $bawaan, ')
          ..write('diarsipkan: $diarsipkan, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BudgetsTable extends Budgets with TableInfo<$BudgetsTable, Budget> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BudgetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id)',
    ),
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
      'REFERENCES categories (id)',
    ),
  );
  static const VerificationMeta _plafonMeta = const VerificationMeta('plafon');
  @override
  late final GeneratedColumn<double> plafon = GeneratedColumn<double>(
    'plafon',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _periodeMeta = const VerificationMeta(
    'periode',
  );
  @override
  late final GeneratedColumn<String> periode = GeneratedColumn<String>(
    'periode',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 16),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _berlakuDariMeta = const VerificationMeta(
    'berlakuDari',
  );
  @override
  late final GeneratedColumn<String> berlakuDari = GeneratedColumn<String>(
    'berlaku_dari',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _berlakuSampaiMeta = const VerificationMeta(
    'berlakuSampai',
  );
  @override
  late final GeneratedColumn<String> berlakuSampai = GeneratedColumn<String>(
    'berlaku_sampai',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _terpakaiMeta = const VerificationMeta(
    'terpakai',
  );
  @override
  late final GeneratedColumn<double> terpakai = GeneratedColumn<double>(
    'terpakai',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _berulangMeta = const VerificationMeta(
    'berulang',
  );
  @override
  late final GeneratedColumn<bool> berulang = GeneratedColumn<bool>(
    'berulang',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("berulang" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _statusAmbangMeta = const VerificationMeta(
    'statusAmbang',
  );
  @override
  late final GeneratedColumn<String> statusAmbang = GeneratedColumn<String>(
    'status_ambang',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 16),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('aman'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    categoryId,
    plafon,
    periode,
    berlakuDari,
    berlakuSampai,
    terpakai,
    berulang,
    statusAmbang,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'budgets';
  @override
  VerificationContext validateIntegrity(
    Insertable<Budget> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('plafon')) {
      context.handle(
        _plafonMeta,
        plafon.isAcceptableOrUnknown(data['plafon']!, _plafonMeta),
      );
    } else if (isInserting) {
      context.missing(_plafonMeta);
    }
    if (data.containsKey('periode')) {
      context.handle(
        _periodeMeta,
        periode.isAcceptableOrUnknown(data['periode']!, _periodeMeta),
      );
    } else if (isInserting) {
      context.missing(_periodeMeta);
    }
    if (data.containsKey('berlaku_dari')) {
      context.handle(
        _berlakuDariMeta,
        berlakuDari.isAcceptableOrUnknown(
          data['berlaku_dari']!,
          _berlakuDariMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_berlakuDariMeta);
    }
    if (data.containsKey('berlaku_sampai')) {
      context.handle(
        _berlakuSampaiMeta,
        berlakuSampai.isAcceptableOrUnknown(
          data['berlaku_sampai']!,
          _berlakuSampaiMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_berlakuSampaiMeta);
    }
    if (data.containsKey('terpakai')) {
      context.handle(
        _terpakaiMeta,
        terpakai.isAcceptableOrUnknown(data['terpakai']!, _terpakaiMeta),
      );
    }
    if (data.containsKey('berulang')) {
      context.handle(
        _berulangMeta,
        berulang.isAcceptableOrUnknown(data['berulang']!, _berulangMeta),
      );
    }
    if (data.containsKey('status_ambang')) {
      context.handle(
        _statusAmbangMeta,
        statusAmbang.isAcceptableOrUnknown(
          data['status_ambang']!,
          _statusAmbangMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Budget map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Budget(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_id'],
      )!,
      plafon: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}plafon'],
      )!,
      periode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}periode'],
      )!,
      berlakuDari: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}berlaku_dari'],
      )!,
      berlakuSampai: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}berlaku_sampai'],
      )!,
      terpakai: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}terpakai'],
      )!,
      berulang: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}berulang'],
      )!,
      statusAmbang: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status_ambang'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $BudgetsTable createAlias(String alias) {
    return $BudgetsTable(attachedDatabase, alias);
  }
}

class Budget extends DataClass implements Insertable<Budget> {
  final String id;
  final String userId;
  final String categoryId;
  final double plafon;
  final String periode;
  final String berlakuDari;
  final String berlakuSampai;
  final double terpakai;
  final bool berulang;
  final String statusAmbang;
  final String createdAt;
  final String updatedAt;
  final String? deletedAt;
  const Budget({
    required this.id,
    required this.userId,
    required this.categoryId,
    required this.plafon,
    required this.periode,
    required this.berlakuDari,
    required this.berlakuSampai,
    required this.terpakai,
    required this.berulang,
    required this.statusAmbang,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['category_id'] = Variable<String>(categoryId);
    map['plafon'] = Variable<double>(plafon);
    map['periode'] = Variable<String>(periode);
    map['berlaku_dari'] = Variable<String>(berlakuDari);
    map['berlaku_sampai'] = Variable<String>(berlakuSampai);
    map['terpakai'] = Variable<double>(terpakai);
    map['berulang'] = Variable<bool>(berulang);
    map['status_ambang'] = Variable<String>(statusAmbang);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<String>(deletedAt);
    }
    return map;
  }

  BudgetsCompanion toCompanion(bool nullToAbsent) {
    return BudgetsCompanion(
      id: Value(id),
      userId: Value(userId),
      categoryId: Value(categoryId),
      plafon: Value(plafon),
      periode: Value(periode),
      berlakuDari: Value(berlakuDari),
      berlakuSampai: Value(berlakuSampai),
      terpakai: Value(terpakai),
      berulang: Value(berulang),
      statusAmbang: Value(statusAmbang),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory Budget.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Budget(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      categoryId: serializer.fromJson<String>(json['categoryId']),
      plafon: serializer.fromJson<double>(json['plafon']),
      periode: serializer.fromJson<String>(json['periode']),
      berlakuDari: serializer.fromJson<String>(json['berlakuDari']),
      berlakuSampai: serializer.fromJson<String>(json['berlakuSampai']),
      terpakai: serializer.fromJson<double>(json['terpakai']),
      berulang: serializer.fromJson<bool>(json['berulang']),
      statusAmbang: serializer.fromJson<String>(json['statusAmbang']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
      deletedAt: serializer.fromJson<String?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'categoryId': serializer.toJson<String>(categoryId),
      'plafon': serializer.toJson<double>(plafon),
      'periode': serializer.toJson<String>(periode),
      'berlakuDari': serializer.toJson<String>(berlakuDari),
      'berlakuSampai': serializer.toJson<String>(berlakuSampai),
      'terpakai': serializer.toJson<double>(terpakai),
      'berulang': serializer.toJson<bool>(berulang),
      'statusAmbang': serializer.toJson<String>(statusAmbang),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
      'deletedAt': serializer.toJson<String?>(deletedAt),
    };
  }

  Budget copyWith({
    String? id,
    String? userId,
    String? categoryId,
    double? plafon,
    String? periode,
    String? berlakuDari,
    String? berlakuSampai,
    double? terpakai,
    bool? berulang,
    String? statusAmbang,
    String? createdAt,
    String? updatedAt,
    Value<String?> deletedAt = const Value.absent(),
  }) => Budget(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    categoryId: categoryId ?? this.categoryId,
    plafon: plafon ?? this.plafon,
    periode: periode ?? this.periode,
    berlakuDari: berlakuDari ?? this.berlakuDari,
    berlakuSampai: berlakuSampai ?? this.berlakuSampai,
    terpakai: terpakai ?? this.terpakai,
    berulang: berulang ?? this.berulang,
    statusAmbang: statusAmbang ?? this.statusAmbang,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  Budget copyWithCompanion(BudgetsCompanion data) {
    return Budget(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      plafon: data.plafon.present ? data.plafon.value : this.plafon,
      periode: data.periode.present ? data.periode.value : this.periode,
      berlakuDari: data.berlakuDari.present
          ? data.berlakuDari.value
          : this.berlakuDari,
      berlakuSampai: data.berlakuSampai.present
          ? data.berlakuSampai.value
          : this.berlakuSampai,
      terpakai: data.terpakai.present ? data.terpakai.value : this.terpakai,
      berulang: data.berulang.present ? data.berulang.value : this.berulang,
      statusAmbang: data.statusAmbang.present
          ? data.statusAmbang.value
          : this.statusAmbang,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Budget(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('categoryId: $categoryId, ')
          ..write('plafon: $plafon, ')
          ..write('periode: $periode, ')
          ..write('berlakuDari: $berlakuDari, ')
          ..write('berlakuSampai: $berlakuSampai, ')
          ..write('terpakai: $terpakai, ')
          ..write('berulang: $berulang, ')
          ..write('statusAmbang: $statusAmbang, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    categoryId,
    plafon,
    periode,
    berlakuDari,
    berlakuSampai,
    terpakai,
    berulang,
    statusAmbang,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Budget &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.categoryId == this.categoryId &&
          other.plafon == this.plafon &&
          other.periode == this.periode &&
          other.berlakuDari == this.berlakuDari &&
          other.berlakuSampai == this.berlakuSampai &&
          other.terpakai == this.terpakai &&
          other.berulang == this.berulang &&
          other.statusAmbang == this.statusAmbang &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class BudgetsCompanion extends UpdateCompanion<Budget> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> categoryId;
  final Value<double> plafon;
  final Value<String> periode;
  final Value<String> berlakuDari;
  final Value<String> berlakuSampai;
  final Value<double> terpakai;
  final Value<bool> berulang;
  final Value<String> statusAmbang;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<String?> deletedAt;
  final Value<int> rowid;
  const BudgetsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.plafon = const Value.absent(),
    this.periode = const Value.absent(),
    this.berlakuDari = const Value.absent(),
    this.berlakuSampai = const Value.absent(),
    this.terpakai = const Value.absent(),
    this.berulang = const Value.absent(),
    this.statusAmbang = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BudgetsCompanion.insert({
    required String id,
    required String userId,
    required String categoryId,
    required double plafon,
    required String periode,
    required String berlakuDari,
    required String berlakuSampai,
    this.terpakai = const Value.absent(),
    this.berulang = const Value.absent(),
    this.statusAmbang = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       categoryId = Value(categoryId),
       plafon = Value(plafon),
       periode = Value(periode),
       berlakuDari = Value(berlakuDari),
       berlakuSampai = Value(berlakuSampai),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Budget> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? categoryId,
    Expression<double>? plafon,
    Expression<String>? periode,
    Expression<String>? berlakuDari,
    Expression<String>? berlakuSampai,
    Expression<double>? terpakai,
    Expression<bool>? berulang,
    Expression<String>? statusAmbang,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<String>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (categoryId != null) 'category_id': categoryId,
      if (plafon != null) 'plafon': plafon,
      if (periode != null) 'periode': periode,
      if (berlakuDari != null) 'berlaku_dari': berlakuDari,
      if (berlakuSampai != null) 'berlaku_sampai': berlakuSampai,
      if (terpakai != null) 'terpakai': terpakai,
      if (berulang != null) 'berulang': berulang,
      if (statusAmbang != null) 'status_ambang': statusAmbang,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BudgetsCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? categoryId,
    Value<double>? plafon,
    Value<String>? periode,
    Value<String>? berlakuDari,
    Value<String>? berlakuSampai,
    Value<double>? terpakai,
    Value<bool>? berulang,
    Value<String>? statusAmbang,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<String?>? deletedAt,
    Value<int>? rowid,
  }) {
    return BudgetsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      categoryId: categoryId ?? this.categoryId,
      plafon: plafon ?? this.plafon,
      periode: periode ?? this.periode,
      berlakuDari: berlakuDari ?? this.berlakuDari,
      berlakuSampai: berlakuSampai ?? this.berlakuSampai,
      terpakai: terpakai ?? this.terpakai,
      berulang: berulang ?? this.berulang,
      statusAmbang: statusAmbang ?? this.statusAmbang,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (plafon.present) {
      map['plafon'] = Variable<double>(plafon.value);
    }
    if (periode.present) {
      map['periode'] = Variable<String>(periode.value);
    }
    if (berlakuDari.present) {
      map['berlaku_dari'] = Variable<String>(berlakuDari.value);
    }
    if (berlakuSampai.present) {
      map['berlaku_sampai'] = Variable<String>(berlakuSampai.value);
    }
    if (terpakai.present) {
      map['terpakai'] = Variable<double>(terpakai.value);
    }
    if (berulang.present) {
      map['berulang'] = Variable<bool>(berulang.value);
    }
    if (statusAmbang.present) {
      map['status_ambang'] = Variable<String>(statusAmbang.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BudgetsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('categoryId: $categoryId, ')
          ..write('plafon: $plafon, ')
          ..write('periode: $periode, ')
          ..write('berlakuDari: $berlakuDari, ')
          ..write('berlakuSampai: $berlakuSampai, ')
          ..write('terpakai: $terpakai, ')
          ..write('berulang: $berulang, ')
          ..write('statusAmbang: $statusAmbang, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TransactionsTable extends Transactions
    with TableInfo<$TransactionsTable, Transaction> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransactionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id)',
    ),
  );
  static const VerificationMeta _walletIdMeta = const VerificationMeta(
    'walletId',
  );
  @override
  late final GeneratedColumn<String> walletId = GeneratedColumn<String>(
    'wallet_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES wallets (id)',
    ),
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
    'category_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES categories (id)',
    ),
  );
  static const VerificationMeta _tipeMeta = const VerificationMeta('tipe');
  @override
  late final GeneratedColumn<String> tipe = GeneratedColumn<String>(
    'tipe',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 20),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nominalMeta = const VerificationMeta(
    'nominal',
  );
  @override
  late final GeneratedColumn<double> nominal = GeneratedColumn<double>(
    'nominal',
    aliasedName,
    false,
    check: () => const CustomExpression<bool>('nominal > 0'),
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tanggalMeta = const VerificationMeta(
    'tanggal',
  );
  @override
  late final GeneratedColumn<String> tanggal = GeneratedColumn<String>(
    'tanggal',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _catatanMeta = const VerificationMeta(
    'catatan',
  );
  @override
  late final GeneratedColumn<String> catatan = GeneratedColumn<String>(
    'catatan',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 255),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lampiranMeta = const VerificationMeta(
    'lampiran',
  );
  @override
  late final GeneratedColumn<String> lampiran = GeneratedColumn<String>(
    'lampiran',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 255),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idPasanganMeta = const VerificationMeta(
    'idPasangan',
  );
  @override
  late final GeneratedColumn<String> idPasangan = GeneratedColumn<String>(
    'id_pasangan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _anggaranIdMeta = const VerificationMeta(
    'anggaranId',
  );
  @override
  late final GeneratedColumn<String> anggaranId = GeneratedColumn<String>(
    'anggaran_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES budgets (id)',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    walletId,
    categoryId,
    tipe,
    nominal,
    tanggal,
    catatan,
    lampiran,
    idPasangan,
    anggaranId,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transactions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Transaction> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('wallet_id')) {
      context.handle(
        _walletIdMeta,
        walletId.isAcceptableOrUnknown(data['wallet_id']!, _walletIdMeta),
      );
    } else if (isInserting) {
      context.missing(_walletIdMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    }
    if (data.containsKey('tipe')) {
      context.handle(
        _tipeMeta,
        tipe.isAcceptableOrUnknown(data['tipe']!, _tipeMeta),
      );
    } else if (isInserting) {
      context.missing(_tipeMeta);
    }
    if (data.containsKey('nominal')) {
      context.handle(
        _nominalMeta,
        nominal.isAcceptableOrUnknown(data['nominal']!, _nominalMeta),
      );
    } else if (isInserting) {
      context.missing(_nominalMeta);
    }
    if (data.containsKey('tanggal')) {
      context.handle(
        _tanggalMeta,
        tanggal.isAcceptableOrUnknown(data['tanggal']!, _tanggalMeta),
      );
    } else if (isInserting) {
      context.missing(_tanggalMeta);
    }
    if (data.containsKey('catatan')) {
      context.handle(
        _catatanMeta,
        catatan.isAcceptableOrUnknown(data['catatan']!, _catatanMeta),
      );
    }
    if (data.containsKey('lampiran')) {
      context.handle(
        _lampiranMeta,
        lampiran.isAcceptableOrUnknown(data['lampiran']!, _lampiranMeta),
      );
    }
    if (data.containsKey('id_pasangan')) {
      context.handle(
        _idPasanganMeta,
        idPasangan.isAcceptableOrUnknown(data['id_pasangan']!, _idPasanganMeta),
      );
    }
    if (data.containsKey('anggaran_id')) {
      context.handle(
        _anggaranIdMeta,
        anggaranId.isAcceptableOrUnknown(data['anggaran_id']!, _anggaranIdMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Transaction map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Transaction(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      walletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}wallet_id'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_id'],
      ),
      tipe: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipe'],
      )!,
      nominal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}nominal'],
      )!,
      tanggal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tanggal'],
      )!,
      catatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catatan'],
      ),
      lampiran: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lampiran'],
      ),
      idPasangan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_pasangan'],
      ),
      anggaranId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}anggaran_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $TransactionsTable createAlias(String alias) {
    return $TransactionsTable(attachedDatabase, alias);
  }
}

class Transaction extends DataClass implements Insertable<Transaction> {
  final String id;
  final String userId;
  final String walletId;
  final String? categoryId;
  final String tipe;
  final double nominal;
  final String tanggal;
  final String? catatan;
  final String? lampiran;
  final String? idPasangan;
  final String? anggaranId;
  final String createdAt;
  final String updatedAt;
  final String? deletedAt;
  const Transaction({
    required this.id,
    required this.userId,
    required this.walletId,
    this.categoryId,
    required this.tipe,
    required this.nominal,
    required this.tanggal,
    this.catatan,
    this.lampiran,
    this.idPasangan,
    this.anggaranId,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['wallet_id'] = Variable<String>(walletId);
    if (!nullToAbsent || categoryId != null) {
      map['category_id'] = Variable<String>(categoryId);
    }
    map['tipe'] = Variable<String>(tipe);
    map['nominal'] = Variable<double>(nominal);
    map['tanggal'] = Variable<String>(tanggal);
    if (!nullToAbsent || catatan != null) {
      map['catatan'] = Variable<String>(catatan);
    }
    if (!nullToAbsent || lampiran != null) {
      map['lampiran'] = Variable<String>(lampiran);
    }
    if (!nullToAbsent || idPasangan != null) {
      map['id_pasangan'] = Variable<String>(idPasangan);
    }
    if (!nullToAbsent || anggaranId != null) {
      map['anggaran_id'] = Variable<String>(anggaranId);
    }
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<String>(deletedAt);
    }
    return map;
  }

  TransactionsCompanion toCompanion(bool nullToAbsent) {
    return TransactionsCompanion(
      id: Value(id),
      userId: Value(userId),
      walletId: Value(walletId),
      categoryId: categoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(categoryId),
      tipe: Value(tipe),
      nominal: Value(nominal),
      tanggal: Value(tanggal),
      catatan: catatan == null && nullToAbsent
          ? const Value.absent()
          : Value(catatan),
      lampiran: lampiran == null && nullToAbsent
          ? const Value.absent()
          : Value(lampiran),
      idPasangan: idPasangan == null && nullToAbsent
          ? const Value.absent()
          : Value(idPasangan),
      anggaranId: anggaranId == null && nullToAbsent
          ? const Value.absent()
          : Value(anggaranId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory Transaction.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Transaction(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      walletId: serializer.fromJson<String>(json['walletId']),
      categoryId: serializer.fromJson<String?>(json['categoryId']),
      tipe: serializer.fromJson<String>(json['tipe']),
      nominal: serializer.fromJson<double>(json['nominal']),
      tanggal: serializer.fromJson<String>(json['tanggal']),
      catatan: serializer.fromJson<String?>(json['catatan']),
      lampiran: serializer.fromJson<String?>(json['lampiran']),
      idPasangan: serializer.fromJson<String?>(json['idPasangan']),
      anggaranId: serializer.fromJson<String?>(json['anggaranId']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
      deletedAt: serializer.fromJson<String?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'walletId': serializer.toJson<String>(walletId),
      'categoryId': serializer.toJson<String?>(categoryId),
      'tipe': serializer.toJson<String>(tipe),
      'nominal': serializer.toJson<double>(nominal),
      'tanggal': serializer.toJson<String>(tanggal),
      'catatan': serializer.toJson<String?>(catatan),
      'lampiran': serializer.toJson<String?>(lampiran),
      'idPasangan': serializer.toJson<String?>(idPasangan),
      'anggaranId': serializer.toJson<String?>(anggaranId),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
      'deletedAt': serializer.toJson<String?>(deletedAt),
    };
  }

  Transaction copyWith({
    String? id,
    String? userId,
    String? walletId,
    Value<String?> categoryId = const Value.absent(),
    String? tipe,
    double? nominal,
    String? tanggal,
    Value<String?> catatan = const Value.absent(),
    Value<String?> lampiran = const Value.absent(),
    Value<String?> idPasangan = const Value.absent(),
    Value<String?> anggaranId = const Value.absent(),
    String? createdAt,
    String? updatedAt,
    Value<String?> deletedAt = const Value.absent(),
  }) => Transaction(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    walletId: walletId ?? this.walletId,
    categoryId: categoryId.present ? categoryId.value : this.categoryId,
    tipe: tipe ?? this.tipe,
    nominal: nominal ?? this.nominal,
    tanggal: tanggal ?? this.tanggal,
    catatan: catatan.present ? catatan.value : this.catatan,
    lampiran: lampiran.present ? lampiran.value : this.lampiran,
    idPasangan: idPasangan.present ? idPasangan.value : this.idPasangan,
    anggaranId: anggaranId.present ? anggaranId.value : this.anggaranId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  Transaction copyWithCompanion(TransactionsCompanion data) {
    return Transaction(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      walletId: data.walletId.present ? data.walletId.value : this.walletId,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      tipe: data.tipe.present ? data.tipe.value : this.tipe,
      nominal: data.nominal.present ? data.nominal.value : this.nominal,
      tanggal: data.tanggal.present ? data.tanggal.value : this.tanggal,
      catatan: data.catatan.present ? data.catatan.value : this.catatan,
      lampiran: data.lampiran.present ? data.lampiran.value : this.lampiran,
      idPasangan: data.idPasangan.present
          ? data.idPasangan.value
          : this.idPasangan,
      anggaranId: data.anggaranId.present
          ? data.anggaranId.value
          : this.anggaranId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Transaction(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('walletId: $walletId, ')
          ..write('categoryId: $categoryId, ')
          ..write('tipe: $tipe, ')
          ..write('nominal: $nominal, ')
          ..write('tanggal: $tanggal, ')
          ..write('catatan: $catatan, ')
          ..write('lampiran: $lampiran, ')
          ..write('idPasangan: $idPasangan, ')
          ..write('anggaranId: $anggaranId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    walletId,
    categoryId,
    tipe,
    nominal,
    tanggal,
    catatan,
    lampiran,
    idPasangan,
    anggaranId,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Transaction &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.walletId == this.walletId &&
          other.categoryId == this.categoryId &&
          other.tipe == this.tipe &&
          other.nominal == this.nominal &&
          other.tanggal == this.tanggal &&
          other.catatan == this.catatan &&
          other.lampiran == this.lampiran &&
          other.idPasangan == this.idPasangan &&
          other.anggaranId == this.anggaranId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class TransactionsCompanion extends UpdateCompanion<Transaction> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> walletId;
  final Value<String?> categoryId;
  final Value<String> tipe;
  final Value<double> nominal;
  final Value<String> tanggal;
  final Value<String?> catatan;
  final Value<String?> lampiran;
  final Value<String?> idPasangan;
  final Value<String?> anggaranId;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<String?> deletedAt;
  final Value<int> rowid;
  const TransactionsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.walletId = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.tipe = const Value.absent(),
    this.nominal = const Value.absent(),
    this.tanggal = const Value.absent(),
    this.catatan = const Value.absent(),
    this.lampiran = const Value.absent(),
    this.idPasangan = const Value.absent(),
    this.anggaranId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TransactionsCompanion.insert({
    required String id,
    required String userId,
    required String walletId,
    this.categoryId = const Value.absent(),
    required String tipe,
    required double nominal,
    required String tanggal,
    this.catatan = const Value.absent(),
    this.lampiran = const Value.absent(),
    this.idPasangan = const Value.absent(),
    this.anggaranId = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       walletId = Value(walletId),
       tipe = Value(tipe),
       nominal = Value(nominal),
       tanggal = Value(tanggal),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Transaction> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? walletId,
    Expression<String>? categoryId,
    Expression<String>? tipe,
    Expression<double>? nominal,
    Expression<String>? tanggal,
    Expression<String>? catatan,
    Expression<String>? lampiran,
    Expression<String>? idPasangan,
    Expression<String>? anggaranId,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<String>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (walletId != null) 'wallet_id': walletId,
      if (categoryId != null) 'category_id': categoryId,
      if (tipe != null) 'tipe': tipe,
      if (nominal != null) 'nominal': nominal,
      if (tanggal != null) 'tanggal': tanggal,
      if (catatan != null) 'catatan': catatan,
      if (lampiran != null) 'lampiran': lampiran,
      if (idPasangan != null) 'id_pasangan': idPasangan,
      if (anggaranId != null) 'anggaran_id': anggaranId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TransactionsCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? walletId,
    Value<String?>? categoryId,
    Value<String>? tipe,
    Value<double>? nominal,
    Value<String>? tanggal,
    Value<String?>? catatan,
    Value<String?>? lampiran,
    Value<String?>? idPasangan,
    Value<String?>? anggaranId,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<String?>? deletedAt,
    Value<int>? rowid,
  }) {
    return TransactionsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      walletId: walletId ?? this.walletId,
      categoryId: categoryId ?? this.categoryId,
      tipe: tipe ?? this.tipe,
      nominal: nominal ?? this.nominal,
      tanggal: tanggal ?? this.tanggal,
      catatan: catatan ?? this.catatan,
      lampiran: lampiran ?? this.lampiran,
      idPasangan: idPasangan ?? this.idPasangan,
      anggaranId: anggaranId ?? this.anggaranId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (walletId.present) {
      map['wallet_id'] = Variable<String>(walletId.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (tipe.present) {
      map['tipe'] = Variable<String>(tipe.value);
    }
    if (nominal.present) {
      map['nominal'] = Variable<double>(nominal.value);
    }
    if (tanggal.present) {
      map['tanggal'] = Variable<String>(tanggal.value);
    }
    if (catatan.present) {
      map['catatan'] = Variable<String>(catatan.value);
    }
    if (lampiran.present) {
      map['lampiran'] = Variable<String>(lampiran.value);
    }
    if (idPasangan.present) {
      map['id_pasangan'] = Variable<String>(idPasangan.value);
    }
    if (anggaranId.present) {
      map['anggaran_id'] = Variable<String>(anggaranId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransactionsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('walletId: $walletId, ')
          ..write('categoryId: $categoryId, ')
          ..write('tipe: $tipe, ')
          ..write('nominal: $nominal, ')
          ..write('tanggal: $tanggal, ')
          ..write('catatan: $catatan, ')
          ..write('lampiran: $lampiran, ')
          ..write('idPasangan: $idPasangan, ')
          ..write('anggaranId: $anggaranId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SchedulesTable extends Schedules
    with TableInfo<$SchedulesTable, Schedule> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SchedulesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id)',
    ),
  );
  static const VerificationMeta _judulMeta = const VerificationMeta('judul');
  @override
  late final GeneratedColumn<String> judul = GeneratedColumn<String>(
    'judul',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kategoriJadwalMeta = const VerificationMeta(
    'kategoriJadwal',
  );
  @override
  late final GeneratedColumn<String> kategoriJadwal = GeneratedColumn<String>(
    'kategori_jadwal',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 20),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pribadi'),
  );
  static const VerificationMeta _mulaiMeta = const VerificationMeta('mulai');
  @override
  late final GeneratedColumn<String> mulai = GeneratedColumn<String>(
    'mulai',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _selesaiMeta = const VerificationMeta(
    'selesai',
  );
  @override
  late final GeneratedColumn<String> selesai = GeneratedColumn<String>(
    'selesai',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durasiMenitMeta = const VerificationMeta(
    'durasiMenit',
  );
  @override
  late final GeneratedColumn<int> durasiMenit = GeneratedColumn<int>(
    'durasi_menit',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(60),
  );
  static const VerificationMeta _lokasiMeta = const VerificationMeta('lokasi');
  @override
  late final GeneratedColumn<String> lokasi = GeneratedColumn<String>(
    'lokasi',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 120),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _catatanMeta = const VerificationMeta(
    'catatan',
  );
  @override
  late final GeneratedColumn<String> catatan = GeneratedColumn<String>(
    'catatan',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 255),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _prioritasMeta = const VerificationMeta(
    'prioritas',
  );
  @override
  late final GeneratedColumn<String> prioritas = GeneratedColumn<String>(
    'prioritas',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 12),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('sedang'),
  );
  static const VerificationMeta _polaUlangMeta = const VerificationMeta(
    'polaUlang',
  );
  @override
  late final GeneratedColumn<String> polaUlang = GeneratedColumn<String>(
    'pola_ulang',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 20),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('sekali'),
  );
  static const VerificationMeta _hariUlangMeta = const VerificationMeta(
    'hariUlang',
  );
  @override
  late final GeneratedColumn<String> hariUlang = GeneratedColumn<String>(
    'hari_ulang',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 32),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sampaiTanggalMeta = const VerificationMeta(
    'sampaiTanggal',
  );
  @override
  late final GeneratedColumn<String> sampaiTanggal = GeneratedColumn<String>(
    'sampai_tanggal',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pengingatMenitMeta = const VerificationMeta(
    'pengingatMenit',
  );
  @override
  late final GeneratedColumn<int> pengingatMenit = GeneratedColumn<int>(
    'pengingat_menit',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(15),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 16),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('aktif'),
  );
  static const VerificationMeta _idRangkaianMeta = const VerificationMeta(
    'idRangkaian',
  );
  @override
  late final GeneratedColumn<String> idRangkaian = GeneratedColumn<String>(
    'id_rangkaian',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    judul,
    kategoriJadwal,
    mulai,
    selesai,
    durasiMenit,
    lokasi,
    catatan,
    prioritas,
    polaUlang,
    hariUlang,
    sampaiTanggal,
    pengingatMenit,
    status,
    idRangkaian,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'schedules';
  @override
  VerificationContext validateIntegrity(
    Insertable<Schedule> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('judul')) {
      context.handle(
        _judulMeta,
        judul.isAcceptableOrUnknown(data['judul']!, _judulMeta),
      );
    } else if (isInserting) {
      context.missing(_judulMeta);
    }
    if (data.containsKey('kategori_jadwal')) {
      context.handle(
        _kategoriJadwalMeta,
        kategoriJadwal.isAcceptableOrUnknown(
          data['kategori_jadwal']!,
          _kategoriJadwalMeta,
        ),
      );
    }
    if (data.containsKey('mulai')) {
      context.handle(
        _mulaiMeta,
        mulai.isAcceptableOrUnknown(data['mulai']!, _mulaiMeta),
      );
    } else if (isInserting) {
      context.missing(_mulaiMeta);
    }
    if (data.containsKey('selesai')) {
      context.handle(
        _selesaiMeta,
        selesai.isAcceptableOrUnknown(data['selesai']!, _selesaiMeta),
      );
    } else if (isInserting) {
      context.missing(_selesaiMeta);
    }
    if (data.containsKey('durasi_menit')) {
      context.handle(
        _durasiMenitMeta,
        durasiMenit.isAcceptableOrUnknown(
          data['durasi_menit']!,
          _durasiMenitMeta,
        ),
      );
    }
    if (data.containsKey('lokasi')) {
      context.handle(
        _lokasiMeta,
        lokasi.isAcceptableOrUnknown(data['lokasi']!, _lokasiMeta),
      );
    }
    if (data.containsKey('catatan')) {
      context.handle(
        _catatanMeta,
        catatan.isAcceptableOrUnknown(data['catatan']!, _catatanMeta),
      );
    }
    if (data.containsKey('prioritas')) {
      context.handle(
        _prioritasMeta,
        prioritas.isAcceptableOrUnknown(data['prioritas']!, _prioritasMeta),
      );
    }
    if (data.containsKey('pola_ulang')) {
      context.handle(
        _polaUlangMeta,
        polaUlang.isAcceptableOrUnknown(data['pola_ulang']!, _polaUlangMeta),
      );
    }
    if (data.containsKey('hari_ulang')) {
      context.handle(
        _hariUlangMeta,
        hariUlang.isAcceptableOrUnknown(data['hari_ulang']!, _hariUlangMeta),
      );
    }
    if (data.containsKey('sampai_tanggal')) {
      context.handle(
        _sampaiTanggalMeta,
        sampaiTanggal.isAcceptableOrUnknown(
          data['sampai_tanggal']!,
          _sampaiTanggalMeta,
        ),
      );
    }
    if (data.containsKey('pengingat_menit')) {
      context.handle(
        _pengingatMenitMeta,
        pengingatMenit.isAcceptableOrUnknown(
          data['pengingat_menit']!,
          _pengingatMenitMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('id_rangkaian')) {
      context.handle(
        _idRangkaianMeta,
        idRangkaian.isAcceptableOrUnknown(
          data['id_rangkaian']!,
          _idRangkaianMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Schedule map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Schedule(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      judul: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}judul'],
      )!,
      kategoriJadwal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kategori_jadwal'],
      )!,
      mulai: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mulai'],
      )!,
      selesai: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}selesai'],
      )!,
      durasiMenit: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}durasi_menit'],
      )!,
      lokasi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lokasi'],
      ),
      catatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catatan'],
      ),
      prioritas: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prioritas'],
      )!,
      polaUlang: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pola_ulang'],
      )!,
      hariUlang: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hari_ulang'],
      ),
      sampaiTanggal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sampai_tanggal'],
      ),
      pengingatMenit: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pengingat_menit'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      idRangkaian: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_rangkaian'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $SchedulesTable createAlias(String alias) {
    return $SchedulesTable(attachedDatabase, alias);
  }
}

class Schedule extends DataClass implements Insertable<Schedule> {
  final String id;
  final String userId;
  final String judul;
  final String kategoriJadwal;
  final String mulai;
  final String selesai;
  final int durasiMenit;
  final String? lokasi;
  final String? catatan;
  final String prioritas;
  final String polaUlang;
  final String? hariUlang;
  final String? sampaiTanggal;
  final int pengingatMenit;
  final String status;
  final String? idRangkaian;
  final String createdAt;
  final String updatedAt;
  final String? deletedAt;
  const Schedule({
    required this.id,
    required this.userId,
    required this.judul,
    required this.kategoriJadwal,
    required this.mulai,
    required this.selesai,
    required this.durasiMenit,
    this.lokasi,
    this.catatan,
    required this.prioritas,
    required this.polaUlang,
    this.hariUlang,
    this.sampaiTanggal,
    required this.pengingatMenit,
    required this.status,
    this.idRangkaian,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['judul'] = Variable<String>(judul);
    map['kategori_jadwal'] = Variable<String>(kategoriJadwal);
    map['mulai'] = Variable<String>(mulai);
    map['selesai'] = Variable<String>(selesai);
    map['durasi_menit'] = Variable<int>(durasiMenit);
    if (!nullToAbsent || lokasi != null) {
      map['lokasi'] = Variable<String>(lokasi);
    }
    if (!nullToAbsent || catatan != null) {
      map['catatan'] = Variable<String>(catatan);
    }
    map['prioritas'] = Variable<String>(prioritas);
    map['pola_ulang'] = Variable<String>(polaUlang);
    if (!nullToAbsent || hariUlang != null) {
      map['hari_ulang'] = Variable<String>(hariUlang);
    }
    if (!nullToAbsent || sampaiTanggal != null) {
      map['sampai_tanggal'] = Variable<String>(sampaiTanggal);
    }
    map['pengingat_menit'] = Variable<int>(pengingatMenit);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || idRangkaian != null) {
      map['id_rangkaian'] = Variable<String>(idRangkaian);
    }
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<String>(deletedAt);
    }
    return map;
  }

  SchedulesCompanion toCompanion(bool nullToAbsent) {
    return SchedulesCompanion(
      id: Value(id),
      userId: Value(userId),
      judul: Value(judul),
      kategoriJadwal: Value(kategoriJadwal),
      mulai: Value(mulai),
      selesai: Value(selesai),
      durasiMenit: Value(durasiMenit),
      lokasi: lokasi == null && nullToAbsent
          ? const Value.absent()
          : Value(lokasi),
      catatan: catatan == null && nullToAbsent
          ? const Value.absent()
          : Value(catatan),
      prioritas: Value(prioritas),
      polaUlang: Value(polaUlang),
      hariUlang: hariUlang == null && nullToAbsent
          ? const Value.absent()
          : Value(hariUlang),
      sampaiTanggal: sampaiTanggal == null && nullToAbsent
          ? const Value.absent()
          : Value(sampaiTanggal),
      pengingatMenit: Value(pengingatMenit),
      status: Value(status),
      idRangkaian: idRangkaian == null && nullToAbsent
          ? const Value.absent()
          : Value(idRangkaian),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory Schedule.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Schedule(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      judul: serializer.fromJson<String>(json['judul']),
      kategoriJadwal: serializer.fromJson<String>(json['kategoriJadwal']),
      mulai: serializer.fromJson<String>(json['mulai']),
      selesai: serializer.fromJson<String>(json['selesai']),
      durasiMenit: serializer.fromJson<int>(json['durasiMenit']),
      lokasi: serializer.fromJson<String?>(json['lokasi']),
      catatan: serializer.fromJson<String?>(json['catatan']),
      prioritas: serializer.fromJson<String>(json['prioritas']),
      polaUlang: serializer.fromJson<String>(json['polaUlang']),
      hariUlang: serializer.fromJson<String?>(json['hariUlang']),
      sampaiTanggal: serializer.fromJson<String?>(json['sampaiTanggal']),
      pengingatMenit: serializer.fromJson<int>(json['pengingatMenit']),
      status: serializer.fromJson<String>(json['status']),
      idRangkaian: serializer.fromJson<String?>(json['idRangkaian']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
      deletedAt: serializer.fromJson<String?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'judul': serializer.toJson<String>(judul),
      'kategoriJadwal': serializer.toJson<String>(kategoriJadwal),
      'mulai': serializer.toJson<String>(mulai),
      'selesai': serializer.toJson<String>(selesai),
      'durasiMenit': serializer.toJson<int>(durasiMenit),
      'lokasi': serializer.toJson<String?>(lokasi),
      'catatan': serializer.toJson<String?>(catatan),
      'prioritas': serializer.toJson<String>(prioritas),
      'polaUlang': serializer.toJson<String>(polaUlang),
      'hariUlang': serializer.toJson<String?>(hariUlang),
      'sampaiTanggal': serializer.toJson<String?>(sampaiTanggal),
      'pengingatMenit': serializer.toJson<int>(pengingatMenit),
      'status': serializer.toJson<String>(status),
      'idRangkaian': serializer.toJson<String?>(idRangkaian),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
      'deletedAt': serializer.toJson<String?>(deletedAt),
    };
  }

  Schedule copyWith({
    String? id,
    String? userId,
    String? judul,
    String? kategoriJadwal,
    String? mulai,
    String? selesai,
    int? durasiMenit,
    Value<String?> lokasi = const Value.absent(),
    Value<String?> catatan = const Value.absent(),
    String? prioritas,
    String? polaUlang,
    Value<String?> hariUlang = const Value.absent(),
    Value<String?> sampaiTanggal = const Value.absent(),
    int? pengingatMenit,
    String? status,
    Value<String?> idRangkaian = const Value.absent(),
    String? createdAt,
    String? updatedAt,
    Value<String?> deletedAt = const Value.absent(),
  }) => Schedule(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    judul: judul ?? this.judul,
    kategoriJadwal: kategoriJadwal ?? this.kategoriJadwal,
    mulai: mulai ?? this.mulai,
    selesai: selesai ?? this.selesai,
    durasiMenit: durasiMenit ?? this.durasiMenit,
    lokasi: lokasi.present ? lokasi.value : this.lokasi,
    catatan: catatan.present ? catatan.value : this.catatan,
    prioritas: prioritas ?? this.prioritas,
    polaUlang: polaUlang ?? this.polaUlang,
    hariUlang: hariUlang.present ? hariUlang.value : this.hariUlang,
    sampaiTanggal: sampaiTanggal.present
        ? sampaiTanggal.value
        : this.sampaiTanggal,
    pengingatMenit: pengingatMenit ?? this.pengingatMenit,
    status: status ?? this.status,
    idRangkaian: idRangkaian.present ? idRangkaian.value : this.idRangkaian,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  Schedule copyWithCompanion(SchedulesCompanion data) {
    return Schedule(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      judul: data.judul.present ? data.judul.value : this.judul,
      kategoriJadwal: data.kategoriJadwal.present
          ? data.kategoriJadwal.value
          : this.kategoriJadwal,
      mulai: data.mulai.present ? data.mulai.value : this.mulai,
      selesai: data.selesai.present ? data.selesai.value : this.selesai,
      durasiMenit: data.durasiMenit.present
          ? data.durasiMenit.value
          : this.durasiMenit,
      lokasi: data.lokasi.present ? data.lokasi.value : this.lokasi,
      catatan: data.catatan.present ? data.catatan.value : this.catatan,
      prioritas: data.prioritas.present ? data.prioritas.value : this.prioritas,
      polaUlang: data.polaUlang.present ? data.polaUlang.value : this.polaUlang,
      hariUlang: data.hariUlang.present ? data.hariUlang.value : this.hariUlang,
      sampaiTanggal: data.sampaiTanggal.present
          ? data.sampaiTanggal.value
          : this.sampaiTanggal,
      pengingatMenit: data.pengingatMenit.present
          ? data.pengingatMenit.value
          : this.pengingatMenit,
      status: data.status.present ? data.status.value : this.status,
      idRangkaian: data.idRangkaian.present
          ? data.idRangkaian.value
          : this.idRangkaian,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Schedule(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('judul: $judul, ')
          ..write('kategoriJadwal: $kategoriJadwal, ')
          ..write('mulai: $mulai, ')
          ..write('selesai: $selesai, ')
          ..write('durasiMenit: $durasiMenit, ')
          ..write('lokasi: $lokasi, ')
          ..write('catatan: $catatan, ')
          ..write('prioritas: $prioritas, ')
          ..write('polaUlang: $polaUlang, ')
          ..write('hariUlang: $hariUlang, ')
          ..write('sampaiTanggal: $sampaiTanggal, ')
          ..write('pengingatMenit: $pengingatMenit, ')
          ..write('status: $status, ')
          ..write('idRangkaian: $idRangkaian, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    judul,
    kategoriJadwal,
    mulai,
    selesai,
    durasiMenit,
    lokasi,
    catatan,
    prioritas,
    polaUlang,
    hariUlang,
    sampaiTanggal,
    pengingatMenit,
    status,
    idRangkaian,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Schedule &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.judul == this.judul &&
          other.kategoriJadwal == this.kategoriJadwal &&
          other.mulai == this.mulai &&
          other.selesai == this.selesai &&
          other.durasiMenit == this.durasiMenit &&
          other.lokasi == this.lokasi &&
          other.catatan == this.catatan &&
          other.prioritas == this.prioritas &&
          other.polaUlang == this.polaUlang &&
          other.hariUlang == this.hariUlang &&
          other.sampaiTanggal == this.sampaiTanggal &&
          other.pengingatMenit == this.pengingatMenit &&
          other.status == this.status &&
          other.idRangkaian == this.idRangkaian &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class SchedulesCompanion extends UpdateCompanion<Schedule> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> judul;
  final Value<String> kategoriJadwal;
  final Value<String> mulai;
  final Value<String> selesai;
  final Value<int> durasiMenit;
  final Value<String?> lokasi;
  final Value<String?> catatan;
  final Value<String> prioritas;
  final Value<String> polaUlang;
  final Value<String?> hariUlang;
  final Value<String?> sampaiTanggal;
  final Value<int> pengingatMenit;
  final Value<String> status;
  final Value<String?> idRangkaian;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<String?> deletedAt;
  final Value<int> rowid;
  const SchedulesCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.judul = const Value.absent(),
    this.kategoriJadwal = const Value.absent(),
    this.mulai = const Value.absent(),
    this.selesai = const Value.absent(),
    this.durasiMenit = const Value.absent(),
    this.lokasi = const Value.absent(),
    this.catatan = const Value.absent(),
    this.prioritas = const Value.absent(),
    this.polaUlang = const Value.absent(),
    this.hariUlang = const Value.absent(),
    this.sampaiTanggal = const Value.absent(),
    this.pengingatMenit = const Value.absent(),
    this.status = const Value.absent(),
    this.idRangkaian = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SchedulesCompanion.insert({
    required String id,
    required String userId,
    required String judul,
    this.kategoriJadwal = const Value.absent(),
    required String mulai,
    required String selesai,
    this.durasiMenit = const Value.absent(),
    this.lokasi = const Value.absent(),
    this.catatan = const Value.absent(),
    this.prioritas = const Value.absent(),
    this.polaUlang = const Value.absent(),
    this.hariUlang = const Value.absent(),
    this.sampaiTanggal = const Value.absent(),
    this.pengingatMenit = const Value.absent(),
    this.status = const Value.absent(),
    this.idRangkaian = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       judul = Value(judul),
       mulai = Value(mulai),
       selesai = Value(selesai),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Schedule> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? judul,
    Expression<String>? kategoriJadwal,
    Expression<String>? mulai,
    Expression<String>? selesai,
    Expression<int>? durasiMenit,
    Expression<String>? lokasi,
    Expression<String>? catatan,
    Expression<String>? prioritas,
    Expression<String>? polaUlang,
    Expression<String>? hariUlang,
    Expression<String>? sampaiTanggal,
    Expression<int>? pengingatMenit,
    Expression<String>? status,
    Expression<String>? idRangkaian,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<String>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (judul != null) 'judul': judul,
      if (kategoriJadwal != null) 'kategori_jadwal': kategoriJadwal,
      if (mulai != null) 'mulai': mulai,
      if (selesai != null) 'selesai': selesai,
      if (durasiMenit != null) 'durasi_menit': durasiMenit,
      if (lokasi != null) 'lokasi': lokasi,
      if (catatan != null) 'catatan': catatan,
      if (prioritas != null) 'prioritas': prioritas,
      if (polaUlang != null) 'pola_ulang': polaUlang,
      if (hariUlang != null) 'hari_ulang': hariUlang,
      if (sampaiTanggal != null) 'sampai_tanggal': sampaiTanggal,
      if (pengingatMenit != null) 'pengingat_menit': pengingatMenit,
      if (status != null) 'status': status,
      if (idRangkaian != null) 'id_rangkaian': idRangkaian,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SchedulesCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? judul,
    Value<String>? kategoriJadwal,
    Value<String>? mulai,
    Value<String>? selesai,
    Value<int>? durasiMenit,
    Value<String?>? lokasi,
    Value<String?>? catatan,
    Value<String>? prioritas,
    Value<String>? polaUlang,
    Value<String?>? hariUlang,
    Value<String?>? sampaiTanggal,
    Value<int>? pengingatMenit,
    Value<String>? status,
    Value<String?>? idRangkaian,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<String?>? deletedAt,
    Value<int>? rowid,
  }) {
    return SchedulesCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      judul: judul ?? this.judul,
      kategoriJadwal: kategoriJadwal ?? this.kategoriJadwal,
      mulai: mulai ?? this.mulai,
      selesai: selesai ?? this.selesai,
      durasiMenit: durasiMenit ?? this.durasiMenit,
      lokasi: lokasi ?? this.lokasi,
      catatan: catatan ?? this.catatan,
      prioritas: prioritas ?? this.prioritas,
      polaUlang: polaUlang ?? this.polaUlang,
      hariUlang: hariUlang ?? this.hariUlang,
      sampaiTanggal: sampaiTanggal ?? this.sampaiTanggal,
      pengingatMenit: pengingatMenit ?? this.pengingatMenit,
      status: status ?? this.status,
      idRangkaian: idRangkaian ?? this.idRangkaian,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (judul.present) {
      map['judul'] = Variable<String>(judul.value);
    }
    if (kategoriJadwal.present) {
      map['kategori_jadwal'] = Variable<String>(kategoriJadwal.value);
    }
    if (mulai.present) {
      map['mulai'] = Variable<String>(mulai.value);
    }
    if (selesai.present) {
      map['selesai'] = Variable<String>(selesai.value);
    }
    if (durasiMenit.present) {
      map['durasi_menit'] = Variable<int>(durasiMenit.value);
    }
    if (lokasi.present) {
      map['lokasi'] = Variable<String>(lokasi.value);
    }
    if (catatan.present) {
      map['catatan'] = Variable<String>(catatan.value);
    }
    if (prioritas.present) {
      map['prioritas'] = Variable<String>(prioritas.value);
    }
    if (polaUlang.present) {
      map['pola_ulang'] = Variable<String>(polaUlang.value);
    }
    if (hariUlang.present) {
      map['hari_ulang'] = Variable<String>(hariUlang.value);
    }
    if (sampaiTanggal.present) {
      map['sampai_tanggal'] = Variable<String>(sampaiTanggal.value);
    }
    if (pengingatMenit.present) {
      map['pengingat_menit'] = Variable<int>(pengingatMenit.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (idRangkaian.present) {
      map['id_rangkaian'] = Variable<String>(idRangkaian.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SchedulesCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('judul: $judul, ')
          ..write('kategoriJadwal: $kategoriJadwal, ')
          ..write('mulai: $mulai, ')
          ..write('selesai: $selesai, ')
          ..write('durasiMenit: $durasiMenit, ')
          ..write('lokasi: $lokasi, ')
          ..write('catatan: $catatan, ')
          ..write('prioritas: $prioritas, ')
          ..write('polaUlang: $polaUlang, ')
          ..write('hariUlang: $hariUlang, ')
          ..write('sampaiTanggal: $sampaiTanggal, ')
          ..write('pengingatMenit: $pengingatMenit, ')
          ..write('status: $status, ')
          ..write('idRangkaian: $idRangkaian, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GoalsTable extends Goals with TableInfo<$GoalsTable, Goal> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GoalsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id)',
    ),
  );
  static const VerificationMeta _judulMeta = const VerificationMeta('judul');
  @override
  late final GeneratedColumn<String> judul = GeneratedColumn<String>(
    'judul',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deskripsiMeta = const VerificationMeta(
    'deskripsi',
  );
  @override
  late final GeneratedColumn<String> deskripsi = GeneratedColumn<String>(
    'deskripsi',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 500),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _kategoriTargetMeta = const VerificationMeta(
    'kategoriTarget',
  );
  @override
  late final GeneratedColumn<String> kategoriTarget = GeneratedColumn<String>(
    'kategori_target',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 20),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pribadi'),
  );
  static const VerificationMeta _tipeNilaiMeta = const VerificationMeta(
    'tipeNilai',
  );
  @override
  late final GeneratedColumn<String> tipeNilai = GeneratedColumn<String>(
    'tipe_nilai',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 16),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nilaiAwalMeta = const VerificationMeta(
    'nilaiAwal',
  );
  @override
  late final GeneratedColumn<double> nilaiAwal = GeneratedColumn<double>(
    'nilai_awal',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _targetNilaiMeta = const VerificationMeta(
    'targetNilai',
  );
  @override
  late final GeneratedColumn<double> targetNilai = GeneratedColumn<double>(
    'target_nilai',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tercapaiMeta = const VerificationMeta(
    'tercapai',
  );
  @override
  late final GeneratedColumn<double> tercapai = GeneratedColumn<double>(
    'tercapai',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _satuanMeta = const VerificationMeta('satuan');
  @override
  late final GeneratedColumn<String> satuan = GeneratedColumn<String>(
    'satuan',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 32),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _tanggalMulaiMeta = const VerificationMeta(
    'tanggalMulai',
  );
  @override
  late final GeneratedColumn<String> tanggalMulai = GeneratedColumn<String>(
    'tanggal_mulai',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tenggatMeta = const VerificationMeta(
    'tenggat',
  );
  @override
  late final GeneratedColumn<String> tenggat = GeneratedColumn<String>(
    'tenggat',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sumberProgresMeta = const VerificationMeta(
    'sumberProgres',
  );
  @override
  late final GeneratedColumn<String> sumberProgres = GeneratedColumn<String>(
    'sumber_progres',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 16),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('manual'),
  );
  static const VerificationMeta _idReferensiMeta = const VerificationMeta(
    'idReferensi',
  );
  @override
  late final GeneratedColumn<String> idReferensi = GeneratedColumn<String>(
    'id_referensi',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idFieldReferensiMeta = const VerificationMeta(
    'idFieldReferensi',
  );
  @override
  late final GeneratedColumn<String> idFieldReferensi = GeneratedColumn<String>(
    'id_field_referensi',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _milestoneMeta = const VerificationMeta(
    'milestone',
  );
  @override
  late final GeneratedColumn<String> milestone = GeneratedColumn<String>(
    'milestone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _habitDatesMeta = const VerificationMeta(
    'habitDates',
  );
  @override
  late final GeneratedColumn<String> habitDates = GeneratedColumn<String>(
    'habit_dates',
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
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 16),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('aktif'),
  );
  static const VerificationMeta _tanggalSelesaiMeta = const VerificationMeta(
    'tanggalSelesai',
  );
  @override
  late final GeneratedColumn<String> tanggalSelesai = GeneratedColumn<String>(
    'tanggal_selesai',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    judul,
    deskripsi,
    kategoriTarget,
    tipeNilai,
    nilaiAwal,
    targetNilai,
    tercapai,
    satuan,
    tanggalMulai,
    tenggat,
    sumberProgres,
    idReferensi,
    idFieldReferensi,
    milestone,
    habitDates,
    status,
    tanggalSelesai,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'goals';
  @override
  VerificationContext validateIntegrity(
    Insertable<Goal> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('judul')) {
      context.handle(
        _judulMeta,
        judul.isAcceptableOrUnknown(data['judul']!, _judulMeta),
      );
    } else if (isInserting) {
      context.missing(_judulMeta);
    }
    if (data.containsKey('deskripsi')) {
      context.handle(
        _deskripsiMeta,
        deskripsi.isAcceptableOrUnknown(data['deskripsi']!, _deskripsiMeta),
      );
    }
    if (data.containsKey('kategori_target')) {
      context.handle(
        _kategoriTargetMeta,
        kategoriTarget.isAcceptableOrUnknown(
          data['kategori_target']!,
          _kategoriTargetMeta,
        ),
      );
    }
    if (data.containsKey('tipe_nilai')) {
      context.handle(
        _tipeNilaiMeta,
        tipeNilai.isAcceptableOrUnknown(data['tipe_nilai']!, _tipeNilaiMeta),
      );
    } else if (isInserting) {
      context.missing(_tipeNilaiMeta);
    }
    if (data.containsKey('nilai_awal')) {
      context.handle(
        _nilaiAwalMeta,
        nilaiAwal.isAcceptableOrUnknown(data['nilai_awal']!, _nilaiAwalMeta),
      );
    }
    if (data.containsKey('target_nilai')) {
      context.handle(
        _targetNilaiMeta,
        targetNilai.isAcceptableOrUnknown(
          data['target_nilai']!,
          _targetNilaiMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_targetNilaiMeta);
    }
    if (data.containsKey('tercapai')) {
      context.handle(
        _tercapaiMeta,
        tercapai.isAcceptableOrUnknown(data['tercapai']!, _tercapaiMeta),
      );
    }
    if (data.containsKey('satuan')) {
      context.handle(
        _satuanMeta,
        satuan.isAcceptableOrUnknown(data['satuan']!, _satuanMeta),
      );
    }
    if (data.containsKey('tanggal_mulai')) {
      context.handle(
        _tanggalMulaiMeta,
        tanggalMulai.isAcceptableOrUnknown(
          data['tanggal_mulai']!,
          _tanggalMulaiMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tanggalMulaiMeta);
    }
    if (data.containsKey('tenggat')) {
      context.handle(
        _tenggatMeta,
        tenggat.isAcceptableOrUnknown(data['tenggat']!, _tenggatMeta),
      );
    }
    if (data.containsKey('sumber_progres')) {
      context.handle(
        _sumberProgresMeta,
        sumberProgres.isAcceptableOrUnknown(
          data['sumber_progres']!,
          _sumberProgresMeta,
        ),
      );
    }
    if (data.containsKey('id_referensi')) {
      context.handle(
        _idReferensiMeta,
        idReferensi.isAcceptableOrUnknown(
          data['id_referensi']!,
          _idReferensiMeta,
        ),
      );
    }
    if (data.containsKey('id_field_referensi')) {
      context.handle(
        _idFieldReferensiMeta,
        idFieldReferensi.isAcceptableOrUnknown(
          data['id_field_referensi']!,
          _idFieldReferensiMeta,
        ),
      );
    }
    if (data.containsKey('milestone')) {
      context.handle(
        _milestoneMeta,
        milestone.isAcceptableOrUnknown(data['milestone']!, _milestoneMeta),
      );
    }
    if (data.containsKey('habit_dates')) {
      context.handle(
        _habitDatesMeta,
        habitDates.isAcceptableOrUnknown(data['habit_dates']!, _habitDatesMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('tanggal_selesai')) {
      context.handle(
        _tanggalSelesaiMeta,
        tanggalSelesai.isAcceptableOrUnknown(
          data['tanggal_selesai']!,
          _tanggalSelesaiMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Goal map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Goal(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      judul: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}judul'],
      )!,
      deskripsi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deskripsi'],
      ),
      kategoriTarget: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kategori_target'],
      )!,
      tipeNilai: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipe_nilai'],
      )!,
      nilaiAwal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}nilai_awal'],
      )!,
      targetNilai: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}target_nilai'],
      )!,
      tercapai: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tercapai'],
      )!,
      satuan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}satuan'],
      )!,
      tanggalMulai: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tanggal_mulai'],
      )!,
      tenggat: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tenggat'],
      ),
      sumberProgres: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sumber_progres'],
      )!,
      idReferensi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_referensi'],
      ),
      idFieldReferensi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_field_referensi'],
      ),
      milestone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}milestone'],
      ),
      habitDates: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}habit_dates'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      tanggalSelesai: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tanggal_selesai'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $GoalsTable createAlias(String alias) {
    return $GoalsTable(attachedDatabase, alias);
  }
}

class Goal extends DataClass implements Insertable<Goal> {
  final String id;
  final String userId;
  final String judul;
  final String? deskripsi;
  final String kategoriTarget;
  final String tipeNilai;
  final double nilaiAwal;
  final double targetNilai;
  final double tercapai;
  final String satuan;
  final String tanggalMulai;
  final String? tenggat;
  final String sumberProgres;
  final String? idReferensi;
  final String? idFieldReferensi;
  final String? milestone;
  final String? habitDates;
  final String status;
  final String? tanggalSelesai;
  final String createdAt;
  final String updatedAt;
  final String? deletedAt;
  const Goal({
    required this.id,
    required this.userId,
    required this.judul,
    this.deskripsi,
    required this.kategoriTarget,
    required this.tipeNilai,
    required this.nilaiAwal,
    required this.targetNilai,
    required this.tercapai,
    required this.satuan,
    required this.tanggalMulai,
    this.tenggat,
    required this.sumberProgres,
    this.idReferensi,
    this.idFieldReferensi,
    this.milestone,
    this.habitDates,
    required this.status,
    this.tanggalSelesai,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['judul'] = Variable<String>(judul);
    if (!nullToAbsent || deskripsi != null) {
      map['deskripsi'] = Variable<String>(deskripsi);
    }
    map['kategori_target'] = Variable<String>(kategoriTarget);
    map['tipe_nilai'] = Variable<String>(tipeNilai);
    map['nilai_awal'] = Variable<double>(nilaiAwal);
    map['target_nilai'] = Variable<double>(targetNilai);
    map['tercapai'] = Variable<double>(tercapai);
    map['satuan'] = Variable<String>(satuan);
    map['tanggal_mulai'] = Variable<String>(tanggalMulai);
    if (!nullToAbsent || tenggat != null) {
      map['tenggat'] = Variable<String>(tenggat);
    }
    map['sumber_progres'] = Variable<String>(sumberProgres);
    if (!nullToAbsent || idReferensi != null) {
      map['id_referensi'] = Variable<String>(idReferensi);
    }
    if (!nullToAbsent || idFieldReferensi != null) {
      map['id_field_referensi'] = Variable<String>(idFieldReferensi);
    }
    if (!nullToAbsent || milestone != null) {
      map['milestone'] = Variable<String>(milestone);
    }
    if (!nullToAbsent || habitDates != null) {
      map['habit_dates'] = Variable<String>(habitDates);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || tanggalSelesai != null) {
      map['tanggal_selesai'] = Variable<String>(tanggalSelesai);
    }
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<String>(deletedAt);
    }
    return map;
  }

  GoalsCompanion toCompanion(bool nullToAbsent) {
    return GoalsCompanion(
      id: Value(id),
      userId: Value(userId),
      judul: Value(judul),
      deskripsi: deskripsi == null && nullToAbsent
          ? const Value.absent()
          : Value(deskripsi),
      kategoriTarget: Value(kategoriTarget),
      tipeNilai: Value(tipeNilai),
      nilaiAwal: Value(nilaiAwal),
      targetNilai: Value(targetNilai),
      tercapai: Value(tercapai),
      satuan: Value(satuan),
      tanggalMulai: Value(tanggalMulai),
      tenggat: tenggat == null && nullToAbsent
          ? const Value.absent()
          : Value(tenggat),
      sumberProgres: Value(sumberProgres),
      idReferensi: idReferensi == null && nullToAbsent
          ? const Value.absent()
          : Value(idReferensi),
      idFieldReferensi: idFieldReferensi == null && nullToAbsent
          ? const Value.absent()
          : Value(idFieldReferensi),
      milestone: milestone == null && nullToAbsent
          ? const Value.absent()
          : Value(milestone),
      habitDates: habitDates == null && nullToAbsent
          ? const Value.absent()
          : Value(habitDates),
      status: Value(status),
      tanggalSelesai: tanggalSelesai == null && nullToAbsent
          ? const Value.absent()
          : Value(tanggalSelesai),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory Goal.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Goal(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      judul: serializer.fromJson<String>(json['judul']),
      deskripsi: serializer.fromJson<String?>(json['deskripsi']),
      kategoriTarget: serializer.fromJson<String>(json['kategoriTarget']),
      tipeNilai: serializer.fromJson<String>(json['tipeNilai']),
      nilaiAwal: serializer.fromJson<double>(json['nilaiAwal']),
      targetNilai: serializer.fromJson<double>(json['targetNilai']),
      tercapai: serializer.fromJson<double>(json['tercapai']),
      satuan: serializer.fromJson<String>(json['satuan']),
      tanggalMulai: serializer.fromJson<String>(json['tanggalMulai']),
      tenggat: serializer.fromJson<String?>(json['tenggat']),
      sumberProgres: serializer.fromJson<String>(json['sumberProgres']),
      idReferensi: serializer.fromJson<String?>(json['idReferensi']),
      idFieldReferensi: serializer.fromJson<String?>(json['idFieldReferensi']),
      milestone: serializer.fromJson<String?>(json['milestone']),
      habitDates: serializer.fromJson<String?>(json['habitDates']),
      status: serializer.fromJson<String>(json['status']),
      tanggalSelesai: serializer.fromJson<String?>(json['tanggalSelesai']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
      deletedAt: serializer.fromJson<String?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'judul': serializer.toJson<String>(judul),
      'deskripsi': serializer.toJson<String?>(deskripsi),
      'kategoriTarget': serializer.toJson<String>(kategoriTarget),
      'tipeNilai': serializer.toJson<String>(tipeNilai),
      'nilaiAwal': serializer.toJson<double>(nilaiAwal),
      'targetNilai': serializer.toJson<double>(targetNilai),
      'tercapai': serializer.toJson<double>(tercapai),
      'satuan': serializer.toJson<String>(satuan),
      'tanggalMulai': serializer.toJson<String>(tanggalMulai),
      'tenggat': serializer.toJson<String?>(tenggat),
      'sumberProgres': serializer.toJson<String>(sumberProgres),
      'idReferensi': serializer.toJson<String?>(idReferensi),
      'idFieldReferensi': serializer.toJson<String?>(idFieldReferensi),
      'milestone': serializer.toJson<String?>(milestone),
      'habitDates': serializer.toJson<String?>(habitDates),
      'status': serializer.toJson<String>(status),
      'tanggalSelesai': serializer.toJson<String?>(tanggalSelesai),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
      'deletedAt': serializer.toJson<String?>(deletedAt),
    };
  }

  Goal copyWith({
    String? id,
    String? userId,
    String? judul,
    Value<String?> deskripsi = const Value.absent(),
    String? kategoriTarget,
    String? tipeNilai,
    double? nilaiAwal,
    double? targetNilai,
    double? tercapai,
    String? satuan,
    String? tanggalMulai,
    Value<String?> tenggat = const Value.absent(),
    String? sumberProgres,
    Value<String?> idReferensi = const Value.absent(),
    Value<String?> idFieldReferensi = const Value.absent(),
    Value<String?> milestone = const Value.absent(),
    Value<String?> habitDates = const Value.absent(),
    String? status,
    Value<String?> tanggalSelesai = const Value.absent(),
    String? createdAt,
    String? updatedAt,
    Value<String?> deletedAt = const Value.absent(),
  }) => Goal(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    judul: judul ?? this.judul,
    deskripsi: deskripsi.present ? deskripsi.value : this.deskripsi,
    kategoriTarget: kategoriTarget ?? this.kategoriTarget,
    tipeNilai: tipeNilai ?? this.tipeNilai,
    nilaiAwal: nilaiAwal ?? this.nilaiAwal,
    targetNilai: targetNilai ?? this.targetNilai,
    tercapai: tercapai ?? this.tercapai,
    satuan: satuan ?? this.satuan,
    tanggalMulai: tanggalMulai ?? this.tanggalMulai,
    tenggat: tenggat.present ? tenggat.value : this.tenggat,
    sumberProgres: sumberProgres ?? this.sumberProgres,
    idReferensi: idReferensi.present ? idReferensi.value : this.idReferensi,
    idFieldReferensi: idFieldReferensi.present
        ? idFieldReferensi.value
        : this.idFieldReferensi,
    milestone: milestone.present ? milestone.value : this.milestone,
    habitDates: habitDates.present ? habitDates.value : this.habitDates,
    status: status ?? this.status,
    tanggalSelesai: tanggalSelesai.present
        ? tanggalSelesai.value
        : this.tanggalSelesai,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  Goal copyWithCompanion(GoalsCompanion data) {
    return Goal(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      judul: data.judul.present ? data.judul.value : this.judul,
      deskripsi: data.deskripsi.present ? data.deskripsi.value : this.deskripsi,
      kategoriTarget: data.kategoriTarget.present
          ? data.kategoriTarget.value
          : this.kategoriTarget,
      tipeNilai: data.tipeNilai.present ? data.tipeNilai.value : this.tipeNilai,
      nilaiAwal: data.nilaiAwal.present ? data.nilaiAwal.value : this.nilaiAwal,
      targetNilai: data.targetNilai.present
          ? data.targetNilai.value
          : this.targetNilai,
      tercapai: data.tercapai.present ? data.tercapai.value : this.tercapai,
      satuan: data.satuan.present ? data.satuan.value : this.satuan,
      tanggalMulai: data.tanggalMulai.present
          ? data.tanggalMulai.value
          : this.tanggalMulai,
      tenggat: data.tenggat.present ? data.tenggat.value : this.tenggat,
      sumberProgres: data.sumberProgres.present
          ? data.sumberProgres.value
          : this.sumberProgres,
      idReferensi: data.idReferensi.present
          ? data.idReferensi.value
          : this.idReferensi,
      idFieldReferensi: data.idFieldReferensi.present
          ? data.idFieldReferensi.value
          : this.idFieldReferensi,
      milestone: data.milestone.present ? data.milestone.value : this.milestone,
      habitDates: data.habitDates.present
          ? data.habitDates.value
          : this.habitDates,
      status: data.status.present ? data.status.value : this.status,
      tanggalSelesai: data.tanggalSelesai.present
          ? data.tanggalSelesai.value
          : this.tanggalSelesai,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Goal(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('judul: $judul, ')
          ..write('deskripsi: $deskripsi, ')
          ..write('kategoriTarget: $kategoriTarget, ')
          ..write('tipeNilai: $tipeNilai, ')
          ..write('nilaiAwal: $nilaiAwal, ')
          ..write('targetNilai: $targetNilai, ')
          ..write('tercapai: $tercapai, ')
          ..write('satuan: $satuan, ')
          ..write('tanggalMulai: $tanggalMulai, ')
          ..write('tenggat: $tenggat, ')
          ..write('sumberProgres: $sumberProgres, ')
          ..write('idReferensi: $idReferensi, ')
          ..write('idFieldReferensi: $idFieldReferensi, ')
          ..write('milestone: $milestone, ')
          ..write('habitDates: $habitDates, ')
          ..write('status: $status, ')
          ..write('tanggalSelesai: $tanggalSelesai, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    userId,
    judul,
    deskripsi,
    kategoriTarget,
    tipeNilai,
    nilaiAwal,
    targetNilai,
    tercapai,
    satuan,
    tanggalMulai,
    tenggat,
    sumberProgres,
    idReferensi,
    idFieldReferensi,
    milestone,
    habitDates,
    status,
    tanggalSelesai,
    createdAt,
    updatedAt,
    deletedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Goal &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.judul == this.judul &&
          other.deskripsi == this.deskripsi &&
          other.kategoriTarget == this.kategoriTarget &&
          other.tipeNilai == this.tipeNilai &&
          other.nilaiAwal == this.nilaiAwal &&
          other.targetNilai == this.targetNilai &&
          other.tercapai == this.tercapai &&
          other.satuan == this.satuan &&
          other.tanggalMulai == this.tanggalMulai &&
          other.tenggat == this.tenggat &&
          other.sumberProgres == this.sumberProgres &&
          other.idReferensi == this.idReferensi &&
          other.idFieldReferensi == this.idFieldReferensi &&
          other.milestone == this.milestone &&
          other.habitDates == this.habitDates &&
          other.status == this.status &&
          other.tanggalSelesai == this.tanggalSelesai &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class GoalsCompanion extends UpdateCompanion<Goal> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> judul;
  final Value<String?> deskripsi;
  final Value<String> kategoriTarget;
  final Value<String> tipeNilai;
  final Value<double> nilaiAwal;
  final Value<double> targetNilai;
  final Value<double> tercapai;
  final Value<String> satuan;
  final Value<String> tanggalMulai;
  final Value<String?> tenggat;
  final Value<String> sumberProgres;
  final Value<String?> idReferensi;
  final Value<String?> idFieldReferensi;
  final Value<String?> milestone;
  final Value<String?> habitDates;
  final Value<String> status;
  final Value<String?> tanggalSelesai;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<String?> deletedAt;
  final Value<int> rowid;
  const GoalsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.judul = const Value.absent(),
    this.deskripsi = const Value.absent(),
    this.kategoriTarget = const Value.absent(),
    this.tipeNilai = const Value.absent(),
    this.nilaiAwal = const Value.absent(),
    this.targetNilai = const Value.absent(),
    this.tercapai = const Value.absent(),
    this.satuan = const Value.absent(),
    this.tanggalMulai = const Value.absent(),
    this.tenggat = const Value.absent(),
    this.sumberProgres = const Value.absent(),
    this.idReferensi = const Value.absent(),
    this.idFieldReferensi = const Value.absent(),
    this.milestone = const Value.absent(),
    this.habitDates = const Value.absent(),
    this.status = const Value.absent(),
    this.tanggalSelesai = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GoalsCompanion.insert({
    required String id,
    required String userId,
    required String judul,
    this.deskripsi = const Value.absent(),
    this.kategoriTarget = const Value.absent(),
    required String tipeNilai,
    this.nilaiAwal = const Value.absent(),
    required double targetNilai,
    this.tercapai = const Value.absent(),
    this.satuan = const Value.absent(),
    required String tanggalMulai,
    this.tenggat = const Value.absent(),
    this.sumberProgres = const Value.absent(),
    this.idReferensi = const Value.absent(),
    this.idFieldReferensi = const Value.absent(),
    this.milestone = const Value.absent(),
    this.habitDates = const Value.absent(),
    this.status = const Value.absent(),
    this.tanggalSelesai = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       judul = Value(judul),
       tipeNilai = Value(tipeNilai),
       targetNilai = Value(targetNilai),
       tanggalMulai = Value(tanggalMulai),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Goal> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? judul,
    Expression<String>? deskripsi,
    Expression<String>? kategoriTarget,
    Expression<String>? tipeNilai,
    Expression<double>? nilaiAwal,
    Expression<double>? targetNilai,
    Expression<double>? tercapai,
    Expression<String>? satuan,
    Expression<String>? tanggalMulai,
    Expression<String>? tenggat,
    Expression<String>? sumberProgres,
    Expression<String>? idReferensi,
    Expression<String>? idFieldReferensi,
    Expression<String>? milestone,
    Expression<String>? habitDates,
    Expression<String>? status,
    Expression<String>? tanggalSelesai,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<String>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (judul != null) 'judul': judul,
      if (deskripsi != null) 'deskripsi': deskripsi,
      if (kategoriTarget != null) 'kategori_target': kategoriTarget,
      if (tipeNilai != null) 'tipe_nilai': tipeNilai,
      if (nilaiAwal != null) 'nilai_awal': nilaiAwal,
      if (targetNilai != null) 'target_nilai': targetNilai,
      if (tercapai != null) 'tercapai': tercapai,
      if (satuan != null) 'satuan': satuan,
      if (tanggalMulai != null) 'tanggal_mulai': tanggalMulai,
      if (tenggat != null) 'tenggat': tenggat,
      if (sumberProgres != null) 'sumber_progres': sumberProgres,
      if (idReferensi != null) 'id_referensi': idReferensi,
      if (idFieldReferensi != null) 'id_field_referensi': idFieldReferensi,
      if (milestone != null) 'milestone': milestone,
      if (habitDates != null) 'habit_dates': habitDates,
      if (status != null) 'status': status,
      if (tanggalSelesai != null) 'tanggal_selesai': tanggalSelesai,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GoalsCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? judul,
    Value<String?>? deskripsi,
    Value<String>? kategoriTarget,
    Value<String>? tipeNilai,
    Value<double>? nilaiAwal,
    Value<double>? targetNilai,
    Value<double>? tercapai,
    Value<String>? satuan,
    Value<String>? tanggalMulai,
    Value<String?>? tenggat,
    Value<String>? sumberProgres,
    Value<String?>? idReferensi,
    Value<String?>? idFieldReferensi,
    Value<String?>? milestone,
    Value<String?>? habitDates,
    Value<String>? status,
    Value<String?>? tanggalSelesai,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<String?>? deletedAt,
    Value<int>? rowid,
  }) {
    return GoalsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      judul: judul ?? this.judul,
      deskripsi: deskripsi ?? this.deskripsi,
      kategoriTarget: kategoriTarget ?? this.kategoriTarget,
      tipeNilai: tipeNilai ?? this.tipeNilai,
      nilaiAwal: nilaiAwal ?? this.nilaiAwal,
      targetNilai: targetNilai ?? this.targetNilai,
      tercapai: tercapai ?? this.tercapai,
      satuan: satuan ?? this.satuan,
      tanggalMulai: tanggalMulai ?? this.tanggalMulai,
      tenggat: tenggat ?? this.tenggat,
      sumberProgres: sumberProgres ?? this.sumberProgres,
      idReferensi: idReferensi ?? this.idReferensi,
      idFieldReferensi: idFieldReferensi ?? this.idFieldReferensi,
      milestone: milestone ?? this.milestone,
      habitDates: habitDates ?? this.habitDates,
      status: status ?? this.status,
      tanggalSelesai: tanggalSelesai ?? this.tanggalSelesai,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (judul.present) {
      map['judul'] = Variable<String>(judul.value);
    }
    if (deskripsi.present) {
      map['deskripsi'] = Variable<String>(deskripsi.value);
    }
    if (kategoriTarget.present) {
      map['kategori_target'] = Variable<String>(kategoriTarget.value);
    }
    if (tipeNilai.present) {
      map['tipe_nilai'] = Variable<String>(tipeNilai.value);
    }
    if (nilaiAwal.present) {
      map['nilai_awal'] = Variable<double>(nilaiAwal.value);
    }
    if (targetNilai.present) {
      map['target_nilai'] = Variable<double>(targetNilai.value);
    }
    if (tercapai.present) {
      map['tercapai'] = Variable<double>(tercapai.value);
    }
    if (satuan.present) {
      map['satuan'] = Variable<String>(satuan.value);
    }
    if (tanggalMulai.present) {
      map['tanggal_mulai'] = Variable<String>(tanggalMulai.value);
    }
    if (tenggat.present) {
      map['tenggat'] = Variable<String>(tenggat.value);
    }
    if (sumberProgres.present) {
      map['sumber_progres'] = Variable<String>(sumberProgres.value);
    }
    if (idReferensi.present) {
      map['id_referensi'] = Variable<String>(idReferensi.value);
    }
    if (idFieldReferensi.present) {
      map['id_field_referensi'] = Variable<String>(idFieldReferensi.value);
    }
    if (milestone.present) {
      map['milestone'] = Variable<String>(milestone.value);
    }
    if (habitDates.present) {
      map['habit_dates'] = Variable<String>(habitDates.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (tanggalSelesai.present) {
      map['tanggal_selesai'] = Variable<String>(tanggalSelesai.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GoalsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('judul: $judul, ')
          ..write('deskripsi: $deskripsi, ')
          ..write('kategoriTarget: $kategoriTarget, ')
          ..write('tipeNilai: $tipeNilai, ')
          ..write('nilaiAwal: $nilaiAwal, ')
          ..write('targetNilai: $targetNilai, ')
          ..write('tercapai: $tercapai, ')
          ..write('satuan: $satuan, ')
          ..write('tanggalMulai: $tanggalMulai, ')
          ..write('tenggat: $tenggat, ')
          ..write('sumberProgres: $sumberProgres, ')
          ..write('idReferensi: $idReferensi, ')
          ..write('idFieldReferensi: $idFieldReferensi, ')
          ..write('milestone: $milestone, ')
          ..write('habitDates: $habitDates, ')
          ..write('status: $status, ')
          ..write('tanggalSelesai: $tanggalSelesai, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $NotificationsTable extends Notifications
    with TableInfo<$NotificationsTable, Notification> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NotificationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id)',
    ),
  );
  static const VerificationMeta _judulMeta = const VerificationMeta('judul');
  @override
  late final GeneratedColumn<String> judul = GeneratedColumn<String>(
    'judul',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 120),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isiMeta = const VerificationMeta('isi');
  @override
  late final GeneratedColumn<String> isi = GeneratedColumn<String>(
    'isi',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 255),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _jenisMeta = const VerificationMeta('jenis');
  @override
  late final GeneratedColumn<String> jenis = GeneratedColumn<String>(
    'jenis',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 24),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _jadwalTerbitMeta = const VerificationMeta(
    'jadwalTerbit',
  );
  @override
  late final GeneratedColumn<String> jadwalTerbit = GeneratedColumn<String>(
    'jadwal_terbit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _referensiIdMeta = const VerificationMeta(
    'referensiId',
  );
  @override
  late final GeneratedColumn<String> referensiId = GeneratedColumn<String>(
    'referensi_id',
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
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 16),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('menunggu'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    judul,
    isi,
    jenis,
    jadwalTerbit,
    referensiId,
    status,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'notifications';
  @override
  VerificationContext validateIntegrity(
    Insertable<Notification> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('judul')) {
      context.handle(
        _judulMeta,
        judul.isAcceptableOrUnknown(data['judul']!, _judulMeta),
      );
    } else if (isInserting) {
      context.missing(_judulMeta);
    }
    if (data.containsKey('isi')) {
      context.handle(
        _isiMeta,
        isi.isAcceptableOrUnknown(data['isi']!, _isiMeta),
      );
    } else if (isInserting) {
      context.missing(_isiMeta);
    }
    if (data.containsKey('jenis')) {
      context.handle(
        _jenisMeta,
        jenis.isAcceptableOrUnknown(data['jenis']!, _jenisMeta),
      );
    } else if (isInserting) {
      context.missing(_jenisMeta);
    }
    if (data.containsKey('jadwal_terbit')) {
      context.handle(
        _jadwalTerbitMeta,
        jadwalTerbit.isAcceptableOrUnknown(
          data['jadwal_terbit']!,
          _jadwalTerbitMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_jadwalTerbitMeta);
    }
    if (data.containsKey('referensi_id')) {
      context.handle(
        _referensiIdMeta,
        referensiId.isAcceptableOrUnknown(
          data['referensi_id']!,
          _referensiIdMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Notification map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Notification(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      judul: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}judul'],
      )!,
      isi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}isi'],
      )!,
      jenis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}jenis'],
      )!,
      jadwalTerbit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}jadwal_terbit'],
      )!,
      referensiId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}referensi_id'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $NotificationsTable createAlias(String alias) {
    return $NotificationsTable(attachedDatabase, alias);
  }
}

class Notification extends DataClass implements Insertable<Notification> {
  final String id;
  final String userId;
  final String judul;
  final String isi;
  final String jenis;
  final String jadwalTerbit;
  final String? referensiId;
  final String status;
  final String createdAt;
  final String updatedAt;
  final String? deletedAt;
  const Notification({
    required this.id,
    required this.userId,
    required this.judul,
    required this.isi,
    required this.jenis,
    required this.jadwalTerbit,
    this.referensiId,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['judul'] = Variable<String>(judul);
    map['isi'] = Variable<String>(isi);
    map['jenis'] = Variable<String>(jenis);
    map['jadwal_terbit'] = Variable<String>(jadwalTerbit);
    if (!nullToAbsent || referensiId != null) {
      map['referensi_id'] = Variable<String>(referensiId);
    }
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<String>(deletedAt);
    }
    return map;
  }

  NotificationsCompanion toCompanion(bool nullToAbsent) {
    return NotificationsCompanion(
      id: Value(id),
      userId: Value(userId),
      judul: Value(judul),
      isi: Value(isi),
      jenis: Value(jenis),
      jadwalTerbit: Value(jadwalTerbit),
      referensiId: referensiId == null && nullToAbsent
          ? const Value.absent()
          : Value(referensiId),
      status: Value(status),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory Notification.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Notification(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      judul: serializer.fromJson<String>(json['judul']),
      isi: serializer.fromJson<String>(json['isi']),
      jenis: serializer.fromJson<String>(json['jenis']),
      jadwalTerbit: serializer.fromJson<String>(json['jadwalTerbit']),
      referensiId: serializer.fromJson<String?>(json['referensiId']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
      deletedAt: serializer.fromJson<String?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'judul': serializer.toJson<String>(judul),
      'isi': serializer.toJson<String>(isi),
      'jenis': serializer.toJson<String>(jenis),
      'jadwalTerbit': serializer.toJson<String>(jadwalTerbit),
      'referensiId': serializer.toJson<String?>(referensiId),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
      'deletedAt': serializer.toJson<String?>(deletedAt),
    };
  }

  Notification copyWith({
    String? id,
    String? userId,
    String? judul,
    String? isi,
    String? jenis,
    String? jadwalTerbit,
    Value<String?> referensiId = const Value.absent(),
    String? status,
    String? createdAt,
    String? updatedAt,
    Value<String?> deletedAt = const Value.absent(),
  }) => Notification(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    judul: judul ?? this.judul,
    isi: isi ?? this.isi,
    jenis: jenis ?? this.jenis,
    jadwalTerbit: jadwalTerbit ?? this.jadwalTerbit,
    referensiId: referensiId.present ? referensiId.value : this.referensiId,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  Notification copyWithCompanion(NotificationsCompanion data) {
    return Notification(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      judul: data.judul.present ? data.judul.value : this.judul,
      isi: data.isi.present ? data.isi.value : this.isi,
      jenis: data.jenis.present ? data.jenis.value : this.jenis,
      jadwalTerbit: data.jadwalTerbit.present
          ? data.jadwalTerbit.value
          : this.jadwalTerbit,
      referensiId: data.referensiId.present
          ? data.referensiId.value
          : this.referensiId,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Notification(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('judul: $judul, ')
          ..write('isi: $isi, ')
          ..write('jenis: $jenis, ')
          ..write('jadwalTerbit: $jadwalTerbit, ')
          ..write('referensiId: $referensiId, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    judul,
    isi,
    jenis,
    jadwalTerbit,
    referensiId,
    status,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Notification &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.judul == this.judul &&
          other.isi == this.isi &&
          other.jenis == this.jenis &&
          other.jadwalTerbit == this.jadwalTerbit &&
          other.referensiId == this.referensiId &&
          other.status == this.status &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class NotificationsCompanion extends UpdateCompanion<Notification> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> judul;
  final Value<String> isi;
  final Value<String> jenis;
  final Value<String> jadwalTerbit;
  final Value<String?> referensiId;
  final Value<String> status;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<String?> deletedAt;
  final Value<int> rowid;
  const NotificationsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.judul = const Value.absent(),
    this.isi = const Value.absent(),
    this.jenis = const Value.absent(),
    this.jadwalTerbit = const Value.absent(),
    this.referensiId = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NotificationsCompanion.insert({
    required String id,
    required String userId,
    required String judul,
    required String isi,
    required String jenis,
    required String jadwalTerbit,
    this.referensiId = const Value.absent(),
    this.status = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       judul = Value(judul),
       isi = Value(isi),
       jenis = Value(jenis),
       jadwalTerbit = Value(jadwalTerbit),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Notification> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? judul,
    Expression<String>? isi,
    Expression<String>? jenis,
    Expression<String>? jadwalTerbit,
    Expression<String>? referensiId,
    Expression<String>? status,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<String>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (judul != null) 'judul': judul,
      if (isi != null) 'isi': isi,
      if (jenis != null) 'jenis': jenis,
      if (jadwalTerbit != null) 'jadwal_terbit': jadwalTerbit,
      if (referensiId != null) 'referensi_id': referensiId,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NotificationsCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? judul,
    Value<String>? isi,
    Value<String>? jenis,
    Value<String>? jadwalTerbit,
    Value<String?>? referensiId,
    Value<String>? status,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<String?>? deletedAt,
    Value<int>? rowid,
  }) {
    return NotificationsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      judul: judul ?? this.judul,
      isi: isi ?? this.isi,
      jenis: jenis ?? this.jenis,
      jadwalTerbit: jadwalTerbit ?? this.jadwalTerbit,
      referensiId: referensiId ?? this.referensiId,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (judul.present) {
      map['judul'] = Variable<String>(judul.value);
    }
    if (isi.present) {
      map['isi'] = Variable<String>(isi.value);
    }
    if (jenis.present) {
      map['jenis'] = Variable<String>(jenis.value);
    }
    if (jadwalTerbit.present) {
      map['jadwal_terbit'] = Variable<String>(jadwalTerbit.value);
    }
    if (referensiId.present) {
      map['referensi_id'] = Variable<String>(referensiId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NotificationsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('judul: $judul, ')
          ..write('isi: $isi, ')
          ..write('jenis: $jenis, ')
          ..write('jadwalTerbit: $jadwalTerbit, ')
          ..write('referensiId: $referensiId, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _kunciMeta = const VerificationMeta('kunci');
  @override
  late final GeneratedColumn<String> kunci = GeneratedColumn<String>(
    'kunci',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 80),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nilaiMeta = const VerificationMeta('nilai');
  @override
  late final GeneratedColumn<String> nilai = GeneratedColumn<String>(
    'nilai',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [kunci, nilai, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('kunci')) {
      context.handle(
        _kunciMeta,
        kunci.isAcceptableOrUnknown(data['kunci']!, _kunciMeta),
      );
    } else if (isInserting) {
      context.missing(_kunciMeta);
    }
    if (data.containsKey('nilai')) {
      context.handle(
        _nilaiMeta,
        nilai.isAcceptableOrUnknown(data['nilai']!, _nilaiMeta),
      );
    } else if (isInserting) {
      context.missing(_nilaiMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {kunci};
  @override
  AppSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSetting(
      kunci: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kunci'],
      )!,
      nilai: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nilai'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSetting extends DataClass implements Insertable<AppSetting> {
  final String kunci;
  final String nilai;
  final String updatedAt;
  const AppSetting({
    required this.kunci,
    required this.nilai,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['kunci'] = Variable<String>(kunci);
    map['nilai'] = Variable<String>(nilai);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(
      kunci: Value(kunci),
      nilai: Value(nilai),
      updatedAt: Value(updatedAt),
    );
  }

  factory AppSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSetting(
      kunci: serializer.fromJson<String>(json['kunci']),
      nilai: serializer.fromJson<String>(json['nilai']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'kunci': serializer.toJson<String>(kunci),
      'nilai': serializer.toJson<String>(nilai),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  AppSetting copyWith({String? kunci, String? nilai, String? updatedAt}) =>
      AppSetting(
        kunci: kunci ?? this.kunci,
        nilai: nilai ?? this.nilai,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  AppSetting copyWithCompanion(AppSettingsCompanion data) {
    return AppSetting(
      kunci: data.kunci.present ? data.kunci.value : this.kunci,
      nilai: data.nilai.present ? data.nilai.value : this.nilai,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSetting(')
          ..write('kunci: $kunci, ')
          ..write('nilai: $nilai, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(kunci, nilai, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSetting &&
          other.kunci == this.kunci &&
          other.nilai == this.nilai &&
          other.updatedAt == this.updatedAt);
}

class AppSettingsCompanion extends UpdateCompanion<AppSetting> {
  final Value<String> kunci;
  final Value<String> nilai;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const AppSettingsCompanion({
    this.kunci = const Value.absent(),
    this.nilai = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    required String kunci,
    required String nilai,
    required String updatedAt,
    this.rowid = const Value.absent(),
  }) : kunci = Value(kunci),
       nilai = Value(nilai),
       updatedAt = Value(updatedAt);
  static Insertable<AppSetting> custom({
    Expression<String>? kunci,
    Expression<String>? nilai,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (kunci != null) 'kunci': kunci,
      if (nilai != null) 'nilai': nilai,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppSettingsCompanion copyWith({
    Value<String>? kunci,
    Value<String>? nilai,
    Value<String>? updatedAt,
    Value<int>? rowid,
  }) {
    return AppSettingsCompanion(
      kunci: kunci ?? this.kunci,
      nilai: nilai ?? this.nilai,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (kunci.present) {
      map['kunci'] = Variable<String>(kunci.value);
    }
    if (nilai.present) {
      map['nilai'] = Variable<String>(nilai.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('kunci: $kunci, ')
          ..write('nilai: $nilai, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TrackersTable extends Trackers with TableInfo<$TrackersTable, Tracker> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TrackersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id)',
    ),
  );
  static const VerificationMeta _namaTrackerMeta = const VerificationMeta(
    'namaTracker',
  );
  @override
  late final GeneratedColumn<String> namaTracker = GeneratedColumn<String>(
    'nama_tracker',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 80,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deskripsiMeta = const VerificationMeta(
    'deskripsi',
  );
  @override
  late final GeneratedColumn<String> deskripsi = GeneratedColumn<String>(
    'deskripsi',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 255),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ikonMeta = const VerificationMeta('ikon');
  @override
  late final GeneratedColumn<String> ikon = GeneratedColumn<String>(
    'ikon',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 32),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('table_chart'),
  );
  static const VerificationMeta _warnaMeta = const VerificationMeta('warna');
  @override
  late final GeneratedColumn<String> warna = GeneratedColumn<String>(
    'warna',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 32),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _satuanMeta = const VerificationMeta('satuan');
  @override
  late final GeneratedColumn<String> satuan = GeneratedColumn<String>(
    'satuan',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 24),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _frekuensiMeta = const VerificationMeta(
    'frekuensi',
  );
  @override
  late final GeneratedColumn<String> frekuensi = GeneratedColumn<String>(
    'frekuensi',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 16),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('bebas'),
  );
  static const VerificationMeta _jenisTampilanMeta = const VerificationMeta(
    'jenisTampilan',
  );
  @override
  late final GeneratedColumn<String> jenisTampilan = GeneratedColumn<String>(
    'jenis_tampilan',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 16),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('tabel'),
  );
  static const VerificationMeta _dariTemplateMeta = const VerificationMeta(
    'dariTemplate',
  );
  @override
  late final GeneratedColumn<String> dariTemplate = GeneratedColumn<String>(
    'dari_template',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 40),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _jamPengingatMeta = const VerificationMeta(
    'jamPengingat',
  );
  @override
  late final GeneratedColumn<String> jamPengingat = GeneratedColumn<String>(
    'jam_pengingat',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 8),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _diarsipkanMeta = const VerificationMeta(
    'diarsipkan',
  );
  @override
  late final GeneratedColumn<bool> diarsipkan = GeneratedColumn<bool>(
    'diarsipkan',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("diarsipkan" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    namaTracker,
    deskripsi,
    ikon,
    warna,
    satuan,
    frekuensi,
    jenisTampilan,
    dariTemplate,
    jamPengingat,
    diarsipkan,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'trackers';
  @override
  VerificationContext validateIntegrity(
    Insertable<Tracker> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('nama_tracker')) {
      context.handle(
        _namaTrackerMeta,
        namaTracker.isAcceptableOrUnknown(
          data['nama_tracker']!,
          _namaTrackerMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_namaTrackerMeta);
    }
    if (data.containsKey('deskripsi')) {
      context.handle(
        _deskripsiMeta,
        deskripsi.isAcceptableOrUnknown(data['deskripsi']!, _deskripsiMeta),
      );
    }
    if (data.containsKey('ikon')) {
      context.handle(
        _ikonMeta,
        ikon.isAcceptableOrUnknown(data['ikon']!, _ikonMeta),
      );
    }
    if (data.containsKey('warna')) {
      context.handle(
        _warnaMeta,
        warna.isAcceptableOrUnknown(data['warna']!, _warnaMeta),
      );
    }
    if (data.containsKey('satuan')) {
      context.handle(
        _satuanMeta,
        satuan.isAcceptableOrUnknown(data['satuan']!, _satuanMeta),
      );
    }
    if (data.containsKey('frekuensi')) {
      context.handle(
        _frekuensiMeta,
        frekuensi.isAcceptableOrUnknown(data['frekuensi']!, _frekuensiMeta),
      );
    }
    if (data.containsKey('jenis_tampilan')) {
      context.handle(
        _jenisTampilanMeta,
        jenisTampilan.isAcceptableOrUnknown(
          data['jenis_tampilan']!,
          _jenisTampilanMeta,
        ),
      );
    }
    if (data.containsKey('dari_template')) {
      context.handle(
        _dariTemplateMeta,
        dariTemplate.isAcceptableOrUnknown(
          data['dari_template']!,
          _dariTemplateMeta,
        ),
      );
    }
    if (data.containsKey('jam_pengingat')) {
      context.handle(
        _jamPengingatMeta,
        jamPengingat.isAcceptableOrUnknown(
          data['jam_pengingat']!,
          _jamPengingatMeta,
        ),
      );
    }
    if (data.containsKey('diarsipkan')) {
      context.handle(
        _diarsipkanMeta,
        diarsipkan.isAcceptableOrUnknown(data['diarsipkan']!, _diarsipkanMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Tracker map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Tracker(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      namaTracker: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama_tracker'],
      )!,
      deskripsi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deskripsi'],
      ),
      ikon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ikon'],
      )!,
      warna: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}warna'],
      ),
      satuan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}satuan'],
      ),
      frekuensi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}frekuensi'],
      )!,
      jenisTampilan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}jenis_tampilan'],
      )!,
      dariTemplate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dari_template'],
      ),
      jamPengingat: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}jam_pengingat'],
      ),
      diarsipkan: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}diarsipkan'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $TrackersTable createAlias(String alias) {
    return $TrackersTable(attachedDatabase, alias);
  }
}

class Tracker extends DataClass implements Insertable<Tracker> {
  final String id;
  final String userId;
  final String namaTracker;
  final String? deskripsi;
  final String ikon;
  final String? warna;
  final String? satuan;
  final String frekuensi;
  final String jenisTampilan;
  final String? dariTemplate;
  final String? jamPengingat;
  final bool diarsipkan;
  final String createdAt;
  final String updatedAt;
  final String? deletedAt;
  const Tracker({
    required this.id,
    required this.userId,
    required this.namaTracker,
    this.deskripsi,
    required this.ikon,
    this.warna,
    this.satuan,
    required this.frekuensi,
    required this.jenisTampilan,
    this.dariTemplate,
    this.jamPengingat,
    required this.diarsipkan,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['nama_tracker'] = Variable<String>(namaTracker);
    if (!nullToAbsent || deskripsi != null) {
      map['deskripsi'] = Variable<String>(deskripsi);
    }
    map['ikon'] = Variable<String>(ikon);
    if (!nullToAbsent || warna != null) {
      map['warna'] = Variable<String>(warna);
    }
    if (!nullToAbsent || satuan != null) {
      map['satuan'] = Variable<String>(satuan);
    }
    map['frekuensi'] = Variable<String>(frekuensi);
    map['jenis_tampilan'] = Variable<String>(jenisTampilan);
    if (!nullToAbsent || dariTemplate != null) {
      map['dari_template'] = Variable<String>(dariTemplate);
    }
    if (!nullToAbsent || jamPengingat != null) {
      map['jam_pengingat'] = Variable<String>(jamPengingat);
    }
    map['diarsipkan'] = Variable<bool>(diarsipkan);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<String>(deletedAt);
    }
    return map;
  }

  TrackersCompanion toCompanion(bool nullToAbsent) {
    return TrackersCompanion(
      id: Value(id),
      userId: Value(userId),
      namaTracker: Value(namaTracker),
      deskripsi: deskripsi == null && nullToAbsent
          ? const Value.absent()
          : Value(deskripsi),
      ikon: Value(ikon),
      warna: warna == null && nullToAbsent
          ? const Value.absent()
          : Value(warna),
      satuan: satuan == null && nullToAbsent
          ? const Value.absent()
          : Value(satuan),
      frekuensi: Value(frekuensi),
      jenisTampilan: Value(jenisTampilan),
      dariTemplate: dariTemplate == null && nullToAbsent
          ? const Value.absent()
          : Value(dariTemplate),
      jamPengingat: jamPengingat == null && nullToAbsent
          ? const Value.absent()
          : Value(jamPengingat),
      diarsipkan: Value(diarsipkan),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory Tracker.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Tracker(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      namaTracker: serializer.fromJson<String>(json['namaTracker']),
      deskripsi: serializer.fromJson<String?>(json['deskripsi']),
      ikon: serializer.fromJson<String>(json['ikon']),
      warna: serializer.fromJson<String?>(json['warna']),
      satuan: serializer.fromJson<String?>(json['satuan']),
      frekuensi: serializer.fromJson<String>(json['frekuensi']),
      jenisTampilan: serializer.fromJson<String>(json['jenisTampilan']),
      dariTemplate: serializer.fromJson<String?>(json['dariTemplate']),
      jamPengingat: serializer.fromJson<String?>(json['jamPengingat']),
      diarsipkan: serializer.fromJson<bool>(json['diarsipkan']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
      deletedAt: serializer.fromJson<String?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'namaTracker': serializer.toJson<String>(namaTracker),
      'deskripsi': serializer.toJson<String?>(deskripsi),
      'ikon': serializer.toJson<String>(ikon),
      'warna': serializer.toJson<String?>(warna),
      'satuan': serializer.toJson<String?>(satuan),
      'frekuensi': serializer.toJson<String>(frekuensi),
      'jenisTampilan': serializer.toJson<String>(jenisTampilan),
      'dariTemplate': serializer.toJson<String?>(dariTemplate),
      'jamPengingat': serializer.toJson<String?>(jamPengingat),
      'diarsipkan': serializer.toJson<bool>(diarsipkan),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
      'deletedAt': serializer.toJson<String?>(deletedAt),
    };
  }

  Tracker copyWith({
    String? id,
    String? userId,
    String? namaTracker,
    Value<String?> deskripsi = const Value.absent(),
    String? ikon,
    Value<String?> warna = const Value.absent(),
    Value<String?> satuan = const Value.absent(),
    String? frekuensi,
    String? jenisTampilan,
    Value<String?> dariTemplate = const Value.absent(),
    Value<String?> jamPengingat = const Value.absent(),
    bool? diarsipkan,
    String? createdAt,
    String? updatedAt,
    Value<String?> deletedAt = const Value.absent(),
  }) => Tracker(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    namaTracker: namaTracker ?? this.namaTracker,
    deskripsi: deskripsi.present ? deskripsi.value : this.deskripsi,
    ikon: ikon ?? this.ikon,
    warna: warna.present ? warna.value : this.warna,
    satuan: satuan.present ? satuan.value : this.satuan,
    frekuensi: frekuensi ?? this.frekuensi,
    jenisTampilan: jenisTampilan ?? this.jenisTampilan,
    dariTemplate: dariTemplate.present ? dariTemplate.value : this.dariTemplate,
    jamPengingat: jamPengingat.present ? jamPengingat.value : this.jamPengingat,
    diarsipkan: diarsipkan ?? this.diarsipkan,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  Tracker copyWithCompanion(TrackersCompanion data) {
    return Tracker(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      namaTracker: data.namaTracker.present
          ? data.namaTracker.value
          : this.namaTracker,
      deskripsi: data.deskripsi.present ? data.deskripsi.value : this.deskripsi,
      ikon: data.ikon.present ? data.ikon.value : this.ikon,
      warna: data.warna.present ? data.warna.value : this.warna,
      satuan: data.satuan.present ? data.satuan.value : this.satuan,
      frekuensi: data.frekuensi.present ? data.frekuensi.value : this.frekuensi,
      jenisTampilan: data.jenisTampilan.present
          ? data.jenisTampilan.value
          : this.jenisTampilan,
      dariTemplate: data.dariTemplate.present
          ? data.dariTemplate.value
          : this.dariTemplate,
      jamPengingat: data.jamPengingat.present
          ? data.jamPengingat.value
          : this.jamPengingat,
      diarsipkan: data.diarsipkan.present
          ? data.diarsipkan.value
          : this.diarsipkan,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Tracker(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('namaTracker: $namaTracker, ')
          ..write('deskripsi: $deskripsi, ')
          ..write('ikon: $ikon, ')
          ..write('warna: $warna, ')
          ..write('satuan: $satuan, ')
          ..write('frekuensi: $frekuensi, ')
          ..write('jenisTampilan: $jenisTampilan, ')
          ..write('dariTemplate: $dariTemplate, ')
          ..write('jamPengingat: $jamPengingat, ')
          ..write('diarsipkan: $diarsipkan, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    namaTracker,
    deskripsi,
    ikon,
    warna,
    satuan,
    frekuensi,
    jenisTampilan,
    dariTemplate,
    jamPengingat,
    diarsipkan,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Tracker &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.namaTracker == this.namaTracker &&
          other.deskripsi == this.deskripsi &&
          other.ikon == this.ikon &&
          other.warna == this.warna &&
          other.satuan == this.satuan &&
          other.frekuensi == this.frekuensi &&
          other.jenisTampilan == this.jenisTampilan &&
          other.dariTemplate == this.dariTemplate &&
          other.jamPengingat == this.jamPengingat &&
          other.diarsipkan == this.diarsipkan &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class TrackersCompanion extends UpdateCompanion<Tracker> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> namaTracker;
  final Value<String?> deskripsi;
  final Value<String> ikon;
  final Value<String?> warna;
  final Value<String?> satuan;
  final Value<String> frekuensi;
  final Value<String> jenisTampilan;
  final Value<String?> dariTemplate;
  final Value<String?> jamPengingat;
  final Value<bool> diarsipkan;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<String?> deletedAt;
  final Value<int> rowid;
  const TrackersCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.namaTracker = const Value.absent(),
    this.deskripsi = const Value.absent(),
    this.ikon = const Value.absent(),
    this.warna = const Value.absent(),
    this.satuan = const Value.absent(),
    this.frekuensi = const Value.absent(),
    this.jenisTampilan = const Value.absent(),
    this.dariTemplate = const Value.absent(),
    this.jamPengingat = const Value.absent(),
    this.diarsipkan = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TrackersCompanion.insert({
    required String id,
    required String userId,
    required String namaTracker,
    this.deskripsi = const Value.absent(),
    this.ikon = const Value.absent(),
    this.warna = const Value.absent(),
    this.satuan = const Value.absent(),
    this.frekuensi = const Value.absent(),
    this.jenisTampilan = const Value.absent(),
    this.dariTemplate = const Value.absent(),
    this.jamPengingat = const Value.absent(),
    this.diarsipkan = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       namaTracker = Value(namaTracker),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Tracker> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? namaTracker,
    Expression<String>? deskripsi,
    Expression<String>? ikon,
    Expression<String>? warna,
    Expression<String>? satuan,
    Expression<String>? frekuensi,
    Expression<String>? jenisTampilan,
    Expression<String>? dariTemplate,
    Expression<String>? jamPengingat,
    Expression<bool>? diarsipkan,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<String>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (namaTracker != null) 'nama_tracker': namaTracker,
      if (deskripsi != null) 'deskripsi': deskripsi,
      if (ikon != null) 'ikon': ikon,
      if (warna != null) 'warna': warna,
      if (satuan != null) 'satuan': satuan,
      if (frekuensi != null) 'frekuensi': frekuensi,
      if (jenisTampilan != null) 'jenis_tampilan': jenisTampilan,
      if (dariTemplate != null) 'dari_template': dariTemplate,
      if (jamPengingat != null) 'jam_pengingat': jamPengingat,
      if (diarsipkan != null) 'diarsipkan': diarsipkan,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TrackersCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? namaTracker,
    Value<String?>? deskripsi,
    Value<String>? ikon,
    Value<String?>? warna,
    Value<String?>? satuan,
    Value<String>? frekuensi,
    Value<String>? jenisTampilan,
    Value<String?>? dariTemplate,
    Value<String?>? jamPengingat,
    Value<bool>? diarsipkan,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<String?>? deletedAt,
    Value<int>? rowid,
  }) {
    return TrackersCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      namaTracker: namaTracker ?? this.namaTracker,
      deskripsi: deskripsi ?? this.deskripsi,
      ikon: ikon ?? this.ikon,
      warna: warna ?? this.warna,
      satuan: satuan ?? this.satuan,
      frekuensi: frekuensi ?? this.frekuensi,
      jenisTampilan: jenisTampilan ?? this.jenisTampilan,
      dariTemplate: dariTemplate ?? this.dariTemplate,
      jamPengingat: jamPengingat ?? this.jamPengingat,
      diarsipkan: diarsipkan ?? this.diarsipkan,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (namaTracker.present) {
      map['nama_tracker'] = Variable<String>(namaTracker.value);
    }
    if (deskripsi.present) {
      map['deskripsi'] = Variable<String>(deskripsi.value);
    }
    if (ikon.present) {
      map['ikon'] = Variable<String>(ikon.value);
    }
    if (warna.present) {
      map['warna'] = Variable<String>(warna.value);
    }
    if (satuan.present) {
      map['satuan'] = Variable<String>(satuan.value);
    }
    if (frekuensi.present) {
      map['frekuensi'] = Variable<String>(frekuensi.value);
    }
    if (jenisTampilan.present) {
      map['jenis_tampilan'] = Variable<String>(jenisTampilan.value);
    }
    if (dariTemplate.present) {
      map['dari_template'] = Variable<String>(dariTemplate.value);
    }
    if (jamPengingat.present) {
      map['jam_pengingat'] = Variable<String>(jamPengingat.value);
    }
    if (diarsipkan.present) {
      map['diarsipkan'] = Variable<bool>(diarsipkan.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TrackersCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('namaTracker: $namaTracker, ')
          ..write('deskripsi: $deskripsi, ')
          ..write('ikon: $ikon, ')
          ..write('warna: $warna, ')
          ..write('satuan: $satuan, ')
          ..write('frekuensi: $frekuensi, ')
          ..write('jenisTampilan: $jenisTampilan, ')
          ..write('dariTemplate: $dariTemplate, ')
          ..write('jamPengingat: $jamPengingat, ')
          ..write('diarsipkan: $diarsipkan, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TrackerFieldsTable extends TrackerFields
    with TableInfo<$TrackerFieldsTable, TrackerField> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TrackerFieldsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _trackerIdMeta = const VerificationMeta(
    'trackerId',
  );
  @override
  late final GeneratedColumn<String> trackerId = GeneratedColumn<String>(
    'tracker_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES trackers (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 60,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tipeKolomMeta = const VerificationMeta(
    'tipeKolom',
  );
  @override
  late final GeneratedColumn<String> tipeKolom = GeneratedColumn<String>(
    'tipe_kolom',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 24),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _wajibMeta = const VerificationMeta('wajib');
  @override
  late final GeneratedColumn<bool> wajib = GeneratedColumn<bool>(
    'wajib',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("wajib" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _opsiMeta = const VerificationMeta('opsi');
  @override
  late final GeneratedColumn<String> opsi = GeneratedColumn<String>(
    'opsi',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nilaiDefaultMeta = const VerificationMeta(
    'nilaiDefault',
  );
  @override
  late final GeneratedColumn<String> nilaiDefault = GeneratedColumn<String>(
    'nilai_default',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 160),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nilaiMinimumMeta = const VerificationMeta(
    'nilaiMinimum',
  );
  @override
  late final GeneratedColumn<double> nilaiMinimum = GeneratedColumn<double>(
    'nilai_minimum',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nilaiMaksimumMeta = const VerificationMeta(
    'nilaiMaksimum',
  );
  @override
  late final GeneratedColumn<double> nilaiMaksimum = GeneratedColumn<double>(
    'nilai_maksimum',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _satuanMeta = const VerificationMeta('satuan');
  @override
  late final GeneratedColumn<String> satuan = GeneratedColumn<String>(
    'satuan',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 24),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _teksBantuanMeta = const VerificationMeta(
    'teksBantuan',
  );
  @override
  late final GeneratedColumn<String> teksBantuan = GeneratedColumn<String>(
    'teks_bantuan',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 160),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pesanKesalahanMeta = const VerificationMeta(
    'pesanKesalahan',
  );
  @override
  late final GeneratedColumn<String> pesanKesalahan = GeneratedColumn<String>(
    'pesan_kesalahan',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 160),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _urutanMeta = const VerificationMeta('urutan');
  @override
  late final GeneratedColumn<int> urutan = GeneratedColumn<int>(
    'urutan',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    trackerId,
    label,
    tipeKolom,
    wajib,
    opsi,
    nilaiDefault,
    nilaiMinimum,
    nilaiMaksimum,
    satuan,
    teksBantuan,
    pesanKesalahan,
    urutan,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tracker_fields';
  @override
  VerificationContext validateIntegrity(
    Insertable<TrackerField> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tracker_id')) {
      context.handle(
        _trackerIdMeta,
        trackerId.isAcceptableOrUnknown(data['tracker_id']!, _trackerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_trackerIdMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('tipe_kolom')) {
      context.handle(
        _tipeKolomMeta,
        tipeKolom.isAcceptableOrUnknown(data['tipe_kolom']!, _tipeKolomMeta),
      );
    } else if (isInserting) {
      context.missing(_tipeKolomMeta);
    }
    if (data.containsKey('wajib')) {
      context.handle(
        _wajibMeta,
        wajib.isAcceptableOrUnknown(data['wajib']!, _wajibMeta),
      );
    }
    if (data.containsKey('opsi')) {
      context.handle(
        _opsiMeta,
        opsi.isAcceptableOrUnknown(data['opsi']!, _opsiMeta),
      );
    }
    if (data.containsKey('nilai_default')) {
      context.handle(
        _nilaiDefaultMeta,
        nilaiDefault.isAcceptableOrUnknown(
          data['nilai_default']!,
          _nilaiDefaultMeta,
        ),
      );
    }
    if (data.containsKey('nilai_minimum')) {
      context.handle(
        _nilaiMinimumMeta,
        nilaiMinimum.isAcceptableOrUnknown(
          data['nilai_minimum']!,
          _nilaiMinimumMeta,
        ),
      );
    }
    if (data.containsKey('nilai_maksimum')) {
      context.handle(
        _nilaiMaksimumMeta,
        nilaiMaksimum.isAcceptableOrUnknown(
          data['nilai_maksimum']!,
          _nilaiMaksimumMeta,
        ),
      );
    }
    if (data.containsKey('satuan')) {
      context.handle(
        _satuanMeta,
        satuan.isAcceptableOrUnknown(data['satuan']!, _satuanMeta),
      );
    }
    if (data.containsKey('teks_bantuan')) {
      context.handle(
        _teksBantuanMeta,
        teksBantuan.isAcceptableOrUnknown(
          data['teks_bantuan']!,
          _teksBantuanMeta,
        ),
      );
    }
    if (data.containsKey('pesan_kesalahan')) {
      context.handle(
        _pesanKesalahanMeta,
        pesanKesalahan.isAcceptableOrUnknown(
          data['pesan_kesalahan']!,
          _pesanKesalahanMeta,
        ),
      );
    }
    if (data.containsKey('urutan')) {
      context.handle(
        _urutanMeta,
        urutan.isAcceptableOrUnknown(data['urutan']!, _urutanMeta),
      );
    } else if (isInserting) {
      context.missing(_urutanMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TrackerField map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TrackerField(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      trackerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tracker_id'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      tipeKolom: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipe_kolom'],
      )!,
      wajib: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}wajib'],
      )!,
      opsi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}opsi'],
      ),
      nilaiDefault: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nilai_default'],
      ),
      nilaiMinimum: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}nilai_minimum'],
      ),
      nilaiMaksimum: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}nilai_maksimum'],
      ),
      satuan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}satuan'],
      ),
      teksBantuan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}teks_bantuan'],
      ),
      pesanKesalahan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pesan_kesalahan'],
      ),
      urutan: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}urutan'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $TrackerFieldsTable createAlias(String alias) {
    return $TrackerFieldsTable(attachedDatabase, alias);
  }
}

class TrackerField extends DataClass implements Insertable<TrackerField> {
  final String id;
  final String trackerId;
  final String label;
  final String tipeKolom;
  final bool wajib;
  final String? opsi;
  final String? nilaiDefault;
  final double? nilaiMinimum;
  final double? nilaiMaksimum;
  final String? satuan;
  final String? teksBantuan;
  final String? pesanKesalahan;
  final int urutan;
  final String createdAt;
  final String updatedAt;
  const TrackerField({
    required this.id,
    required this.trackerId,
    required this.label,
    required this.tipeKolom,
    required this.wajib,
    this.opsi,
    this.nilaiDefault,
    this.nilaiMinimum,
    this.nilaiMaksimum,
    this.satuan,
    this.teksBantuan,
    this.pesanKesalahan,
    required this.urutan,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tracker_id'] = Variable<String>(trackerId);
    map['label'] = Variable<String>(label);
    map['tipe_kolom'] = Variable<String>(tipeKolom);
    map['wajib'] = Variable<bool>(wajib);
    if (!nullToAbsent || opsi != null) {
      map['opsi'] = Variable<String>(opsi);
    }
    if (!nullToAbsent || nilaiDefault != null) {
      map['nilai_default'] = Variable<String>(nilaiDefault);
    }
    if (!nullToAbsent || nilaiMinimum != null) {
      map['nilai_minimum'] = Variable<double>(nilaiMinimum);
    }
    if (!nullToAbsent || nilaiMaksimum != null) {
      map['nilai_maksimum'] = Variable<double>(nilaiMaksimum);
    }
    if (!nullToAbsent || satuan != null) {
      map['satuan'] = Variable<String>(satuan);
    }
    if (!nullToAbsent || teksBantuan != null) {
      map['teks_bantuan'] = Variable<String>(teksBantuan);
    }
    if (!nullToAbsent || pesanKesalahan != null) {
      map['pesan_kesalahan'] = Variable<String>(pesanKesalahan);
    }
    map['urutan'] = Variable<int>(urutan);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  TrackerFieldsCompanion toCompanion(bool nullToAbsent) {
    return TrackerFieldsCompanion(
      id: Value(id),
      trackerId: Value(trackerId),
      label: Value(label),
      tipeKolom: Value(tipeKolom),
      wajib: Value(wajib),
      opsi: opsi == null && nullToAbsent ? const Value.absent() : Value(opsi),
      nilaiDefault: nilaiDefault == null && nullToAbsent
          ? const Value.absent()
          : Value(nilaiDefault),
      nilaiMinimum: nilaiMinimum == null && nullToAbsent
          ? const Value.absent()
          : Value(nilaiMinimum),
      nilaiMaksimum: nilaiMaksimum == null && nullToAbsent
          ? const Value.absent()
          : Value(nilaiMaksimum),
      satuan: satuan == null && nullToAbsent
          ? const Value.absent()
          : Value(satuan),
      teksBantuan: teksBantuan == null && nullToAbsent
          ? const Value.absent()
          : Value(teksBantuan),
      pesanKesalahan: pesanKesalahan == null && nullToAbsent
          ? const Value.absent()
          : Value(pesanKesalahan),
      urutan: Value(urutan),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory TrackerField.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TrackerField(
      id: serializer.fromJson<String>(json['id']),
      trackerId: serializer.fromJson<String>(json['trackerId']),
      label: serializer.fromJson<String>(json['label']),
      tipeKolom: serializer.fromJson<String>(json['tipeKolom']),
      wajib: serializer.fromJson<bool>(json['wajib']),
      opsi: serializer.fromJson<String?>(json['opsi']),
      nilaiDefault: serializer.fromJson<String?>(json['nilaiDefault']),
      nilaiMinimum: serializer.fromJson<double?>(json['nilaiMinimum']),
      nilaiMaksimum: serializer.fromJson<double?>(json['nilaiMaksimum']),
      satuan: serializer.fromJson<String?>(json['satuan']),
      teksBantuan: serializer.fromJson<String?>(json['teksBantuan']),
      pesanKesalahan: serializer.fromJson<String?>(json['pesanKesalahan']),
      urutan: serializer.fromJson<int>(json['urutan']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'trackerId': serializer.toJson<String>(trackerId),
      'label': serializer.toJson<String>(label),
      'tipeKolom': serializer.toJson<String>(tipeKolom),
      'wajib': serializer.toJson<bool>(wajib),
      'opsi': serializer.toJson<String?>(opsi),
      'nilaiDefault': serializer.toJson<String?>(nilaiDefault),
      'nilaiMinimum': serializer.toJson<double?>(nilaiMinimum),
      'nilaiMaksimum': serializer.toJson<double?>(nilaiMaksimum),
      'satuan': serializer.toJson<String?>(satuan),
      'teksBantuan': serializer.toJson<String?>(teksBantuan),
      'pesanKesalahan': serializer.toJson<String?>(pesanKesalahan),
      'urutan': serializer.toJson<int>(urutan),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  TrackerField copyWith({
    String? id,
    String? trackerId,
    String? label,
    String? tipeKolom,
    bool? wajib,
    Value<String?> opsi = const Value.absent(),
    Value<String?> nilaiDefault = const Value.absent(),
    Value<double?> nilaiMinimum = const Value.absent(),
    Value<double?> nilaiMaksimum = const Value.absent(),
    Value<String?> satuan = const Value.absent(),
    Value<String?> teksBantuan = const Value.absent(),
    Value<String?> pesanKesalahan = const Value.absent(),
    int? urutan,
    String? createdAt,
    String? updatedAt,
  }) => TrackerField(
    id: id ?? this.id,
    trackerId: trackerId ?? this.trackerId,
    label: label ?? this.label,
    tipeKolom: tipeKolom ?? this.tipeKolom,
    wajib: wajib ?? this.wajib,
    opsi: opsi.present ? opsi.value : this.opsi,
    nilaiDefault: nilaiDefault.present ? nilaiDefault.value : this.nilaiDefault,
    nilaiMinimum: nilaiMinimum.present ? nilaiMinimum.value : this.nilaiMinimum,
    nilaiMaksimum: nilaiMaksimum.present
        ? nilaiMaksimum.value
        : this.nilaiMaksimum,
    satuan: satuan.present ? satuan.value : this.satuan,
    teksBantuan: teksBantuan.present ? teksBantuan.value : this.teksBantuan,
    pesanKesalahan: pesanKesalahan.present
        ? pesanKesalahan.value
        : this.pesanKesalahan,
    urutan: urutan ?? this.urutan,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  TrackerField copyWithCompanion(TrackerFieldsCompanion data) {
    return TrackerField(
      id: data.id.present ? data.id.value : this.id,
      trackerId: data.trackerId.present ? data.trackerId.value : this.trackerId,
      label: data.label.present ? data.label.value : this.label,
      tipeKolom: data.tipeKolom.present ? data.tipeKolom.value : this.tipeKolom,
      wajib: data.wajib.present ? data.wajib.value : this.wajib,
      opsi: data.opsi.present ? data.opsi.value : this.opsi,
      nilaiDefault: data.nilaiDefault.present
          ? data.nilaiDefault.value
          : this.nilaiDefault,
      nilaiMinimum: data.nilaiMinimum.present
          ? data.nilaiMinimum.value
          : this.nilaiMinimum,
      nilaiMaksimum: data.nilaiMaksimum.present
          ? data.nilaiMaksimum.value
          : this.nilaiMaksimum,
      satuan: data.satuan.present ? data.satuan.value : this.satuan,
      teksBantuan: data.teksBantuan.present
          ? data.teksBantuan.value
          : this.teksBantuan,
      pesanKesalahan: data.pesanKesalahan.present
          ? data.pesanKesalahan.value
          : this.pesanKesalahan,
      urutan: data.urutan.present ? data.urutan.value : this.urutan,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TrackerField(')
          ..write('id: $id, ')
          ..write('trackerId: $trackerId, ')
          ..write('label: $label, ')
          ..write('tipeKolom: $tipeKolom, ')
          ..write('wajib: $wajib, ')
          ..write('opsi: $opsi, ')
          ..write('nilaiDefault: $nilaiDefault, ')
          ..write('nilaiMinimum: $nilaiMinimum, ')
          ..write('nilaiMaksimum: $nilaiMaksimum, ')
          ..write('satuan: $satuan, ')
          ..write('teksBantuan: $teksBantuan, ')
          ..write('pesanKesalahan: $pesanKesalahan, ')
          ..write('urutan: $urutan, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    trackerId,
    label,
    tipeKolom,
    wajib,
    opsi,
    nilaiDefault,
    nilaiMinimum,
    nilaiMaksimum,
    satuan,
    teksBantuan,
    pesanKesalahan,
    urutan,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrackerField &&
          other.id == this.id &&
          other.trackerId == this.trackerId &&
          other.label == this.label &&
          other.tipeKolom == this.tipeKolom &&
          other.wajib == this.wajib &&
          other.opsi == this.opsi &&
          other.nilaiDefault == this.nilaiDefault &&
          other.nilaiMinimum == this.nilaiMinimum &&
          other.nilaiMaksimum == this.nilaiMaksimum &&
          other.satuan == this.satuan &&
          other.teksBantuan == this.teksBantuan &&
          other.pesanKesalahan == this.pesanKesalahan &&
          other.urutan == this.urutan &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class TrackerFieldsCompanion extends UpdateCompanion<TrackerField> {
  final Value<String> id;
  final Value<String> trackerId;
  final Value<String> label;
  final Value<String> tipeKolom;
  final Value<bool> wajib;
  final Value<String?> opsi;
  final Value<String?> nilaiDefault;
  final Value<double?> nilaiMinimum;
  final Value<double?> nilaiMaksimum;
  final Value<String?> satuan;
  final Value<String?> teksBantuan;
  final Value<String?> pesanKesalahan;
  final Value<int> urutan;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const TrackerFieldsCompanion({
    this.id = const Value.absent(),
    this.trackerId = const Value.absent(),
    this.label = const Value.absent(),
    this.tipeKolom = const Value.absent(),
    this.wajib = const Value.absent(),
    this.opsi = const Value.absent(),
    this.nilaiDefault = const Value.absent(),
    this.nilaiMinimum = const Value.absent(),
    this.nilaiMaksimum = const Value.absent(),
    this.satuan = const Value.absent(),
    this.teksBantuan = const Value.absent(),
    this.pesanKesalahan = const Value.absent(),
    this.urutan = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TrackerFieldsCompanion.insert({
    required String id,
    required String trackerId,
    required String label,
    required String tipeKolom,
    this.wajib = const Value.absent(),
    this.opsi = const Value.absent(),
    this.nilaiDefault = const Value.absent(),
    this.nilaiMinimum = const Value.absent(),
    this.nilaiMaksimum = const Value.absent(),
    this.satuan = const Value.absent(),
    this.teksBantuan = const Value.absent(),
    this.pesanKesalahan = const Value.absent(),
    required int urutan,
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       trackerId = Value(trackerId),
       label = Value(label),
       tipeKolom = Value(tipeKolom),
       urutan = Value(urutan),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<TrackerField> custom({
    Expression<String>? id,
    Expression<String>? trackerId,
    Expression<String>? label,
    Expression<String>? tipeKolom,
    Expression<bool>? wajib,
    Expression<String>? opsi,
    Expression<String>? nilaiDefault,
    Expression<double>? nilaiMinimum,
    Expression<double>? nilaiMaksimum,
    Expression<String>? satuan,
    Expression<String>? teksBantuan,
    Expression<String>? pesanKesalahan,
    Expression<int>? urutan,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (trackerId != null) 'tracker_id': trackerId,
      if (label != null) 'label': label,
      if (tipeKolom != null) 'tipe_kolom': tipeKolom,
      if (wajib != null) 'wajib': wajib,
      if (opsi != null) 'opsi': opsi,
      if (nilaiDefault != null) 'nilai_default': nilaiDefault,
      if (nilaiMinimum != null) 'nilai_minimum': nilaiMinimum,
      if (nilaiMaksimum != null) 'nilai_maksimum': nilaiMaksimum,
      if (satuan != null) 'satuan': satuan,
      if (teksBantuan != null) 'teks_bantuan': teksBantuan,
      if (pesanKesalahan != null) 'pesan_kesalahan': pesanKesalahan,
      if (urutan != null) 'urutan': urutan,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TrackerFieldsCompanion copyWith({
    Value<String>? id,
    Value<String>? trackerId,
    Value<String>? label,
    Value<String>? tipeKolom,
    Value<bool>? wajib,
    Value<String?>? opsi,
    Value<String?>? nilaiDefault,
    Value<double?>? nilaiMinimum,
    Value<double?>? nilaiMaksimum,
    Value<String?>? satuan,
    Value<String?>? teksBantuan,
    Value<String?>? pesanKesalahan,
    Value<int>? urutan,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<int>? rowid,
  }) {
    return TrackerFieldsCompanion(
      id: id ?? this.id,
      trackerId: trackerId ?? this.trackerId,
      label: label ?? this.label,
      tipeKolom: tipeKolom ?? this.tipeKolom,
      wajib: wajib ?? this.wajib,
      opsi: opsi ?? this.opsi,
      nilaiDefault: nilaiDefault ?? this.nilaiDefault,
      nilaiMinimum: nilaiMinimum ?? this.nilaiMinimum,
      nilaiMaksimum: nilaiMaksimum ?? this.nilaiMaksimum,
      satuan: satuan ?? this.satuan,
      teksBantuan: teksBantuan ?? this.teksBantuan,
      pesanKesalahan: pesanKesalahan ?? this.pesanKesalahan,
      urutan: urutan ?? this.urutan,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (trackerId.present) {
      map['tracker_id'] = Variable<String>(trackerId.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (tipeKolom.present) {
      map['tipe_kolom'] = Variable<String>(tipeKolom.value);
    }
    if (wajib.present) {
      map['wajib'] = Variable<bool>(wajib.value);
    }
    if (opsi.present) {
      map['opsi'] = Variable<String>(opsi.value);
    }
    if (nilaiDefault.present) {
      map['nilai_default'] = Variable<String>(nilaiDefault.value);
    }
    if (nilaiMinimum.present) {
      map['nilai_minimum'] = Variable<double>(nilaiMinimum.value);
    }
    if (nilaiMaksimum.present) {
      map['nilai_maksimum'] = Variable<double>(nilaiMaksimum.value);
    }
    if (satuan.present) {
      map['satuan'] = Variable<String>(satuan.value);
    }
    if (teksBantuan.present) {
      map['teks_bantuan'] = Variable<String>(teksBantuan.value);
    }
    if (pesanKesalahan.present) {
      map['pesan_kesalahan'] = Variable<String>(pesanKesalahan.value);
    }
    if (urutan.present) {
      map['urutan'] = Variable<int>(urutan.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TrackerFieldsCompanion(')
          ..write('id: $id, ')
          ..write('trackerId: $trackerId, ')
          ..write('label: $label, ')
          ..write('tipeKolom: $tipeKolom, ')
          ..write('wajib: $wajib, ')
          ..write('opsi: $opsi, ')
          ..write('nilaiDefault: $nilaiDefault, ')
          ..write('nilaiMinimum: $nilaiMinimum, ')
          ..write('nilaiMaksimum: $nilaiMaksimum, ')
          ..write('satuan: $satuan, ')
          ..write('teksBantuan: $teksBantuan, ')
          ..write('pesanKesalahan: $pesanKesalahan, ')
          ..write('urutan: $urutan, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TrackerRecordsTable extends TrackerRecords
    with TableInfo<$TrackerRecordsTable, TrackerRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TrackerRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _trackerIdMeta = const VerificationMeta(
    'trackerId',
  );
  @override
  late final GeneratedColumn<String> trackerId = GeneratedColumn<String>(
    'tracker_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES trackers (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _waktuMeta = const VerificationMeta('waktu');
  @override
  late final GeneratedColumn<String> waktu = GeneratedColumn<String>(
    'waktu',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _judulRingkasMeta = const VerificationMeta(
    'judulRingkas',
  );
  @override
  late final GeneratedColumn<String> judulRingkas = GeneratedColumn<String>(
    'judul_ringkas',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 120),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _catatanMeta = const VerificationMeta(
    'catatan',
  );
  @override
  late final GeneratedColumn<String> catatan = GeneratedColumn<String>(
    'catatan',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 500),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _favoritMeta = const VerificationMeta(
    'favorit',
  );
  @override
  late final GeneratedColumn<bool> favorit = GeneratedColumn<bool>(
    'favorit',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("favorit" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    trackerId,
    waktu,
    judulRingkas,
    catatan,
    favorit,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tracker_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<TrackerRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tracker_id')) {
      context.handle(
        _trackerIdMeta,
        trackerId.isAcceptableOrUnknown(data['tracker_id']!, _trackerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_trackerIdMeta);
    }
    if (data.containsKey('waktu')) {
      context.handle(
        _waktuMeta,
        waktu.isAcceptableOrUnknown(data['waktu']!, _waktuMeta),
      );
    } else if (isInserting) {
      context.missing(_waktuMeta);
    }
    if (data.containsKey('judul_ringkas')) {
      context.handle(
        _judulRingkasMeta,
        judulRingkas.isAcceptableOrUnknown(
          data['judul_ringkas']!,
          _judulRingkasMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_judulRingkasMeta);
    }
    if (data.containsKey('catatan')) {
      context.handle(
        _catatanMeta,
        catatan.isAcceptableOrUnknown(data['catatan']!, _catatanMeta),
      );
    }
    if (data.containsKey('favorit')) {
      context.handle(
        _favoritMeta,
        favorit.isAcceptableOrUnknown(data['favorit']!, _favoritMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TrackerRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TrackerRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      trackerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tracker_id'],
      )!,
      waktu: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}waktu'],
      )!,
      judulRingkas: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}judul_ringkas'],
      )!,
      catatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catatan'],
      ),
      favorit: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}favorit'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $TrackerRecordsTable createAlias(String alias) {
    return $TrackerRecordsTable(attachedDatabase, alias);
  }
}

class TrackerRecord extends DataClass implements Insertable<TrackerRecord> {
  final String id;
  final String trackerId;
  final String waktu;
  final String judulRingkas;
  final String? catatan;
  final bool favorit;
  final String createdAt;
  final String updatedAt;
  final String? deletedAt;
  const TrackerRecord({
    required this.id,
    required this.trackerId,
    required this.waktu,
    required this.judulRingkas,
    this.catatan,
    required this.favorit,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tracker_id'] = Variable<String>(trackerId);
    map['waktu'] = Variable<String>(waktu);
    map['judul_ringkas'] = Variable<String>(judulRingkas);
    if (!nullToAbsent || catatan != null) {
      map['catatan'] = Variable<String>(catatan);
    }
    map['favorit'] = Variable<bool>(favorit);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<String>(deletedAt);
    }
    return map;
  }

  TrackerRecordsCompanion toCompanion(bool nullToAbsent) {
    return TrackerRecordsCompanion(
      id: Value(id),
      trackerId: Value(trackerId),
      waktu: Value(waktu),
      judulRingkas: Value(judulRingkas),
      catatan: catatan == null && nullToAbsent
          ? const Value.absent()
          : Value(catatan),
      favorit: Value(favorit),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory TrackerRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TrackerRecord(
      id: serializer.fromJson<String>(json['id']),
      trackerId: serializer.fromJson<String>(json['trackerId']),
      waktu: serializer.fromJson<String>(json['waktu']),
      judulRingkas: serializer.fromJson<String>(json['judulRingkas']),
      catatan: serializer.fromJson<String?>(json['catatan']),
      favorit: serializer.fromJson<bool>(json['favorit']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
      deletedAt: serializer.fromJson<String?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'trackerId': serializer.toJson<String>(trackerId),
      'waktu': serializer.toJson<String>(waktu),
      'judulRingkas': serializer.toJson<String>(judulRingkas),
      'catatan': serializer.toJson<String?>(catatan),
      'favorit': serializer.toJson<bool>(favorit),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
      'deletedAt': serializer.toJson<String?>(deletedAt),
    };
  }

  TrackerRecord copyWith({
    String? id,
    String? trackerId,
    String? waktu,
    String? judulRingkas,
    Value<String?> catatan = const Value.absent(),
    bool? favorit,
    String? createdAt,
    String? updatedAt,
    Value<String?> deletedAt = const Value.absent(),
  }) => TrackerRecord(
    id: id ?? this.id,
    trackerId: trackerId ?? this.trackerId,
    waktu: waktu ?? this.waktu,
    judulRingkas: judulRingkas ?? this.judulRingkas,
    catatan: catatan.present ? catatan.value : this.catatan,
    favorit: favorit ?? this.favorit,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  TrackerRecord copyWithCompanion(TrackerRecordsCompanion data) {
    return TrackerRecord(
      id: data.id.present ? data.id.value : this.id,
      trackerId: data.trackerId.present ? data.trackerId.value : this.trackerId,
      waktu: data.waktu.present ? data.waktu.value : this.waktu,
      judulRingkas: data.judulRingkas.present
          ? data.judulRingkas.value
          : this.judulRingkas,
      catatan: data.catatan.present ? data.catatan.value : this.catatan,
      favorit: data.favorit.present ? data.favorit.value : this.favorit,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TrackerRecord(')
          ..write('id: $id, ')
          ..write('trackerId: $trackerId, ')
          ..write('waktu: $waktu, ')
          ..write('judulRingkas: $judulRingkas, ')
          ..write('catatan: $catatan, ')
          ..write('favorit: $favorit, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    trackerId,
    waktu,
    judulRingkas,
    catatan,
    favorit,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrackerRecord &&
          other.id == this.id &&
          other.trackerId == this.trackerId &&
          other.waktu == this.waktu &&
          other.judulRingkas == this.judulRingkas &&
          other.catatan == this.catatan &&
          other.favorit == this.favorit &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class TrackerRecordsCompanion extends UpdateCompanion<TrackerRecord> {
  final Value<String> id;
  final Value<String> trackerId;
  final Value<String> waktu;
  final Value<String> judulRingkas;
  final Value<String?> catatan;
  final Value<bool> favorit;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<String?> deletedAt;
  final Value<int> rowid;
  const TrackerRecordsCompanion({
    this.id = const Value.absent(),
    this.trackerId = const Value.absent(),
    this.waktu = const Value.absent(),
    this.judulRingkas = const Value.absent(),
    this.catatan = const Value.absent(),
    this.favorit = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TrackerRecordsCompanion.insert({
    required String id,
    required String trackerId,
    required String waktu,
    required String judulRingkas,
    this.catatan = const Value.absent(),
    this.favorit = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       trackerId = Value(trackerId),
       waktu = Value(waktu),
       judulRingkas = Value(judulRingkas),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<TrackerRecord> custom({
    Expression<String>? id,
    Expression<String>? trackerId,
    Expression<String>? waktu,
    Expression<String>? judulRingkas,
    Expression<String>? catatan,
    Expression<bool>? favorit,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<String>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (trackerId != null) 'tracker_id': trackerId,
      if (waktu != null) 'waktu': waktu,
      if (judulRingkas != null) 'judul_ringkas': judulRingkas,
      if (catatan != null) 'catatan': catatan,
      if (favorit != null) 'favorit': favorit,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TrackerRecordsCompanion copyWith({
    Value<String>? id,
    Value<String>? trackerId,
    Value<String>? waktu,
    Value<String>? judulRingkas,
    Value<String?>? catatan,
    Value<bool>? favorit,
    Value<String>? createdAt,
    Value<String>? updatedAt,
    Value<String?>? deletedAt,
    Value<int>? rowid,
  }) {
    return TrackerRecordsCompanion(
      id: id ?? this.id,
      trackerId: trackerId ?? this.trackerId,
      waktu: waktu ?? this.waktu,
      judulRingkas: judulRingkas ?? this.judulRingkas,
      catatan: catatan ?? this.catatan,
      favorit: favorit ?? this.favorit,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (trackerId.present) {
      map['tracker_id'] = Variable<String>(trackerId.value);
    }
    if (waktu.present) {
      map['waktu'] = Variable<String>(waktu.value);
    }
    if (judulRingkas.present) {
      map['judul_ringkas'] = Variable<String>(judulRingkas.value);
    }
    if (catatan.present) {
      map['catatan'] = Variable<String>(catatan.value);
    }
    if (favorit.present) {
      map['favorit'] = Variable<bool>(favorit.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TrackerRecordsCompanion(')
          ..write('id: $id, ')
          ..write('trackerId: $trackerId, ')
          ..write('waktu: $waktu, ')
          ..write('judulRingkas: $judulRingkas, ')
          ..write('catatan: $catatan, ')
          ..write('favorit: $favorit, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TrackerValuesTable extends TrackerValues
    with TableInfo<$TrackerValuesTable, TrackerValue> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TrackerValuesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recordIdMeta = const VerificationMeta(
    'recordId',
  );
  @override
  late final GeneratedColumn<String> recordId = GeneratedColumn<String>(
    'record_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES tracker_records (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _fieldIdMeta = const VerificationMeta(
    'fieldId',
  );
  @override
  late final GeneratedColumn<String> fieldId = GeneratedColumn<String>(
    'field_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES tracker_fields (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _nilaiTeksMeta = const VerificationMeta(
    'nilaiTeks',
  );
  @override
  late final GeneratedColumn<String> nilaiTeks = GeneratedColumn<String>(
    'nilai_teks',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nilaiAngkaMeta = const VerificationMeta(
    'nilaiAngka',
  );
  @override
  late final GeneratedColumn<double> nilaiAngka = GeneratedColumn<double>(
    'nilai_angka',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nilaiTanggalMeta = const VerificationMeta(
    'nilaiTanggal',
  );
  @override
  late final GeneratedColumn<String> nilaiTanggal = GeneratedColumn<String>(
    'nilai_tanggal',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nilaiBerkasMeta = const VerificationMeta(
    'nilaiBerkas',
  );
  @override
  late final GeneratedColumn<String> nilaiBerkas = GeneratedColumn<String>(
    'nilai_berkas',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 255),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nilaiBoolMeta = const VerificationMeta(
    'nilaiBool',
  );
  @override
  late final GeneratedColumn<bool> nilaiBool = GeneratedColumn<bool>(
    'nilai_bool',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("nilai_bool" IN (0, 1))',
    ),
  );
  static const VerificationMeta _nilaiJsonMeta = const VerificationMeta(
    'nilaiJson',
  );
  @override
  late final GeneratedColumn<String> nilaiJson = GeneratedColumn<String>(
    'nilai_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    recordId,
    fieldId,
    nilaiTeks,
    nilaiAngka,
    nilaiTanggal,
    nilaiBerkas,
    nilaiBool,
    nilaiJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tracker_values';
  @override
  VerificationContext validateIntegrity(
    Insertable<TrackerValue> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('record_id')) {
      context.handle(
        _recordIdMeta,
        recordId.isAcceptableOrUnknown(data['record_id']!, _recordIdMeta),
      );
    } else if (isInserting) {
      context.missing(_recordIdMeta);
    }
    if (data.containsKey('field_id')) {
      context.handle(
        _fieldIdMeta,
        fieldId.isAcceptableOrUnknown(data['field_id']!, _fieldIdMeta),
      );
    } else if (isInserting) {
      context.missing(_fieldIdMeta);
    }
    if (data.containsKey('nilai_teks')) {
      context.handle(
        _nilaiTeksMeta,
        nilaiTeks.isAcceptableOrUnknown(data['nilai_teks']!, _nilaiTeksMeta),
      );
    }
    if (data.containsKey('nilai_angka')) {
      context.handle(
        _nilaiAngkaMeta,
        nilaiAngka.isAcceptableOrUnknown(data['nilai_angka']!, _nilaiAngkaMeta),
      );
    }
    if (data.containsKey('nilai_tanggal')) {
      context.handle(
        _nilaiTanggalMeta,
        nilaiTanggal.isAcceptableOrUnknown(
          data['nilai_tanggal']!,
          _nilaiTanggalMeta,
        ),
      );
    }
    if (data.containsKey('nilai_berkas')) {
      context.handle(
        _nilaiBerkasMeta,
        nilaiBerkas.isAcceptableOrUnknown(
          data['nilai_berkas']!,
          _nilaiBerkasMeta,
        ),
      );
    }
    if (data.containsKey('nilai_bool')) {
      context.handle(
        _nilaiBoolMeta,
        nilaiBool.isAcceptableOrUnknown(data['nilai_bool']!, _nilaiBoolMeta),
      );
    }
    if (data.containsKey('nilai_json')) {
      context.handle(
        _nilaiJsonMeta,
        nilaiJson.isAcceptableOrUnknown(data['nilai_json']!, _nilaiJsonMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TrackerValue map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TrackerValue(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      recordId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}record_id'],
      )!,
      fieldId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}field_id'],
      )!,
      nilaiTeks: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nilai_teks'],
      ),
      nilaiAngka: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}nilai_angka'],
      ),
      nilaiTanggal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nilai_tanggal'],
      ),
      nilaiBerkas: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nilai_berkas'],
      ),
      nilaiBool: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}nilai_bool'],
      ),
      nilaiJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nilai_json'],
      ),
    );
  }

  @override
  $TrackerValuesTable createAlias(String alias) {
    return $TrackerValuesTable(attachedDatabase, alias);
  }
}

class TrackerValue extends DataClass implements Insertable<TrackerValue> {
  final String id;
  final String recordId;
  final String fieldId;
  final String? nilaiTeks;
  final double? nilaiAngka;
  final String? nilaiTanggal;
  final String? nilaiBerkas;
  final bool? nilaiBool;
  final String? nilaiJson;
  const TrackerValue({
    required this.id,
    required this.recordId,
    required this.fieldId,
    this.nilaiTeks,
    this.nilaiAngka,
    this.nilaiTanggal,
    this.nilaiBerkas,
    this.nilaiBool,
    this.nilaiJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['record_id'] = Variable<String>(recordId);
    map['field_id'] = Variable<String>(fieldId);
    if (!nullToAbsent || nilaiTeks != null) {
      map['nilai_teks'] = Variable<String>(nilaiTeks);
    }
    if (!nullToAbsent || nilaiAngka != null) {
      map['nilai_angka'] = Variable<double>(nilaiAngka);
    }
    if (!nullToAbsent || nilaiTanggal != null) {
      map['nilai_tanggal'] = Variable<String>(nilaiTanggal);
    }
    if (!nullToAbsent || nilaiBerkas != null) {
      map['nilai_berkas'] = Variable<String>(nilaiBerkas);
    }
    if (!nullToAbsent || nilaiBool != null) {
      map['nilai_bool'] = Variable<bool>(nilaiBool);
    }
    if (!nullToAbsent || nilaiJson != null) {
      map['nilai_json'] = Variable<String>(nilaiJson);
    }
    return map;
  }

  TrackerValuesCompanion toCompanion(bool nullToAbsent) {
    return TrackerValuesCompanion(
      id: Value(id),
      recordId: Value(recordId),
      fieldId: Value(fieldId),
      nilaiTeks: nilaiTeks == null && nullToAbsent
          ? const Value.absent()
          : Value(nilaiTeks),
      nilaiAngka: nilaiAngka == null && nullToAbsent
          ? const Value.absent()
          : Value(nilaiAngka),
      nilaiTanggal: nilaiTanggal == null && nullToAbsent
          ? const Value.absent()
          : Value(nilaiTanggal),
      nilaiBerkas: nilaiBerkas == null && nullToAbsent
          ? const Value.absent()
          : Value(nilaiBerkas),
      nilaiBool: nilaiBool == null && nullToAbsent
          ? const Value.absent()
          : Value(nilaiBool),
      nilaiJson: nilaiJson == null && nullToAbsent
          ? const Value.absent()
          : Value(nilaiJson),
    );
  }

  factory TrackerValue.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TrackerValue(
      id: serializer.fromJson<String>(json['id']),
      recordId: serializer.fromJson<String>(json['recordId']),
      fieldId: serializer.fromJson<String>(json['fieldId']),
      nilaiTeks: serializer.fromJson<String?>(json['nilaiTeks']),
      nilaiAngka: serializer.fromJson<double?>(json['nilaiAngka']),
      nilaiTanggal: serializer.fromJson<String?>(json['nilaiTanggal']),
      nilaiBerkas: serializer.fromJson<String?>(json['nilaiBerkas']),
      nilaiBool: serializer.fromJson<bool?>(json['nilaiBool']),
      nilaiJson: serializer.fromJson<String?>(json['nilaiJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'recordId': serializer.toJson<String>(recordId),
      'fieldId': serializer.toJson<String>(fieldId),
      'nilaiTeks': serializer.toJson<String?>(nilaiTeks),
      'nilaiAngka': serializer.toJson<double?>(nilaiAngka),
      'nilaiTanggal': serializer.toJson<String?>(nilaiTanggal),
      'nilaiBerkas': serializer.toJson<String?>(nilaiBerkas),
      'nilaiBool': serializer.toJson<bool?>(nilaiBool),
      'nilaiJson': serializer.toJson<String?>(nilaiJson),
    };
  }

  TrackerValue copyWith({
    String? id,
    String? recordId,
    String? fieldId,
    Value<String?> nilaiTeks = const Value.absent(),
    Value<double?> nilaiAngka = const Value.absent(),
    Value<String?> nilaiTanggal = const Value.absent(),
    Value<String?> nilaiBerkas = const Value.absent(),
    Value<bool?> nilaiBool = const Value.absent(),
    Value<String?> nilaiJson = const Value.absent(),
  }) => TrackerValue(
    id: id ?? this.id,
    recordId: recordId ?? this.recordId,
    fieldId: fieldId ?? this.fieldId,
    nilaiTeks: nilaiTeks.present ? nilaiTeks.value : this.nilaiTeks,
    nilaiAngka: nilaiAngka.present ? nilaiAngka.value : this.nilaiAngka,
    nilaiTanggal: nilaiTanggal.present ? nilaiTanggal.value : this.nilaiTanggal,
    nilaiBerkas: nilaiBerkas.present ? nilaiBerkas.value : this.nilaiBerkas,
    nilaiBool: nilaiBool.present ? nilaiBool.value : this.nilaiBool,
    nilaiJson: nilaiJson.present ? nilaiJson.value : this.nilaiJson,
  );
  TrackerValue copyWithCompanion(TrackerValuesCompanion data) {
    return TrackerValue(
      id: data.id.present ? data.id.value : this.id,
      recordId: data.recordId.present ? data.recordId.value : this.recordId,
      fieldId: data.fieldId.present ? data.fieldId.value : this.fieldId,
      nilaiTeks: data.nilaiTeks.present ? data.nilaiTeks.value : this.nilaiTeks,
      nilaiAngka: data.nilaiAngka.present
          ? data.nilaiAngka.value
          : this.nilaiAngka,
      nilaiTanggal: data.nilaiTanggal.present
          ? data.nilaiTanggal.value
          : this.nilaiTanggal,
      nilaiBerkas: data.nilaiBerkas.present
          ? data.nilaiBerkas.value
          : this.nilaiBerkas,
      nilaiBool: data.nilaiBool.present ? data.nilaiBool.value : this.nilaiBool,
      nilaiJson: data.nilaiJson.present ? data.nilaiJson.value : this.nilaiJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TrackerValue(')
          ..write('id: $id, ')
          ..write('recordId: $recordId, ')
          ..write('fieldId: $fieldId, ')
          ..write('nilaiTeks: $nilaiTeks, ')
          ..write('nilaiAngka: $nilaiAngka, ')
          ..write('nilaiTanggal: $nilaiTanggal, ')
          ..write('nilaiBerkas: $nilaiBerkas, ')
          ..write('nilaiBool: $nilaiBool, ')
          ..write('nilaiJson: $nilaiJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    recordId,
    fieldId,
    nilaiTeks,
    nilaiAngka,
    nilaiTanggal,
    nilaiBerkas,
    nilaiBool,
    nilaiJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrackerValue &&
          other.id == this.id &&
          other.recordId == this.recordId &&
          other.fieldId == this.fieldId &&
          other.nilaiTeks == this.nilaiTeks &&
          other.nilaiAngka == this.nilaiAngka &&
          other.nilaiTanggal == this.nilaiTanggal &&
          other.nilaiBerkas == this.nilaiBerkas &&
          other.nilaiBool == this.nilaiBool &&
          other.nilaiJson == this.nilaiJson);
}

class TrackerValuesCompanion extends UpdateCompanion<TrackerValue> {
  final Value<String> id;
  final Value<String> recordId;
  final Value<String> fieldId;
  final Value<String?> nilaiTeks;
  final Value<double?> nilaiAngka;
  final Value<String?> nilaiTanggal;
  final Value<String?> nilaiBerkas;
  final Value<bool?> nilaiBool;
  final Value<String?> nilaiJson;
  final Value<int> rowid;
  const TrackerValuesCompanion({
    this.id = const Value.absent(),
    this.recordId = const Value.absent(),
    this.fieldId = const Value.absent(),
    this.nilaiTeks = const Value.absent(),
    this.nilaiAngka = const Value.absent(),
    this.nilaiTanggal = const Value.absent(),
    this.nilaiBerkas = const Value.absent(),
    this.nilaiBool = const Value.absent(),
    this.nilaiJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TrackerValuesCompanion.insert({
    required String id,
    required String recordId,
    required String fieldId,
    this.nilaiTeks = const Value.absent(),
    this.nilaiAngka = const Value.absent(),
    this.nilaiTanggal = const Value.absent(),
    this.nilaiBerkas = const Value.absent(),
    this.nilaiBool = const Value.absent(),
    this.nilaiJson = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       recordId = Value(recordId),
       fieldId = Value(fieldId);
  static Insertable<TrackerValue> custom({
    Expression<String>? id,
    Expression<String>? recordId,
    Expression<String>? fieldId,
    Expression<String>? nilaiTeks,
    Expression<double>? nilaiAngka,
    Expression<String>? nilaiTanggal,
    Expression<String>? nilaiBerkas,
    Expression<bool>? nilaiBool,
    Expression<String>? nilaiJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (recordId != null) 'record_id': recordId,
      if (fieldId != null) 'field_id': fieldId,
      if (nilaiTeks != null) 'nilai_teks': nilaiTeks,
      if (nilaiAngka != null) 'nilai_angka': nilaiAngka,
      if (nilaiTanggal != null) 'nilai_tanggal': nilaiTanggal,
      if (nilaiBerkas != null) 'nilai_berkas': nilaiBerkas,
      if (nilaiBool != null) 'nilai_bool': nilaiBool,
      if (nilaiJson != null) 'nilai_json': nilaiJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TrackerValuesCompanion copyWith({
    Value<String>? id,
    Value<String>? recordId,
    Value<String>? fieldId,
    Value<String?>? nilaiTeks,
    Value<double?>? nilaiAngka,
    Value<String?>? nilaiTanggal,
    Value<String?>? nilaiBerkas,
    Value<bool?>? nilaiBool,
    Value<String?>? nilaiJson,
    Value<int>? rowid,
  }) {
    return TrackerValuesCompanion(
      id: id ?? this.id,
      recordId: recordId ?? this.recordId,
      fieldId: fieldId ?? this.fieldId,
      nilaiTeks: nilaiTeks ?? this.nilaiTeks,
      nilaiAngka: nilaiAngka ?? this.nilaiAngka,
      nilaiTanggal: nilaiTanggal ?? this.nilaiTanggal,
      nilaiBerkas: nilaiBerkas ?? this.nilaiBerkas,
      nilaiBool: nilaiBool ?? this.nilaiBool,
      nilaiJson: nilaiJson ?? this.nilaiJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (recordId.present) {
      map['record_id'] = Variable<String>(recordId.value);
    }
    if (fieldId.present) {
      map['field_id'] = Variable<String>(fieldId.value);
    }
    if (nilaiTeks.present) {
      map['nilai_teks'] = Variable<String>(nilaiTeks.value);
    }
    if (nilaiAngka.present) {
      map['nilai_angka'] = Variable<double>(nilaiAngka.value);
    }
    if (nilaiTanggal.present) {
      map['nilai_tanggal'] = Variable<String>(nilaiTanggal.value);
    }
    if (nilaiBerkas.present) {
      map['nilai_berkas'] = Variable<String>(nilaiBerkas.value);
    }
    if (nilaiBool.present) {
      map['nilai_bool'] = Variable<bool>(nilaiBool.value);
    }
    if (nilaiJson.present) {
      map['nilai_json'] = Variable<String>(nilaiJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TrackerValuesCompanion(')
          ..write('id: $id, ')
          ..write('recordId: $recordId, ')
          ..write('fieldId: $fieldId, ')
          ..write('nilaiTeks: $nilaiTeks, ')
          ..write('nilaiAngka: $nilaiAngka, ')
          ..write('nilaiTanggal: $nilaiTanggal, ')
          ..write('nilaiBerkas: $nilaiBerkas, ')
          ..write('nilaiBool: $nilaiBool, ')
          ..write('nilaiJson: $nilaiJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UsersTable users = $UsersTable(this);
  late final $WalletsTable wallets = $WalletsTable(this);
  late final $CategoriesTable categories = $CategoriesTable(this);
  late final $BudgetsTable budgets = $BudgetsTable(this);
  late final $TransactionsTable transactions = $TransactionsTable(this);
  late final $SchedulesTable schedules = $SchedulesTable(this);
  late final $GoalsTable goals = $GoalsTable(this);
  late final $NotificationsTable notifications = $NotificationsTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  late final $TrackersTable trackers = $TrackersTable(this);
  late final $TrackerFieldsTable trackerFields = $TrackerFieldsTable(this);
  late final $TrackerRecordsTable trackerRecords = $TrackerRecordsTable(this);
  late final $TrackerValuesTable trackerValues = $TrackerValuesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    users,
    wallets,
    categories,
    budgets,
    transactions,
    schedules,
    goals,
    notifications,
    appSettings,
    trackers,
    trackerFields,
    trackerRecords,
    trackerValues,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'trackers',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('tracker_fields', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'trackers',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('tracker_records', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'tracker_records',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('tracker_values', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'tracker_fields',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('tracker_values', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$UsersTableCreateCompanionBuilder = UsersCompanion Function({
  required String id,
  required String nama,
  Value<String?> email,
  Value<String?> programStudi,
  Value<int?> semester,
  Value<String?> foto,
  required String hashPin,
  required String saltPin,
  Value<bool> biometrikAktif,
  Value<String> mataUang,
  required String createdAt,
  required String updatedAt,
  Value<String?> deletedAt,
  Value<int> rowid,
});
typedef $$UsersTableUpdateCompanionBuilder = UsersCompanion Function({
  Value<String> id,
  Value<String> nama,
  Value<String?> email,
  Value<String?> programStudi,
  Value<int?> semester,
  Value<String?> foto,
  Value<String> hashPin,
  Value<String> saltPin,
  Value<bool> biometrikAktif,
  Value<String> mataUang,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<String?> deletedAt,
  Value<int> rowid,
});

final class $$UsersTableReferences
    extends BaseReferences<_$AppDatabase, $UsersTable, User> {
  $$UsersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$WalletsTable, List<Wallet>> _walletsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.wallets,
    aliasName: 'users__id__wallets__user_id',
  );

  $$WalletsTableProcessedTableManager get walletsRefs {
    final manager = $$WalletsTableTableManager(
      $_db,
      $_db.wallets,
    ).filter((f) => f.userId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_walletsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CategoriesTable, List<Category>>
  _categoriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.categories,
    aliasName: 'users__id__categories__user_id',
  );

  $$CategoriesTableProcessedTableManager get categoriesRefs {
    final manager = $$CategoriesTableTableManager(
      $_db,
      $_db.categories,
    ).filter((f) => f.userId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_categoriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$BudgetsTable, List<Budget>> _budgetsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.budgets,
    aliasName: 'users__id__budgets__user_id',
  );

  $$BudgetsTableProcessedTableManager get budgetsRefs {
    final manager = $$BudgetsTableTableManager(
      $_db,
      $_db.budgets,
    ).filter((f) => f.userId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_budgetsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TransactionsTable, List<Transaction>>
  _transactionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.transactions,
    aliasName: 'users__id__transactions__user_id',
  );

  $$TransactionsTableProcessedTableManager get transactionsRefs {
    final manager = $$TransactionsTableTableManager(
      $_db,
      $_db.transactions,
    ).filter((f) => f.userId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_transactionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SchedulesTable, List<Schedule>>
  _schedulesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.schedules,
    aliasName: 'users__id__schedules__user_id',
  );

  $$SchedulesTableProcessedTableManager get schedulesRefs {
    final manager = $$SchedulesTableTableManager(
      $_db,
      $_db.schedules,
    ).filter((f) => f.userId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_schedulesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$GoalsTable, List<Goal>> _goalsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.goals,
    aliasName: 'users__id__goals__user_id',
  );

  $$GoalsTableProcessedTableManager get goalsRefs {
    final manager = $$GoalsTableTableManager(
      $_db,
      $_db.goals,
    ).filter((f) => f.userId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_goalsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$NotificationsTable, List<Notification>>
  _notificationsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.notifications,
    aliasName: 'users__id__notifications__user_id',
  );

  $$NotificationsTableProcessedTableManager get notificationsRefs {
    final manager = $$NotificationsTableTableManager(
      $_db,
      $_db.notifications,
    ).filter((f) => f.userId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_notificationsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TrackersTable, List<Tracker>> _trackersRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.trackers,
    aliasName: 'users__id__trackers__user_id',
  );

  $$TrackersTableProcessedTableManager get trackersRefs {
    final manager = $$TrackersTableTableManager(
      $_db,
      $_db.trackers,
    ).filter((f) => f.userId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_trackersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$UsersTableFilterComposer extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableFilterComposer({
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

  ColumnFilters<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get programStudi => $composableBuilder(
    column: $table.programStudi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get semester => $composableBuilder(
    column: $table.semester,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get foto => $composableBuilder(
    column: $table.foto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hashPin => $composableBuilder(
    column: $table.hashPin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get saltPin => $composableBuilder(
    column: $table.saltPin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get biometrikAktif => $composableBuilder(
    column: $table.biometrikAktif,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mataUang => $composableBuilder(
    column: $table.mataUang,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> walletsRefs(
    Expression<bool> Function($$WalletsTableFilterComposer f) f,
  ) {
    final $$WalletsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.wallets,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WalletsTableFilterComposer(
            $db: $db,
            $table: $db.wallets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> categoriesRefs(
    Expression<bool> Function($$CategoriesTableFilterComposer f) f,
  ) {
    final $$CategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableFilterComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> budgetsRefs(
    Expression<bool> Function($$BudgetsTableFilterComposer f) f,
  ) {
    final $$BudgetsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.budgets,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BudgetsTableFilterComposer(
            $db: $db,
            $table: $db.budgets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> transactionsRefs(
    Expression<bool> Function($$TransactionsTableFilterComposer f) f,
  ) {
    final $$TransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableFilterComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> schedulesRefs(
    Expression<bool> Function($$SchedulesTableFilterComposer f) f,
  ) {
    final $$SchedulesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.schedules,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SchedulesTableFilterComposer(
            $db: $db,
            $table: $db.schedules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> goalsRefs(
    Expression<bool> Function($$GoalsTableFilterComposer f) f,
  ) {
    final $$GoalsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.goals,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GoalsTableFilterComposer(
            $db: $db,
            $table: $db.goals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> notificationsRefs(
    Expression<bool> Function($$NotificationsTableFilterComposer f) f,
  ) {
    final $$NotificationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.notifications,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NotificationsTableFilterComposer(
            $db: $db,
            $table: $db.notifications,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> trackersRefs(
    Expression<bool> Function($$TrackersTableFilterComposer f) f,
  ) {
    final $$TrackersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.trackers,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrackersTableFilterComposer(
            $db: $db,
            $table: $db.trackers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$UsersTableOrderingComposer
    extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableOrderingComposer({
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

  ColumnOrderings<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get programStudi => $composableBuilder(
    column: $table.programStudi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get semester => $composableBuilder(
    column: $table.semester,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get foto => $composableBuilder(
    column: $table.foto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hashPin => $composableBuilder(
    column: $table.hashPin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get saltPin => $composableBuilder(
    column: $table.saltPin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get biometrikAktif => $composableBuilder(
    column: $table.biometrikAktif,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mataUang => $composableBuilder(
    column: $table.mataUang,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UsersTableAnnotationComposer
    extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nama =>
      $composableBuilder(column: $table.nama, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get programStudi => $composableBuilder(
    column: $table.programStudi,
    builder: (column) => column,
  );

  GeneratedColumn<int> get semester =>
      $composableBuilder(column: $table.semester, builder: (column) => column);

  GeneratedColumn<String> get foto =>
      $composableBuilder(column: $table.foto, builder: (column) => column);

  GeneratedColumn<String> get hashPin =>
      $composableBuilder(column: $table.hashPin, builder: (column) => column);

  GeneratedColumn<String> get saltPin =>
      $composableBuilder(column: $table.saltPin, builder: (column) => column);

  GeneratedColumn<bool> get biometrikAktif => $composableBuilder(
    column: $table.biometrikAktif,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mataUang =>
      $composableBuilder(column: $table.mataUang, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  Expression<T> walletsRefs<T extends Object>(
    Expression<T> Function($$WalletsTableAnnotationComposer a) f,
  ) {
    final $$WalletsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.wallets,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WalletsTableAnnotationComposer(
            $db: $db,
            $table: $db.wallets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> categoriesRefs<T extends Object>(
    Expression<T> Function($$CategoriesTableAnnotationComposer a) f,
  ) {
    final $$CategoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> budgetsRefs<T extends Object>(
    Expression<T> Function($$BudgetsTableAnnotationComposer a) f,
  ) {
    final $$BudgetsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.budgets,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BudgetsTableAnnotationComposer(
            $db: $db,
            $table: $db.budgets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> transactionsRefs<T extends Object>(
    Expression<T> Function($$TransactionsTableAnnotationComposer a) f,
  ) {
    final $$TransactionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableAnnotationComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> schedulesRefs<T extends Object>(
    Expression<T> Function($$SchedulesTableAnnotationComposer a) f,
  ) {
    final $$SchedulesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.schedules,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SchedulesTableAnnotationComposer(
            $db: $db,
            $table: $db.schedules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> goalsRefs<T extends Object>(
    Expression<T> Function($$GoalsTableAnnotationComposer a) f,
  ) {
    final $$GoalsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.goals,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GoalsTableAnnotationComposer(
            $db: $db,
            $table: $db.goals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> notificationsRefs<T extends Object>(
    Expression<T> Function($$NotificationsTableAnnotationComposer a) f,
  ) {
    final $$NotificationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.notifications,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NotificationsTableAnnotationComposer(
            $db: $db,
            $table: $db.notifications,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> trackersRefs<T extends Object>(
    Expression<T> Function($$TrackersTableAnnotationComposer a) f,
  ) {
    final $$TrackersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.trackers,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrackersTableAnnotationComposer(
            $db: $db,
            $table: $db.trackers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$UsersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UsersTable,
          User,
          $$UsersTableFilterComposer,
          $$UsersTableOrderingComposer,
          $$UsersTableAnnotationComposer,
          $$UsersTableCreateCompanionBuilder,
          $$UsersTableUpdateCompanionBuilder,
          (User, $$UsersTableReferences),
          User,
          PrefetchHooks Function({
            bool walletsRefs,
            bool categoriesRefs,
            bool budgetsRefs,
            bool transactionsRefs,
            bool schedulesRefs,
            bool goalsRefs,
            bool notificationsRefs,
            bool trackersRefs,
          })
        > {
  $$UsersTableTableManager(_$AppDatabase db, $UsersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UsersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UsersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UsersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> nama = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> programStudi = const Value.absent(),
                Value<int?> semester = const Value.absent(),
                Value<String?> foto = const Value.absent(),
                Value<String> hashPin = const Value.absent(),
                Value<String> saltPin = const Value.absent(),
                Value<bool> biometrikAktif = const Value.absent(),
                Value<String> mataUang = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UsersCompanion(
                id: id,
                nama: nama,
                email: email,
                programStudi: programStudi,
                semester: semester,
                foto: foto,
                hashPin: hashPin,
                saltPin: saltPin,
                biometrikAktif: biometrikAktif,
                mataUang: mataUang,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String nama,
                Value<String?> email = const Value.absent(),
                Value<String?> programStudi = const Value.absent(),
                Value<int?> semester = const Value.absent(),
                Value<String?> foto = const Value.absent(),
                required String hashPin,
                required String saltPin,
                Value<bool> biometrikAktif = const Value.absent(),
                Value<String> mataUang = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UsersCompanion.insert(
                id: id,
                nama: nama,
                email: email,
                programStudi: programStudi,
                semester: semester,
                foto: foto,
                hashPin: hashPin,
                saltPin: saltPin,
                biometrikAktif: biometrikAktif,
                mataUang: mataUang,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UsersTable, User>(table),
                  $$UsersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                walletsRefs = false,
                categoriesRefs = false,
                budgetsRefs = false,
                transactionsRefs = false,
                schedulesRefs = false,
                goalsRefs = false,
                notificationsRefs = false,
                trackersRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (walletsRefs) db.wallets,
                    if (categoriesRefs) db.categories,
                    if (budgetsRefs) db.budgets,
                    if (transactionsRefs) db.transactions,
                    if (schedulesRefs) db.schedules,
                    if (goalsRefs) db.goals,
                    if (notificationsRefs) db.notifications,
                    if (trackersRefs) db.trackers,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (walletsRefs)
                        await $_getPrefetchedDataByColumns<
                          User,
                          $UsersTable,
                          Wallet,
                          $WalletsTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._walletsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(db, table, p0).walletsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'user_id',
                          typedResults: items,
                        ),
                      if (categoriesRefs)
                        await $_getPrefetchedDataByColumns<
                          User,
                          $UsersTable,
                          Category,
                          $CategoriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._categoriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).categoriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'user_id',
                          typedResults: items,
                        ),
                      if (budgetsRefs)
                        await $_getPrefetchedDataByColumns<
                          User,
                          $UsersTable,
                          Budget,
                          $BudgetsTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._budgetsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(db, table, p0).budgetsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'user_id',
                          typedResults: items,
                        ),
                      if (transactionsRefs)
                        await $_getPrefetchedDataByColumns<
                          User,
                          $UsersTable,
                          Transaction,
                          $TransactionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._transactionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).transactionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'user_id',
                          typedResults: items,
                        ),
                      if (schedulesRefs)
                        await $_getPrefetchedDataByColumns<
                          User,
                          $UsersTable,
                          Schedule,
                          $SchedulesTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._schedulesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).schedulesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'user_id',
                          typedResults: items,
                        ),
                      if (goalsRefs)
                        await $_getPrefetchedDataByColumns<
                          User,
                          $UsersTable,
                          Goal,
                          $GoalsTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._goalsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(db, table, p0).goalsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'user_id',
                          typedResults: items,
                        ),
                      if (notificationsRefs)
                        await $_getPrefetchedDataByColumns<
                          User,
                          $UsersTable,
                          Notification,
                          $NotificationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._notificationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).notificationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'user_id',
                          typedResults: items,
                        ),
                      if (trackersRefs)
                        await $_getPrefetchedDataByColumns<
                          User,
                          $UsersTable,
                          Tracker,
                          $TrackersTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._trackersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).trackersRefs,
                          currentColumn: 'id',
                          referencedColumn: 'user_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$UsersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UsersTable,
      User,
      $$UsersTableFilterComposer,
      $$UsersTableOrderingComposer,
      $$UsersTableAnnotationComposer,
      $$UsersTableCreateCompanionBuilder,
      $$UsersTableUpdateCompanionBuilder,
      (User, $$UsersTableReferences),
      User,
      PrefetchHooks Function({
        bool walletsRefs,
        bool categoriesRefs,
        bool budgetsRefs,
        bool transactionsRefs,
        bool schedulesRefs,
        bool goalsRefs,
        bool notificationsRefs,
        bool trackersRefs,
      })
    >;
typedef $$WalletsTableCreateCompanionBuilder = WalletsCompanion Function({
  required String id,
  required String userId,
  required String namaDompet,
  required String jenis,
  Value<double> saldoAwal,
  Value<String?> ikon,
  Value<String?> warna,
  Value<bool> diarsipkan,
  required String createdAt,
  required String updatedAt,
  Value<String?> deletedAt,
  Value<int> rowid,
});
typedef $$WalletsTableUpdateCompanionBuilder = WalletsCompanion Function({
  Value<String> id,
  Value<String> userId,
  Value<String> namaDompet,
  Value<String> jenis,
  Value<double> saldoAwal,
  Value<String?> ikon,
  Value<String?> warna,
  Value<bool> diarsipkan,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<String?> deletedAt,
  Value<int> rowid,
});

final class $$WalletsTableReferences
    extends BaseReferences<_$AppDatabase, $WalletsTable, Wallet> {
  $$WalletsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UsersTable _userIdTable(_$AppDatabase db) =>
      db.users.createAlias('wallets__user_id__users__id');

  $$UsersTableProcessedTableManager get userId {
    final $_column = $_itemColumn<String>('user_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_userIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$TransactionsTable, List<Transaction>>
  _transactionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.transactions,
    aliasName: 'wallets__id__transactions__wallet_id',
  );

  $$TransactionsTableProcessedTableManager get transactionsRefs {
    final manager = $$TransactionsTableTableManager(
      $_db,
      $_db.transactions,
    ).filter((f) => f.walletId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_transactionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$WalletsTableFilterComposer
    extends Composer<_$AppDatabase, $WalletsTable> {
  $$WalletsTableFilterComposer({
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

  ColumnFilters<String> get namaDompet => $composableBuilder(
    column: $table.namaDompet,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get jenis => $composableBuilder(
    column: $table.jenis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get saldoAwal => $composableBuilder(
    column: $table.saldoAwal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ikon => $composableBuilder(
    column: $table.ikon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get warna => $composableBuilder(
    column: $table.warna,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get diarsipkan => $composableBuilder(
    column: $table.diarsipkan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$UsersTableFilterComposer get userId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> transactionsRefs(
    Expression<bool> Function($$TransactionsTableFilterComposer f) f,
  ) {
    final $$TransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.walletId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableFilterComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$WalletsTableOrderingComposer
    extends Composer<_$AppDatabase, $WalletsTable> {
  $$WalletsTableOrderingComposer({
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

  ColumnOrderings<String> get namaDompet => $composableBuilder(
    column: $table.namaDompet,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get jenis => $composableBuilder(
    column: $table.jenis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get saldoAwal => $composableBuilder(
    column: $table.saldoAwal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ikon => $composableBuilder(
    column: $table.ikon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get warna => $composableBuilder(
    column: $table.warna,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get diarsipkan => $composableBuilder(
    column: $table.diarsipkan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsersTableOrderingComposer get userId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WalletsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WalletsTable> {
  $$WalletsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get namaDompet => $composableBuilder(
    column: $table.namaDompet,
    builder: (column) => column,
  );

  GeneratedColumn<String> get jenis =>
      $composableBuilder(column: $table.jenis, builder: (column) => column);

  GeneratedColumn<double> get saldoAwal =>
      $composableBuilder(column: $table.saldoAwal, builder: (column) => column);

  GeneratedColumn<String> get ikon =>
      $composableBuilder(column: $table.ikon, builder: (column) => column);

  GeneratedColumn<String> get warna =>
      $composableBuilder(column: $table.warna, builder: (column) => column);

  GeneratedColumn<bool> get diarsipkan => $composableBuilder(
    column: $table.diarsipkan,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  $$UsersTableAnnotationComposer get userId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> transactionsRefs<T extends Object>(
    Expression<T> Function($$TransactionsTableAnnotationComposer a) f,
  ) {
    final $$TransactionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.walletId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableAnnotationComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$WalletsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WalletsTable,
          Wallet,
          $$WalletsTableFilterComposer,
          $$WalletsTableOrderingComposer,
          $$WalletsTableAnnotationComposer,
          $$WalletsTableCreateCompanionBuilder,
          $$WalletsTableUpdateCompanionBuilder,
          (Wallet, $$WalletsTableReferences),
          Wallet,
          PrefetchHooks Function({bool userId, bool transactionsRefs})
        > {
  $$WalletsTableTableManager(_$AppDatabase db, $WalletsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WalletsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WalletsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WalletsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> namaDompet = const Value.absent(),
                Value<String> jenis = const Value.absent(),
                Value<double> saldoAwal = const Value.absent(),
                Value<String?> ikon = const Value.absent(),
                Value<String?> warna = const Value.absent(),
                Value<bool> diarsipkan = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WalletsCompanion(
                id: id,
                userId: userId,
                namaDompet: namaDompet,
                jenis: jenis,
                saldoAwal: saldoAwal,
                ikon: ikon,
                warna: warna,
                diarsipkan: diarsipkan,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String namaDompet,
                required String jenis,
                Value<double> saldoAwal = const Value.absent(),
                Value<String?> ikon = const Value.absent(),
                Value<String?> warna = const Value.absent(),
                Value<bool> diarsipkan = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WalletsCompanion.insert(
                id: id,
                userId: userId,
                namaDompet: namaDompet,
                jenis: jenis,
                saldoAwal: saldoAwal,
                ikon: ikon,
                warna: warna,
                diarsipkan: diarsipkan,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WalletsTable, Wallet>(table),
                  $$WalletsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({userId = false, transactionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (transactionsRefs) db.transactions],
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
                    if (userId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.userId,
                        referencedTable: $$WalletsTableReferences._userIdTable(
                          db,
                        ),
                        referencedColumn: $$WalletsTableReferences
                            ._userIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (transactionsRefs)
                    await $_getPrefetchedDataByColumns<
                      Wallet,
                      $WalletsTable,
                      Transaction,
                      $TransactionsTable
                    >(
                      currentTable: table,
                      referencedTable: $$WalletsTableReferences
                          ._transactionsRefsTable(db),
                      managerFromTypedResult: (p0) => $$WalletsTableReferences(
                        db,
                        table,
                        p0,
                      ).transactionsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'wallet_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$WalletsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WalletsTable,
      Wallet,
      $$WalletsTableFilterComposer,
      $$WalletsTableOrderingComposer,
      $$WalletsTableAnnotationComposer,
      $$WalletsTableCreateCompanionBuilder,
      $$WalletsTableUpdateCompanionBuilder,
      (Wallet, $$WalletsTableReferences),
      Wallet,
      PrefetchHooks Function({bool userId, bool transactionsRefs})
    >;
typedef $$CategoriesTableCreateCompanionBuilder = CategoriesCompanion Function({
  required String id,
  required String userId,
  required String namaKategori,
  required String tipe,
  Value<String?> ikon,
  Value<String?> warna,
  Value<String?> idInduk,
  Value<int> urutan,
  Value<bool> bawaan,
  Value<bool> diarsipkan,
  required String createdAt,
  required String updatedAt,
  Value<String?> deletedAt,
  Value<int> rowid,
});
typedef $$CategoriesTableUpdateCompanionBuilder = CategoriesCompanion Function({
  Value<String> id,
  Value<String> userId,
  Value<String> namaKategori,
  Value<String> tipe,
  Value<String?> ikon,
  Value<String?> warna,
  Value<String?> idInduk,
  Value<int> urutan,
  Value<bool> bawaan,
  Value<bool> diarsipkan,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<String?> deletedAt,
  Value<int> rowid,
});

final class $$CategoriesTableReferences
    extends BaseReferences<_$AppDatabase, $CategoriesTable, Category> {
  $$CategoriesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UsersTable _userIdTable(_$AppDatabase db) =>
      db.users.createAlias('categories__user_id__users__id');

  $$UsersTableProcessedTableManager get userId {
    final $_column = $_itemColumn<String>('user_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_userIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$BudgetsTable, List<Budget>> _budgetsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.budgets,
    aliasName: 'categories__id__budgets__category_id',
  );

  $$BudgetsTableProcessedTableManager get budgetsRefs {
    final manager = $$BudgetsTableTableManager(
      $_db,
      $_db.budgets,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_budgetsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TransactionsTable, List<Transaction>>
  _transactionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.transactions,
    aliasName: 'categories__id__transactions__category_id',
  );

  $$TransactionsTableProcessedTableManager get transactionsRefs {
    final manager = $$TransactionsTableTableManager(
      $_db,
      $_db.transactions,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_transactionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableFilterComposer({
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

  ColumnFilters<String> get namaKategori => $composableBuilder(
    column: $table.namaKategori,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipe => $composableBuilder(
    column: $table.tipe,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ikon => $composableBuilder(
    column: $table.ikon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get warna => $composableBuilder(
    column: $table.warna,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idInduk => $composableBuilder(
    column: $table.idInduk,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get urutan => $composableBuilder(
    column: $table.urutan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get bawaan => $composableBuilder(
    column: $table.bawaan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get diarsipkan => $composableBuilder(
    column: $table.diarsipkan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$UsersTableFilterComposer get userId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> budgetsRefs(
    Expression<bool> Function($$BudgetsTableFilterComposer f) f,
  ) {
    final $$BudgetsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.budgets,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BudgetsTableFilterComposer(
            $db: $db,
            $table: $db.budgets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> transactionsRefs(
    Expression<bool> Function($$TransactionsTableFilterComposer f) f,
  ) {
    final $$TransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableFilterComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableOrderingComposer({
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

  ColumnOrderings<String> get namaKategori => $composableBuilder(
    column: $table.namaKategori,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipe => $composableBuilder(
    column: $table.tipe,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ikon => $composableBuilder(
    column: $table.ikon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get warna => $composableBuilder(
    column: $table.warna,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idInduk => $composableBuilder(
    column: $table.idInduk,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get urutan => $composableBuilder(
    column: $table.urutan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get bawaan => $composableBuilder(
    column: $table.bawaan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get diarsipkan => $composableBuilder(
    column: $table.diarsipkan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsersTableOrderingComposer get userId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get namaKategori => $composableBuilder(
    column: $table.namaKategori,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tipe =>
      $composableBuilder(column: $table.tipe, builder: (column) => column);

  GeneratedColumn<String> get ikon =>
      $composableBuilder(column: $table.ikon, builder: (column) => column);

  GeneratedColumn<String> get warna =>
      $composableBuilder(column: $table.warna, builder: (column) => column);

  GeneratedColumn<String> get idInduk =>
      $composableBuilder(column: $table.idInduk, builder: (column) => column);

  GeneratedColumn<int> get urutan =>
      $composableBuilder(column: $table.urutan, builder: (column) => column);

  GeneratedColumn<bool> get bawaan =>
      $composableBuilder(column: $table.bawaan, builder: (column) => column);

  GeneratedColumn<bool> get diarsipkan => $composableBuilder(
    column: $table.diarsipkan,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  $$UsersTableAnnotationComposer get userId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> budgetsRefs<T extends Object>(
    Expression<T> Function($$BudgetsTableAnnotationComposer a) f,
  ) {
    final $$BudgetsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.budgets,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BudgetsTableAnnotationComposer(
            $db: $db,
            $table: $db.budgets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> transactionsRefs<T extends Object>(
    Expression<T> Function($$TransactionsTableAnnotationComposer a) f,
  ) {
    final $$TransactionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableAnnotationComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CategoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CategoriesTable,
          Category,
          $$CategoriesTableFilterComposer,
          $$CategoriesTableOrderingComposer,
          $$CategoriesTableAnnotationComposer,
          $$CategoriesTableCreateCompanionBuilder,
          $$CategoriesTableUpdateCompanionBuilder,
          (Category, $$CategoriesTableReferences),
          Category,
          PrefetchHooks Function({
            bool userId,
            bool budgetsRefs,
            bool transactionsRefs,
          })
        > {
  $$CategoriesTableTableManager(_$AppDatabase db, $CategoriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> namaKategori = const Value.absent(),
                Value<String> tipe = const Value.absent(),
                Value<String?> ikon = const Value.absent(),
                Value<String?> warna = const Value.absent(),
                Value<String?> idInduk = const Value.absent(),
                Value<int> urutan = const Value.absent(),
                Value<bool> bawaan = const Value.absent(),
                Value<bool> diarsipkan = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CategoriesCompanion(
                id: id,
                userId: userId,
                namaKategori: namaKategori,
                tipe: tipe,
                ikon: ikon,
                warna: warna,
                idInduk: idInduk,
                urutan: urutan,
                bawaan: bawaan,
                diarsipkan: diarsipkan,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String namaKategori,
                required String tipe,
                Value<String?> ikon = const Value.absent(),
                Value<String?> warna = const Value.absent(),
                Value<String?> idInduk = const Value.absent(),
                Value<int> urutan = const Value.absent(),
                Value<bool> bawaan = const Value.absent(),
                Value<bool> diarsipkan = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CategoriesCompanion.insert(
                id: id,
                userId: userId,
                namaKategori: namaKategori,
                tipe: tipe,
                ikon: ikon,
                warna: warna,
                idInduk: idInduk,
                urutan: urutan,
                bawaan: bawaan,
                diarsipkan: diarsipkan,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CategoriesTable, Category>(table),
                  $$CategoriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                userId = false,
                budgetsRefs = false,
                transactionsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (budgetsRefs) db.budgets,
                    if (transactionsRefs) db.transactions,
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
                        if (userId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.userId,
                            referencedTable: $$CategoriesTableReferences
                                ._userIdTable(db),
                            referencedColumn: $$CategoriesTableReferences
                                ._userIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (budgetsRefs)
                        await $_getPrefetchedDataByColumns<
                          Category,
                          $CategoriesTable,
                          Budget,
                          $BudgetsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CategoriesTableReferences
                              ._budgetsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CategoriesTableReferences(
                                db,
                                table,
                                p0,
                              ).budgetsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'category_id',
                          typedResults: items,
                        ),
                      if (transactionsRefs)
                        await $_getPrefetchedDataByColumns<
                          Category,
                          $CategoriesTable,
                          Transaction,
                          $TransactionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CategoriesTableReferences
                              ._transactionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CategoriesTableReferences(
                                db,
                                table,
                                p0,
                              ).transactionsRefs,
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

typedef $$CategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CategoriesTable,
      Category,
      $$CategoriesTableFilterComposer,
      $$CategoriesTableOrderingComposer,
      $$CategoriesTableAnnotationComposer,
      $$CategoriesTableCreateCompanionBuilder,
      $$CategoriesTableUpdateCompanionBuilder,
      (Category, $$CategoriesTableReferences),
      Category,
      PrefetchHooks Function({
        bool userId,
        bool budgetsRefs,
        bool transactionsRefs,
      })
    >;
typedef $$BudgetsTableCreateCompanionBuilder = BudgetsCompanion Function({
  required String id,
  required String userId,
  required String categoryId,
  required double plafon,
  required String periode,
  required String berlakuDari,
  required String berlakuSampai,
  Value<double> terpakai,
  Value<bool> berulang,
  Value<String> statusAmbang,
  required String createdAt,
  required String updatedAt,
  Value<String?> deletedAt,
  Value<int> rowid,
});
typedef $$BudgetsTableUpdateCompanionBuilder = BudgetsCompanion Function({
  Value<String> id,
  Value<String> userId,
  Value<String> categoryId,
  Value<double> plafon,
  Value<String> periode,
  Value<String> berlakuDari,
  Value<String> berlakuSampai,
  Value<double> terpakai,
  Value<bool> berulang,
  Value<String> statusAmbang,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<String?> deletedAt,
  Value<int> rowid,
});

final class $$BudgetsTableReferences
    extends BaseReferences<_$AppDatabase, $BudgetsTable, Budget> {
  $$BudgetsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UsersTable _userIdTable(_$AppDatabase db) =>
      db.users.createAlias('budgets__user_id__users__id');

  $$UsersTableProcessedTableManager get userId {
    final $_column = $_itemColumn<String>('user_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_userIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CategoriesTable _categoryIdTable(_$AppDatabase db) =>
      db.categories.createAlias('budgets__category_id__categories__id');

  $$CategoriesTableProcessedTableManager get categoryId {
    final $_column = $_itemColumn<String>('category_id')!;

    final manager = $$CategoriesTableTableManager(
      $_db,
      $_db.categories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$TransactionsTable, List<Transaction>>
  _transactionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.transactions,
    aliasName: 'budgets__id__transactions__anggaran_id',
  );

  $$TransactionsTableProcessedTableManager get transactionsRefs {
    final manager = $$TransactionsTableTableManager(
      $_db,
      $_db.transactions,
    ).filter((f) => f.anggaranId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_transactionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$BudgetsTableFilterComposer
    extends Composer<_$AppDatabase, $BudgetsTable> {
  $$BudgetsTableFilterComposer({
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

  ColumnFilters<double> get plafon => $composableBuilder(
    column: $table.plafon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get periode => $composableBuilder(
    column: $table.periode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get berlakuDari => $composableBuilder(
    column: $table.berlakuDari,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get berlakuSampai => $composableBuilder(
    column: $table.berlakuSampai,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get terpakai => $composableBuilder(
    column: $table.terpakai,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get berulang => $composableBuilder(
    column: $table.berulang,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get statusAmbang => $composableBuilder(
    column: $table.statusAmbang,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$UsersTableFilterComposer get userId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CategoriesTableFilterComposer get categoryId {
    final $$CategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableFilterComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> transactionsRefs(
    Expression<bool> Function($$TransactionsTableFilterComposer f) f,
  ) {
    final $$TransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.anggaranId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableFilterComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$BudgetsTableOrderingComposer
    extends Composer<_$AppDatabase, $BudgetsTable> {
  $$BudgetsTableOrderingComposer({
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

  ColumnOrderings<double> get plafon => $composableBuilder(
    column: $table.plafon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get periode => $composableBuilder(
    column: $table.periode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get berlakuDari => $composableBuilder(
    column: $table.berlakuDari,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get berlakuSampai => $composableBuilder(
    column: $table.berlakuSampai,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get terpakai => $composableBuilder(
    column: $table.terpakai,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get berulang => $composableBuilder(
    column: $table.berulang,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get statusAmbang => $composableBuilder(
    column: $table.statusAmbang,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsersTableOrderingComposer get userId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CategoriesTableOrderingComposer get categoryId {
    final $$CategoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableOrderingComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BudgetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BudgetsTable> {
  $$BudgetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get plafon =>
      $composableBuilder(column: $table.plafon, builder: (column) => column);

  GeneratedColumn<String> get periode =>
      $composableBuilder(column: $table.periode, builder: (column) => column);

  GeneratedColumn<String> get berlakuDari => $composableBuilder(
    column: $table.berlakuDari,
    builder: (column) => column,
  );

  GeneratedColumn<String> get berlakuSampai => $composableBuilder(
    column: $table.berlakuSampai,
    builder: (column) => column,
  );

  GeneratedColumn<double> get terpakai =>
      $composableBuilder(column: $table.terpakai, builder: (column) => column);

  GeneratedColumn<bool> get berulang =>
      $composableBuilder(column: $table.berulang, builder: (column) => column);

  GeneratedColumn<String> get statusAmbang => $composableBuilder(
    column: $table.statusAmbang,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  $$UsersTableAnnotationComposer get userId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CategoriesTableAnnotationComposer get categoryId {
    final $$CategoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> transactionsRefs<T extends Object>(
    Expression<T> Function($$TransactionsTableAnnotationComposer a) f,
  ) {
    final $$TransactionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.anggaranId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableAnnotationComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$BudgetsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BudgetsTable,
          Budget,
          $$BudgetsTableFilterComposer,
          $$BudgetsTableOrderingComposer,
          $$BudgetsTableAnnotationComposer,
          $$BudgetsTableCreateCompanionBuilder,
          $$BudgetsTableUpdateCompanionBuilder,
          (Budget, $$BudgetsTableReferences),
          Budget,
          PrefetchHooks Function({
            bool userId,
            bool categoryId,
            bool transactionsRefs,
          })
        > {
  $$BudgetsTableTableManager(_$AppDatabase db, $BudgetsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BudgetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BudgetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BudgetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> categoryId = const Value.absent(),
                Value<double> plafon = const Value.absent(),
                Value<String> periode = const Value.absent(),
                Value<String> berlakuDari = const Value.absent(),
                Value<String> berlakuSampai = const Value.absent(),
                Value<double> terpakai = const Value.absent(),
                Value<bool> berulang = const Value.absent(),
                Value<String> statusAmbang = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BudgetsCompanion(
                id: id,
                userId: userId,
                categoryId: categoryId,
                plafon: plafon,
                periode: periode,
                berlakuDari: berlakuDari,
                berlakuSampai: berlakuSampai,
                terpakai: terpakai,
                berulang: berulang,
                statusAmbang: statusAmbang,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String categoryId,
                required double plafon,
                required String periode,
                required String berlakuDari,
                required String berlakuSampai,
                Value<double> terpakai = const Value.absent(),
                Value<bool> berulang = const Value.absent(),
                Value<String> statusAmbang = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BudgetsCompanion.insert(
                id: id,
                userId: userId,
                categoryId: categoryId,
                plafon: plafon,
                periode: periode,
                berlakuDari: berlakuDari,
                berlakuSampai: berlakuSampai,
                terpakai: terpakai,
                berulang: berulang,
                statusAmbang: statusAmbang,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BudgetsTable, Budget>(table),
                  $$BudgetsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({userId = false, categoryId = false, transactionsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (transactionsRefs) db.transactions,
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
                        if (userId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.userId,
                            referencedTable: $$BudgetsTableReferences
                                ._userIdTable(db),
                            referencedColumn: $$BudgetsTableReferences
                                ._userIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (categoryId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.categoryId,
                            referencedTable: $$BudgetsTableReferences
                                ._categoryIdTable(db),
                            referencedColumn: $$BudgetsTableReferences
                                ._categoryIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (transactionsRefs)
                        await $_getPrefetchedDataByColumns<
                          Budget,
                          $BudgetsTable,
                          Transaction,
                          $TransactionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$BudgetsTableReferences
                              ._transactionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BudgetsTableReferences(
                                db,
                                table,
                                p0,
                              ).transactionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'anggaran_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$BudgetsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BudgetsTable,
      Budget,
      $$BudgetsTableFilterComposer,
      $$BudgetsTableOrderingComposer,
      $$BudgetsTableAnnotationComposer,
      $$BudgetsTableCreateCompanionBuilder,
      $$BudgetsTableUpdateCompanionBuilder,
      (Budget, $$BudgetsTableReferences),
      Budget,
      PrefetchHooks Function({
        bool userId,
        bool categoryId,
        bool transactionsRefs,
      })
    >;
typedef $$TransactionsTableCreateCompanionBuilder =
    TransactionsCompanion Function({
      required String id,
      required String userId,
      required String walletId,
      Value<String?> categoryId,
      required String tipe,
      required double nominal,
      required String tanggal,
      Value<String?> catatan,
      Value<String?> lampiran,
      Value<String?> idPasangan,
      Value<String?> anggaranId,
      required String createdAt,
      required String updatedAt,
      Value<String?> deletedAt,
      Value<int> rowid,
    });
typedef $$TransactionsTableUpdateCompanionBuilder =
    TransactionsCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> walletId,
      Value<String?> categoryId,
      Value<String> tipe,
      Value<double> nominal,
      Value<String> tanggal,
      Value<String?> catatan,
      Value<String?> lampiran,
      Value<String?> idPasangan,
      Value<String?> anggaranId,
      Value<String> createdAt,
      Value<String> updatedAt,
      Value<String?> deletedAt,
      Value<int> rowid,
    });

final class $$TransactionsTableReferences
    extends BaseReferences<_$AppDatabase, $TransactionsTable, Transaction> {
  $$TransactionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UsersTable _userIdTable(_$AppDatabase db) =>
      db.users.createAlias('transactions__user_id__users__id');

  $$UsersTableProcessedTableManager get userId {
    final $_column = $_itemColumn<String>('user_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_userIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $WalletsTable _walletIdTable(_$AppDatabase db) =>
      db.wallets.createAlias('transactions__wallet_id__wallets__id');

  $$WalletsTableProcessedTableManager get walletId {
    final $_column = $_itemColumn<String>('wallet_id')!;

    final manager = $$WalletsTableTableManager(
      $_db,
      $_db.wallets,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_walletIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CategoriesTable _categoryIdTable(_$AppDatabase db) =>
      db.categories.createAlias('transactions__category_id__categories__id');

  $$CategoriesTableProcessedTableManager? get categoryId {
    final $_column = $_itemColumn<String>('category_id');
    if ($_column == null) return null;
    final manager = $$CategoriesTableTableManager(
      $_db,
      $_db.categories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $BudgetsTable _anggaranIdTable(_$AppDatabase db) =>
      db.budgets.createAlias('transactions__anggaran_id__budgets__id');

  $$BudgetsTableProcessedTableManager? get anggaranId {
    final $_column = $_itemColumn<String>('anggaran_id');
    if ($_column == null) return null;
    final manager = $$BudgetsTableTableManager(
      $_db,
      $_db.budgets,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_anggaranIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TransactionsTableFilterComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableFilterComposer({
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

  ColumnFilters<String> get tipe => $composableBuilder(
    column: $table.tipe,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get nominal => $composableBuilder(
    column: $table.nominal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tanggal => $composableBuilder(
    column: $table.tanggal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lampiran => $composableBuilder(
    column: $table.lampiran,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idPasangan => $composableBuilder(
    column: $table.idPasangan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$UsersTableFilterComposer get userId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$WalletsTableFilterComposer get walletId {
    final $$WalletsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.walletId,
      referencedTable: $db.wallets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WalletsTableFilterComposer(
            $db: $db,
            $table: $db.wallets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CategoriesTableFilterComposer get categoryId {
    final $$CategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableFilterComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BudgetsTableFilterComposer get anggaranId {
    final $$BudgetsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.anggaranId,
      referencedTable: $db.budgets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BudgetsTableFilterComposer(
            $db: $db,
            $table: $db.budgets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransactionsTableOrderingComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableOrderingComposer({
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

  ColumnOrderings<String> get tipe => $composableBuilder(
    column: $table.tipe,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get nominal => $composableBuilder(
    column: $table.nominal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tanggal => $composableBuilder(
    column: $table.tanggal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lampiran => $composableBuilder(
    column: $table.lampiran,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idPasangan => $composableBuilder(
    column: $table.idPasangan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsersTableOrderingComposer get userId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$WalletsTableOrderingComposer get walletId {
    final $$WalletsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.walletId,
      referencedTable: $db.wallets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WalletsTableOrderingComposer(
            $db: $db,
            $table: $db.wallets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CategoriesTableOrderingComposer get categoryId {
    final $$CategoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableOrderingComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BudgetsTableOrderingComposer get anggaranId {
    final $$BudgetsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.anggaranId,
      referencedTable: $db.budgets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BudgetsTableOrderingComposer(
            $db: $db,
            $table: $db.budgets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransactionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tipe =>
      $composableBuilder(column: $table.tipe, builder: (column) => column);

  GeneratedColumn<double> get nominal =>
      $composableBuilder(column: $table.nominal, builder: (column) => column);

  GeneratedColumn<String> get tanggal =>
      $composableBuilder(column: $table.tanggal, builder: (column) => column);

  GeneratedColumn<String> get catatan =>
      $composableBuilder(column: $table.catatan, builder: (column) => column);

  GeneratedColumn<String> get lampiran =>
      $composableBuilder(column: $table.lampiran, builder: (column) => column);

  GeneratedColumn<String> get idPasangan => $composableBuilder(
    column: $table.idPasangan,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  $$UsersTableAnnotationComposer get userId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$WalletsTableAnnotationComposer get walletId {
    final $$WalletsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.walletId,
      referencedTable: $db.wallets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WalletsTableAnnotationComposer(
            $db: $db,
            $table: $db.wallets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CategoriesTableAnnotationComposer get categoryId {
    final $$CategoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BudgetsTableAnnotationComposer get anggaranId {
    final $$BudgetsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.anggaranId,
      referencedTable: $db.budgets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BudgetsTableAnnotationComposer(
            $db: $db,
            $table: $db.budgets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransactionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TransactionsTable,
          Transaction,
          $$TransactionsTableFilterComposer,
          $$TransactionsTableOrderingComposer,
          $$TransactionsTableAnnotationComposer,
          $$TransactionsTableCreateCompanionBuilder,
          $$TransactionsTableUpdateCompanionBuilder,
          (Transaction, $$TransactionsTableReferences),
          Transaction,
          PrefetchHooks Function({
            bool userId,
            bool walletId,
            bool categoryId,
            bool anggaranId,
          })
        > {
  $$TransactionsTableTableManager(_$AppDatabase db, $TransactionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransactionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TransactionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TransactionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> walletId = const Value.absent(),
                Value<String?> categoryId = const Value.absent(),
                Value<String> tipe = const Value.absent(),
                Value<double> nominal = const Value.absent(),
                Value<String> tanggal = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<String?> lampiran = const Value.absent(),
                Value<String?> idPasangan = const Value.absent(),
                Value<String?> anggaranId = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TransactionsCompanion(
                id: id,
                userId: userId,
                walletId: walletId,
                categoryId: categoryId,
                tipe: tipe,
                nominal: nominal,
                tanggal: tanggal,
                catatan: catatan,
                lampiran: lampiran,
                idPasangan: idPasangan,
                anggaranId: anggaranId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String walletId,
                Value<String?> categoryId = const Value.absent(),
                required String tipe,
                required double nominal,
                required String tanggal,
                Value<String?> catatan = const Value.absent(),
                Value<String?> lampiran = const Value.absent(),
                Value<String?> idPasangan = const Value.absent(),
                Value<String?> anggaranId = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TransactionsCompanion.insert(
                id: id,
                userId: userId,
                walletId: walletId,
                categoryId: categoryId,
                tipe: tipe,
                nominal: nominal,
                tanggal: tanggal,
                catatan: catatan,
                lampiran: lampiran,
                idPasangan: idPasangan,
                anggaranId: anggaranId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TransactionsTable, Transaction>(table),
                  $$TransactionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                userId = false,
                walletId = false,
                categoryId = false,
                anggaranId = false,
              }) {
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
                        if (userId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.userId,
                            referencedTable: $$TransactionsTableReferences
                                ._userIdTable(db),
                            referencedColumn: $$TransactionsTableReferences
                                ._userIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (walletId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.walletId,
                            referencedTable: $$TransactionsTableReferences
                                ._walletIdTable(db),
                            referencedColumn: $$TransactionsTableReferences
                                ._walletIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (categoryId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.categoryId,
                            referencedTable: $$TransactionsTableReferences
                                ._categoryIdTable(db),
                            referencedColumn: $$TransactionsTableReferences
                                ._categoryIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (anggaranId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.anggaranId,
                            referencedTable: $$TransactionsTableReferences
                                ._anggaranIdTable(db),
                            referencedColumn: $$TransactionsTableReferences
                                ._anggaranIdTable(db)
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

typedef $$TransactionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TransactionsTable,
      Transaction,
      $$TransactionsTableFilterComposer,
      $$TransactionsTableOrderingComposer,
      $$TransactionsTableAnnotationComposer,
      $$TransactionsTableCreateCompanionBuilder,
      $$TransactionsTableUpdateCompanionBuilder,
      (Transaction, $$TransactionsTableReferences),
      Transaction,
      PrefetchHooks Function({
        bool userId,
        bool walletId,
        bool categoryId,
        bool anggaranId,
      })
    >;
typedef $$SchedulesTableCreateCompanionBuilder = SchedulesCompanion Function({
  required String id,
  required String userId,
  required String judul,
  Value<String> kategoriJadwal,
  required String mulai,
  required String selesai,
  Value<int> durasiMenit,
  Value<String?> lokasi,
  Value<String?> catatan,
  Value<String> prioritas,
  Value<String> polaUlang,
  Value<String?> hariUlang,
  Value<String?> sampaiTanggal,
  Value<int> pengingatMenit,
  Value<String> status,
  Value<String?> idRangkaian,
  required String createdAt,
  required String updatedAt,
  Value<String?> deletedAt,
  Value<int> rowid,
});
typedef $$SchedulesTableUpdateCompanionBuilder = SchedulesCompanion Function({
  Value<String> id,
  Value<String> userId,
  Value<String> judul,
  Value<String> kategoriJadwal,
  Value<String> mulai,
  Value<String> selesai,
  Value<int> durasiMenit,
  Value<String?> lokasi,
  Value<String?> catatan,
  Value<String> prioritas,
  Value<String> polaUlang,
  Value<String?> hariUlang,
  Value<String?> sampaiTanggal,
  Value<int> pengingatMenit,
  Value<String> status,
  Value<String?> idRangkaian,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<String?> deletedAt,
  Value<int> rowid,
});

final class $$SchedulesTableReferences
    extends BaseReferences<_$AppDatabase, $SchedulesTable, Schedule> {
  $$SchedulesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UsersTable _userIdTable(_$AppDatabase db) =>
      db.users.createAlias('schedules__user_id__users__id');

  $$UsersTableProcessedTableManager get userId {
    final $_column = $_itemColumn<String>('user_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_userIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SchedulesTableFilterComposer
    extends Composer<_$AppDatabase, $SchedulesTable> {
  $$SchedulesTableFilterComposer({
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

  ColumnFilters<String> get judul => $composableBuilder(
    column: $table.judul,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kategoriJadwal => $composableBuilder(
    column: $table.kategoriJadwal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mulai => $composableBuilder(
    column: $table.mulai,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get selesai => $composableBuilder(
    column: $table.selesai,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durasiMenit => $composableBuilder(
    column: $table.durasiMenit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lokasi => $composableBuilder(
    column: $table.lokasi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get prioritas => $composableBuilder(
    column: $table.prioritas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get polaUlang => $composableBuilder(
    column: $table.polaUlang,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hariUlang => $composableBuilder(
    column: $table.hariUlang,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sampaiTanggal => $composableBuilder(
    column: $table.sampaiTanggal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pengingatMenit => $composableBuilder(
    column: $table.pengingatMenit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idRangkaian => $composableBuilder(
    column: $table.idRangkaian,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$UsersTableFilterComposer get userId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SchedulesTableOrderingComposer
    extends Composer<_$AppDatabase, $SchedulesTable> {
  $$SchedulesTableOrderingComposer({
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

  ColumnOrderings<String> get judul => $composableBuilder(
    column: $table.judul,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kategoriJadwal => $composableBuilder(
    column: $table.kategoriJadwal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mulai => $composableBuilder(
    column: $table.mulai,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get selesai => $composableBuilder(
    column: $table.selesai,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durasiMenit => $composableBuilder(
    column: $table.durasiMenit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lokasi => $composableBuilder(
    column: $table.lokasi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get prioritas => $composableBuilder(
    column: $table.prioritas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get polaUlang => $composableBuilder(
    column: $table.polaUlang,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hariUlang => $composableBuilder(
    column: $table.hariUlang,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sampaiTanggal => $composableBuilder(
    column: $table.sampaiTanggal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pengingatMenit => $composableBuilder(
    column: $table.pengingatMenit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idRangkaian => $composableBuilder(
    column: $table.idRangkaian,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsersTableOrderingComposer get userId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SchedulesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SchedulesTable> {
  $$SchedulesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get judul =>
      $composableBuilder(column: $table.judul, builder: (column) => column);

  GeneratedColumn<String> get kategoriJadwal => $composableBuilder(
    column: $table.kategoriJadwal,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mulai =>
      $composableBuilder(column: $table.mulai, builder: (column) => column);

  GeneratedColumn<String> get selesai =>
      $composableBuilder(column: $table.selesai, builder: (column) => column);

  GeneratedColumn<int> get durasiMenit => $composableBuilder(
    column: $table.durasiMenit,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lokasi =>
      $composableBuilder(column: $table.lokasi, builder: (column) => column);

  GeneratedColumn<String> get catatan =>
      $composableBuilder(column: $table.catatan, builder: (column) => column);

  GeneratedColumn<String> get prioritas =>
      $composableBuilder(column: $table.prioritas, builder: (column) => column);

  GeneratedColumn<String> get polaUlang =>
      $composableBuilder(column: $table.polaUlang, builder: (column) => column);

  GeneratedColumn<String> get hariUlang =>
      $composableBuilder(column: $table.hariUlang, builder: (column) => column);

  GeneratedColumn<String> get sampaiTanggal => $composableBuilder(
    column: $table.sampaiTanggal,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pengingatMenit => $composableBuilder(
    column: $table.pengingatMenit,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get idRangkaian => $composableBuilder(
    column: $table.idRangkaian,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  $$UsersTableAnnotationComposer get userId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SchedulesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SchedulesTable,
          Schedule,
          $$SchedulesTableFilterComposer,
          $$SchedulesTableOrderingComposer,
          $$SchedulesTableAnnotationComposer,
          $$SchedulesTableCreateCompanionBuilder,
          $$SchedulesTableUpdateCompanionBuilder,
          (Schedule, $$SchedulesTableReferences),
          Schedule,
          PrefetchHooks Function({bool userId})
        > {
  $$SchedulesTableTableManager(_$AppDatabase db, $SchedulesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SchedulesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SchedulesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SchedulesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> judul = const Value.absent(),
                Value<String> kategoriJadwal = const Value.absent(),
                Value<String> mulai = const Value.absent(),
                Value<String> selesai = const Value.absent(),
                Value<int> durasiMenit = const Value.absent(),
                Value<String?> lokasi = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<String> prioritas = const Value.absent(),
                Value<String> polaUlang = const Value.absent(),
                Value<String?> hariUlang = const Value.absent(),
                Value<String?> sampaiTanggal = const Value.absent(),
                Value<int> pengingatMenit = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> idRangkaian = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SchedulesCompanion(
                id: id,
                userId: userId,
                judul: judul,
                kategoriJadwal: kategoriJadwal,
                mulai: mulai,
                selesai: selesai,
                durasiMenit: durasiMenit,
                lokasi: lokasi,
                catatan: catatan,
                prioritas: prioritas,
                polaUlang: polaUlang,
                hariUlang: hariUlang,
                sampaiTanggal: sampaiTanggal,
                pengingatMenit: pengingatMenit,
                status: status,
                idRangkaian: idRangkaian,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String judul,
                Value<String> kategoriJadwal = const Value.absent(),
                required String mulai,
                required String selesai,
                Value<int> durasiMenit = const Value.absent(),
                Value<String?> lokasi = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<String> prioritas = const Value.absent(),
                Value<String> polaUlang = const Value.absent(),
                Value<String?> hariUlang = const Value.absent(),
                Value<String?> sampaiTanggal = const Value.absent(),
                Value<int> pengingatMenit = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> idRangkaian = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SchedulesCompanion.insert(
                id: id,
                userId: userId,
                judul: judul,
                kategoriJadwal: kategoriJadwal,
                mulai: mulai,
                selesai: selesai,
                durasiMenit: durasiMenit,
                lokasi: lokasi,
                catatan: catatan,
                prioritas: prioritas,
                polaUlang: polaUlang,
                hariUlang: hariUlang,
                sampaiTanggal: sampaiTanggal,
                pengingatMenit: pengingatMenit,
                status: status,
                idRangkaian: idRangkaian,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SchedulesTable, Schedule>(table),
                  $$SchedulesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({userId = false}) {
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
                    if (userId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.userId,
                        referencedTable: $$SchedulesTableReferences
                            ._userIdTable(db),
                        referencedColumn: $$SchedulesTableReferences
                            ._userIdTable(db)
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

typedef $$SchedulesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SchedulesTable,
      Schedule,
      $$SchedulesTableFilterComposer,
      $$SchedulesTableOrderingComposer,
      $$SchedulesTableAnnotationComposer,
      $$SchedulesTableCreateCompanionBuilder,
      $$SchedulesTableUpdateCompanionBuilder,
      (Schedule, $$SchedulesTableReferences),
      Schedule,
      PrefetchHooks Function({bool userId})
    >;
typedef $$GoalsTableCreateCompanionBuilder = GoalsCompanion Function({
  required String id,
  required String userId,
  required String judul,
  Value<String?> deskripsi,
  Value<String> kategoriTarget,
  required String tipeNilai,
  Value<double> nilaiAwal,
  required double targetNilai,
  Value<double> tercapai,
  Value<String> satuan,
  required String tanggalMulai,
  Value<String?> tenggat,
  Value<String> sumberProgres,
  Value<String?> idReferensi,
  Value<String?> idFieldReferensi,
  Value<String?> milestone,
  Value<String?> habitDates,
  Value<String> status,
  Value<String?> tanggalSelesai,
  required String createdAt,
  required String updatedAt,
  Value<String?> deletedAt,
  Value<int> rowid,
});
typedef $$GoalsTableUpdateCompanionBuilder = GoalsCompanion Function({
  Value<String> id,
  Value<String> userId,
  Value<String> judul,
  Value<String?> deskripsi,
  Value<String> kategoriTarget,
  Value<String> tipeNilai,
  Value<double> nilaiAwal,
  Value<double> targetNilai,
  Value<double> tercapai,
  Value<String> satuan,
  Value<String> tanggalMulai,
  Value<String?> tenggat,
  Value<String> sumberProgres,
  Value<String?> idReferensi,
  Value<String?> idFieldReferensi,
  Value<String?> milestone,
  Value<String?> habitDates,
  Value<String> status,
  Value<String?> tanggalSelesai,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<String?> deletedAt,
  Value<int> rowid,
});

final class $$GoalsTableReferences
    extends BaseReferences<_$AppDatabase, $GoalsTable, Goal> {
  $$GoalsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UsersTable _userIdTable(_$AppDatabase db) =>
      db.users.createAlias('goals__user_id__users__id');

  $$UsersTableProcessedTableManager get userId {
    final $_column = $_itemColumn<String>('user_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_userIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$GoalsTableFilterComposer extends Composer<_$AppDatabase, $GoalsTable> {
  $$GoalsTableFilterComposer({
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

  ColumnFilters<String> get judul => $composableBuilder(
    column: $table.judul,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deskripsi => $composableBuilder(
    column: $table.deskripsi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kategoriTarget => $composableBuilder(
    column: $table.kategoriTarget,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipeNilai => $composableBuilder(
    column: $table.tipeNilai,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get nilaiAwal => $composableBuilder(
    column: $table.nilaiAwal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get targetNilai => $composableBuilder(
    column: $table.targetNilai,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get tercapai => $composableBuilder(
    column: $table.tercapai,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get satuan => $composableBuilder(
    column: $table.satuan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tanggalMulai => $composableBuilder(
    column: $table.tanggalMulai,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tenggat => $composableBuilder(
    column: $table.tenggat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sumberProgres => $composableBuilder(
    column: $table.sumberProgres,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idReferensi => $composableBuilder(
    column: $table.idReferensi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idFieldReferensi => $composableBuilder(
    column: $table.idFieldReferensi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get milestone => $composableBuilder(
    column: $table.milestone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get habitDates => $composableBuilder(
    column: $table.habitDates,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tanggalSelesai => $composableBuilder(
    column: $table.tanggalSelesai,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$UsersTableFilterComposer get userId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GoalsTableOrderingComposer
    extends Composer<_$AppDatabase, $GoalsTable> {
  $$GoalsTableOrderingComposer({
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

  ColumnOrderings<String> get judul => $composableBuilder(
    column: $table.judul,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deskripsi => $composableBuilder(
    column: $table.deskripsi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kategoriTarget => $composableBuilder(
    column: $table.kategoriTarget,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipeNilai => $composableBuilder(
    column: $table.tipeNilai,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get nilaiAwal => $composableBuilder(
    column: $table.nilaiAwal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get targetNilai => $composableBuilder(
    column: $table.targetNilai,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get tercapai => $composableBuilder(
    column: $table.tercapai,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get satuan => $composableBuilder(
    column: $table.satuan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tanggalMulai => $composableBuilder(
    column: $table.tanggalMulai,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tenggat => $composableBuilder(
    column: $table.tenggat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sumberProgres => $composableBuilder(
    column: $table.sumberProgres,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idReferensi => $composableBuilder(
    column: $table.idReferensi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idFieldReferensi => $composableBuilder(
    column: $table.idFieldReferensi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get milestone => $composableBuilder(
    column: $table.milestone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get habitDates => $composableBuilder(
    column: $table.habitDates,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tanggalSelesai => $composableBuilder(
    column: $table.tanggalSelesai,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsersTableOrderingComposer get userId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GoalsTableAnnotationComposer
    extends Composer<_$AppDatabase, $GoalsTable> {
  $$GoalsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get judul =>
      $composableBuilder(column: $table.judul, builder: (column) => column);

  GeneratedColumn<String> get deskripsi =>
      $composableBuilder(column: $table.deskripsi, builder: (column) => column);

  GeneratedColumn<String> get kategoriTarget => $composableBuilder(
    column: $table.kategoriTarget,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tipeNilai =>
      $composableBuilder(column: $table.tipeNilai, builder: (column) => column);

  GeneratedColumn<double> get nilaiAwal =>
      $composableBuilder(column: $table.nilaiAwal, builder: (column) => column);

  GeneratedColumn<double> get targetNilai => $composableBuilder(
    column: $table.targetNilai,
    builder: (column) => column,
  );

  GeneratedColumn<double> get tercapai =>
      $composableBuilder(column: $table.tercapai, builder: (column) => column);

  GeneratedColumn<String> get satuan =>
      $composableBuilder(column: $table.satuan, builder: (column) => column);

  GeneratedColumn<String> get tanggalMulai => $composableBuilder(
    column: $table.tanggalMulai,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tenggat =>
      $composableBuilder(column: $table.tenggat, builder: (column) => column);

  GeneratedColumn<String> get sumberProgres => $composableBuilder(
    column: $table.sumberProgres,
    builder: (column) => column,
  );

  GeneratedColumn<String> get idReferensi => $composableBuilder(
    column: $table.idReferensi,
    builder: (column) => column,
  );

  GeneratedColumn<String> get idFieldReferensi => $composableBuilder(
    column: $table.idFieldReferensi,
    builder: (column) => column,
  );

  GeneratedColumn<String> get milestone =>
      $composableBuilder(column: $table.milestone, builder: (column) => column);

  GeneratedColumn<String> get habitDates => $composableBuilder(
    column: $table.habitDates,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get tanggalSelesai => $composableBuilder(
    column: $table.tanggalSelesai,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  $$UsersTableAnnotationComposer get userId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GoalsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GoalsTable,
          Goal,
          $$GoalsTableFilterComposer,
          $$GoalsTableOrderingComposer,
          $$GoalsTableAnnotationComposer,
          $$GoalsTableCreateCompanionBuilder,
          $$GoalsTableUpdateCompanionBuilder,
          (Goal, $$GoalsTableReferences),
          Goal,
          PrefetchHooks Function({bool userId})
        > {
  $$GoalsTableTableManager(_$AppDatabase db, $GoalsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GoalsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GoalsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GoalsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> judul = const Value.absent(),
                Value<String?> deskripsi = const Value.absent(),
                Value<String> kategoriTarget = const Value.absent(),
                Value<String> tipeNilai = const Value.absent(),
                Value<double> nilaiAwal = const Value.absent(),
                Value<double> targetNilai = const Value.absent(),
                Value<double> tercapai = const Value.absent(),
                Value<String> satuan = const Value.absent(),
                Value<String> tanggalMulai = const Value.absent(),
                Value<String?> tenggat = const Value.absent(),
                Value<String> sumberProgres = const Value.absent(),
                Value<String?> idReferensi = const Value.absent(),
                Value<String?> idFieldReferensi = const Value.absent(),
                Value<String?> milestone = const Value.absent(),
                Value<String?> habitDates = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> tanggalSelesai = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GoalsCompanion(
                id: id,
                userId: userId,
                judul: judul,
                deskripsi: deskripsi,
                kategoriTarget: kategoriTarget,
                tipeNilai: tipeNilai,
                nilaiAwal: nilaiAwal,
                targetNilai: targetNilai,
                tercapai: tercapai,
                satuan: satuan,
                tanggalMulai: tanggalMulai,
                tenggat: tenggat,
                sumberProgres: sumberProgres,
                idReferensi: idReferensi,
                idFieldReferensi: idFieldReferensi,
                milestone: milestone,
                habitDates: habitDates,
                status: status,
                tanggalSelesai: tanggalSelesai,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String judul,
                Value<String?> deskripsi = const Value.absent(),
                Value<String> kategoriTarget = const Value.absent(),
                required String tipeNilai,
                Value<double> nilaiAwal = const Value.absent(),
                required double targetNilai,
                Value<double> tercapai = const Value.absent(),
                Value<String> satuan = const Value.absent(),
                required String tanggalMulai,
                Value<String?> tenggat = const Value.absent(),
                Value<String> sumberProgres = const Value.absent(),
                Value<String?> idReferensi = const Value.absent(),
                Value<String?> idFieldReferensi = const Value.absent(),
                Value<String?> milestone = const Value.absent(),
                Value<String?> habitDates = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> tanggalSelesai = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GoalsCompanion.insert(
                id: id,
                userId: userId,
                judul: judul,
                deskripsi: deskripsi,
                kategoriTarget: kategoriTarget,
                tipeNilai: tipeNilai,
                nilaiAwal: nilaiAwal,
                targetNilai: targetNilai,
                tercapai: tercapai,
                satuan: satuan,
                tanggalMulai: tanggalMulai,
                tenggat: tenggat,
                sumberProgres: sumberProgres,
                idReferensi: idReferensi,
                idFieldReferensi: idFieldReferensi,
                milestone: milestone,
                habitDates: habitDates,
                status: status,
                tanggalSelesai: tanggalSelesai,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GoalsTable, Goal>(table),
                  $$GoalsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({userId = false}) {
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
                    if (userId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.userId,
                        referencedTable: $$GoalsTableReferences._userIdTable(
                          db,
                        ),
                        referencedColumn: $$GoalsTableReferences
                            ._userIdTable(db)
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

typedef $$GoalsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GoalsTable,
      Goal,
      $$GoalsTableFilterComposer,
      $$GoalsTableOrderingComposer,
      $$GoalsTableAnnotationComposer,
      $$GoalsTableCreateCompanionBuilder,
      $$GoalsTableUpdateCompanionBuilder,
      (Goal, $$GoalsTableReferences),
      Goal,
      PrefetchHooks Function({bool userId})
    >;
typedef $$NotificationsTableCreateCompanionBuilder =
    NotificationsCompanion Function({
      required String id,
      required String userId,
      required String judul,
      required String isi,
      required String jenis,
      required String jadwalTerbit,
      Value<String?> referensiId,
      Value<String> status,
      required String createdAt,
      required String updatedAt,
      Value<String?> deletedAt,
      Value<int> rowid,
    });
typedef $$NotificationsTableUpdateCompanionBuilder =
    NotificationsCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> judul,
      Value<String> isi,
      Value<String> jenis,
      Value<String> jadwalTerbit,
      Value<String?> referensiId,
      Value<String> status,
      Value<String> createdAt,
      Value<String> updatedAt,
      Value<String?> deletedAt,
      Value<int> rowid,
    });

final class $$NotificationsTableReferences
    extends BaseReferences<_$AppDatabase, $NotificationsTable, Notification> {
  $$NotificationsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $UsersTable _userIdTable(_$AppDatabase db) =>
      db.users.createAlias('notifications__user_id__users__id');

  $$UsersTableProcessedTableManager get userId {
    final $_column = $_itemColumn<String>('user_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_userIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$NotificationsTableFilterComposer
    extends Composer<_$AppDatabase, $NotificationsTable> {
  $$NotificationsTableFilterComposer({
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

  ColumnFilters<String> get judul => $composableBuilder(
    column: $table.judul,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get isi => $composableBuilder(
    column: $table.isi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get jenis => $composableBuilder(
    column: $table.jenis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get jadwalTerbit => $composableBuilder(
    column: $table.jadwalTerbit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get referensiId => $composableBuilder(
    column: $table.referensiId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$UsersTableFilterComposer get userId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$NotificationsTableOrderingComposer
    extends Composer<_$AppDatabase, $NotificationsTable> {
  $$NotificationsTableOrderingComposer({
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

  ColumnOrderings<String> get judul => $composableBuilder(
    column: $table.judul,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get isi => $composableBuilder(
    column: $table.isi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get jenis => $composableBuilder(
    column: $table.jenis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get jadwalTerbit => $composableBuilder(
    column: $table.jadwalTerbit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get referensiId => $composableBuilder(
    column: $table.referensiId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsersTableOrderingComposer get userId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$NotificationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $NotificationsTable> {
  $$NotificationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get judul =>
      $composableBuilder(column: $table.judul, builder: (column) => column);

  GeneratedColumn<String> get isi =>
      $composableBuilder(column: $table.isi, builder: (column) => column);

  GeneratedColumn<String> get jenis =>
      $composableBuilder(column: $table.jenis, builder: (column) => column);

  GeneratedColumn<String> get jadwalTerbit => $composableBuilder(
    column: $table.jadwalTerbit,
    builder: (column) => column,
  );

  GeneratedColumn<String> get referensiId => $composableBuilder(
    column: $table.referensiId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  $$UsersTableAnnotationComposer get userId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$NotificationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NotificationsTable,
          Notification,
          $$NotificationsTableFilterComposer,
          $$NotificationsTableOrderingComposer,
          $$NotificationsTableAnnotationComposer,
          $$NotificationsTableCreateCompanionBuilder,
          $$NotificationsTableUpdateCompanionBuilder,
          (Notification, $$NotificationsTableReferences),
          Notification,
          PrefetchHooks Function({bool userId})
        > {
  $$NotificationsTableTableManager(_$AppDatabase db, $NotificationsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NotificationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NotificationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NotificationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> judul = const Value.absent(),
                Value<String> isi = const Value.absent(),
                Value<String> jenis = const Value.absent(),
                Value<String> jadwalTerbit = const Value.absent(),
                Value<String?> referensiId = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NotificationsCompanion(
                id: id,
                userId: userId,
                judul: judul,
                isi: isi,
                jenis: jenis,
                jadwalTerbit: jadwalTerbit,
                referensiId: referensiId,
                status: status,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String judul,
                required String isi,
                required String jenis,
                required String jadwalTerbit,
                Value<String?> referensiId = const Value.absent(),
                Value<String> status = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NotificationsCompanion.insert(
                id: id,
                userId: userId,
                judul: judul,
                isi: isi,
                jenis: jenis,
                jadwalTerbit: jadwalTerbit,
                referensiId: referensiId,
                status: status,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$NotificationsTable, Notification>(table),
                  $$NotificationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({userId = false}) {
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
                    if (userId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.userId,
                        referencedTable: $$NotificationsTableReferences
                            ._userIdTable(db),
                        referencedColumn: $$NotificationsTableReferences
                            ._userIdTable(db)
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

typedef $$NotificationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NotificationsTable,
      Notification,
      $$NotificationsTableFilterComposer,
      $$NotificationsTableOrderingComposer,
      $$NotificationsTableAnnotationComposer,
      $$NotificationsTableCreateCompanionBuilder,
      $$NotificationsTableUpdateCompanionBuilder,
      (Notification, $$NotificationsTableReferences),
      Notification,
      PrefetchHooks Function({bool userId})
    >;
typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      required String kunci,
      required String nilai,
      required String updatedAt,
      Value<int> rowid,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<String> kunci,
      Value<String> nilai,
      Value<String> updatedAt,
      Value<int> rowid,
    });

class $$AppSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get kunci => $composableBuilder(
    column: $table.kunci,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nilai => $composableBuilder(
    column: $table.nilai,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get kunci => $composableBuilder(
    column: $table.kunci,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nilai => $composableBuilder(
    column: $table.nilai,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get kunci =>
      $composableBuilder(column: $table.kunci, builder: (column) => column);

  GeneratedColumn<String> get nilai =>
      $composableBuilder(column: $table.nilai, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTable,
          AppSetting,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (
            AppSetting,
            BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>,
          ),
          AppSetting,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableManager(_$AppDatabase db, $AppSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> kunci = const Value.absent(),
                Value<String> nilai = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion(
                kunci: kunci,
                nilai: nilai,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String kunci,
                required String nilai,
                required String updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                kunci: kunci,
                nilai: nilai,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppSettingsTable, AppSetting>(table),
                  BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>(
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

typedef $$AppSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsTable,
      AppSetting,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (
        AppSetting,
        BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>,
      ),
      AppSetting,
      PrefetchHooks Function()
    >;
typedef $$TrackersTableCreateCompanionBuilder = TrackersCompanion Function({
  required String id,
  required String userId,
  required String namaTracker,
  Value<String?> deskripsi,
  Value<String> ikon,
  Value<String?> warna,
  Value<String?> satuan,
  Value<String> frekuensi,
  Value<String> jenisTampilan,
  Value<String?> dariTemplate,
  Value<String?> jamPengingat,
  Value<bool> diarsipkan,
  required String createdAt,
  required String updatedAt,
  Value<String?> deletedAt,
  Value<int> rowid,
});
typedef $$TrackersTableUpdateCompanionBuilder = TrackersCompanion Function({
  Value<String> id,
  Value<String> userId,
  Value<String> namaTracker,
  Value<String?> deskripsi,
  Value<String> ikon,
  Value<String?> warna,
  Value<String?> satuan,
  Value<String> frekuensi,
  Value<String> jenisTampilan,
  Value<String?> dariTemplate,
  Value<String?> jamPengingat,
  Value<bool> diarsipkan,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<String?> deletedAt,
  Value<int> rowid,
});

final class $$TrackersTableReferences
    extends BaseReferences<_$AppDatabase, $TrackersTable, Tracker> {
  $$TrackersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UsersTable _userIdTable(_$AppDatabase db) =>
      db.users.createAlias('trackers__user_id__users__id');

  $$UsersTableProcessedTableManager get userId {
    final $_column = $_itemColumn<String>('user_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_userIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$TrackerFieldsTable, List<TrackerField>>
  _trackerFieldsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.trackerFields,
    aliasName: 'trackers__id__tracker_fields__tracker_id',
  );

  $$TrackerFieldsTableProcessedTableManager get trackerFieldsRefs {
    final manager = $$TrackerFieldsTableTableManager(
      $_db,
      $_db.trackerFields,
    ).filter((f) => f.trackerId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_trackerFieldsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TrackerRecordsTable, List<TrackerRecord>>
  _trackerRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.trackerRecords,
    aliasName: 'trackers__id__tracker_records__tracker_id',
  );

  $$TrackerRecordsTableProcessedTableManager get trackerRecordsRefs {
    final manager = $$TrackerRecordsTableTableManager(
      $_db,
      $_db.trackerRecords,
    ).filter((f) => f.trackerId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_trackerRecordsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TrackersTableFilterComposer
    extends Composer<_$AppDatabase, $TrackersTable> {
  $$TrackersTableFilterComposer({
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

  ColumnFilters<String> get namaTracker => $composableBuilder(
    column: $table.namaTracker,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deskripsi => $composableBuilder(
    column: $table.deskripsi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ikon => $composableBuilder(
    column: $table.ikon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get warna => $composableBuilder(
    column: $table.warna,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get satuan => $composableBuilder(
    column: $table.satuan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get frekuensi => $composableBuilder(
    column: $table.frekuensi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get jenisTampilan => $composableBuilder(
    column: $table.jenisTampilan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dariTemplate => $composableBuilder(
    column: $table.dariTemplate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get jamPengingat => $composableBuilder(
    column: $table.jamPengingat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get diarsipkan => $composableBuilder(
    column: $table.diarsipkan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$UsersTableFilterComposer get userId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> trackerFieldsRefs(
    Expression<bool> Function($$TrackerFieldsTableFilterComposer f) f,
  ) {
    final $$TrackerFieldsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.trackerFields,
      getReferencedColumn: (t) => t.trackerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrackerFieldsTableFilterComposer(
            $db: $db,
            $table: $db.trackerFields,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> trackerRecordsRefs(
    Expression<bool> Function($$TrackerRecordsTableFilterComposer f) f,
  ) {
    final $$TrackerRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.trackerRecords,
      getReferencedColumn: (t) => t.trackerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrackerRecordsTableFilterComposer(
            $db: $db,
            $table: $db.trackerRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TrackersTableOrderingComposer
    extends Composer<_$AppDatabase, $TrackersTable> {
  $$TrackersTableOrderingComposer({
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

  ColumnOrderings<String> get namaTracker => $composableBuilder(
    column: $table.namaTracker,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deskripsi => $composableBuilder(
    column: $table.deskripsi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ikon => $composableBuilder(
    column: $table.ikon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get warna => $composableBuilder(
    column: $table.warna,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get satuan => $composableBuilder(
    column: $table.satuan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get frekuensi => $composableBuilder(
    column: $table.frekuensi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get jenisTampilan => $composableBuilder(
    column: $table.jenisTampilan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dariTemplate => $composableBuilder(
    column: $table.dariTemplate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get jamPengingat => $composableBuilder(
    column: $table.jamPengingat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get diarsipkan => $composableBuilder(
    column: $table.diarsipkan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsersTableOrderingComposer get userId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TrackersTableAnnotationComposer
    extends Composer<_$AppDatabase, $TrackersTable> {
  $$TrackersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get namaTracker => $composableBuilder(
    column: $table.namaTracker,
    builder: (column) => column,
  );

  GeneratedColumn<String> get deskripsi =>
      $composableBuilder(column: $table.deskripsi, builder: (column) => column);

  GeneratedColumn<String> get ikon =>
      $composableBuilder(column: $table.ikon, builder: (column) => column);

  GeneratedColumn<String> get warna =>
      $composableBuilder(column: $table.warna, builder: (column) => column);

  GeneratedColumn<String> get satuan =>
      $composableBuilder(column: $table.satuan, builder: (column) => column);

  GeneratedColumn<String> get frekuensi =>
      $composableBuilder(column: $table.frekuensi, builder: (column) => column);

  GeneratedColumn<String> get jenisTampilan => $composableBuilder(
    column: $table.jenisTampilan,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dariTemplate => $composableBuilder(
    column: $table.dariTemplate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get jamPengingat => $composableBuilder(
    column: $table.jamPengingat,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get diarsipkan => $composableBuilder(
    column: $table.diarsipkan,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  $$UsersTableAnnotationComposer get userId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> trackerFieldsRefs<T extends Object>(
    Expression<T> Function($$TrackerFieldsTableAnnotationComposer a) f,
  ) {
    final $$TrackerFieldsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.trackerFields,
      getReferencedColumn: (t) => t.trackerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrackerFieldsTableAnnotationComposer(
            $db: $db,
            $table: $db.trackerFields,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> trackerRecordsRefs<T extends Object>(
    Expression<T> Function($$TrackerRecordsTableAnnotationComposer a) f,
  ) {
    final $$TrackerRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.trackerRecords,
      getReferencedColumn: (t) => t.trackerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrackerRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.trackerRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TrackersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TrackersTable,
          Tracker,
          $$TrackersTableFilterComposer,
          $$TrackersTableOrderingComposer,
          $$TrackersTableAnnotationComposer,
          $$TrackersTableCreateCompanionBuilder,
          $$TrackersTableUpdateCompanionBuilder,
          (Tracker, $$TrackersTableReferences),
          Tracker,
          PrefetchHooks Function({
            bool userId,
            bool trackerFieldsRefs,
            bool trackerRecordsRefs,
          })
        > {
  $$TrackersTableTableManager(_$AppDatabase db, $TrackersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TrackersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TrackersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TrackersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> namaTracker = const Value.absent(),
                Value<String?> deskripsi = const Value.absent(),
                Value<String> ikon = const Value.absent(),
                Value<String?> warna = const Value.absent(),
                Value<String?> satuan = const Value.absent(),
                Value<String> frekuensi = const Value.absent(),
                Value<String> jenisTampilan = const Value.absent(),
                Value<String?> dariTemplate = const Value.absent(),
                Value<String?> jamPengingat = const Value.absent(),
                Value<bool> diarsipkan = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrackersCompanion(
                id: id,
                userId: userId,
                namaTracker: namaTracker,
                deskripsi: deskripsi,
                ikon: ikon,
                warna: warna,
                satuan: satuan,
                frekuensi: frekuensi,
                jenisTampilan: jenisTampilan,
                dariTemplate: dariTemplate,
                jamPengingat: jamPengingat,
                diarsipkan: diarsipkan,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String namaTracker,
                Value<String?> deskripsi = const Value.absent(),
                Value<String> ikon = const Value.absent(),
                Value<String?> warna = const Value.absent(),
                Value<String?> satuan = const Value.absent(),
                Value<String> frekuensi = const Value.absent(),
                Value<String> jenisTampilan = const Value.absent(),
                Value<String?> dariTemplate = const Value.absent(),
                Value<String?> jamPengingat = const Value.absent(),
                Value<bool> diarsipkan = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrackersCompanion.insert(
                id: id,
                userId: userId,
                namaTracker: namaTracker,
                deskripsi: deskripsi,
                ikon: ikon,
                warna: warna,
                satuan: satuan,
                frekuensi: frekuensi,
                jenisTampilan: jenisTampilan,
                dariTemplate: dariTemplate,
                jamPengingat: jamPengingat,
                diarsipkan: diarsipkan,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TrackersTable, Tracker>(table),
                  $$TrackersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                userId = false,
                trackerFieldsRefs = false,
                trackerRecordsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (trackerFieldsRefs) db.trackerFields,
                    if (trackerRecordsRefs) db.trackerRecords,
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
                        if (userId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.userId,
                            referencedTable: $$TrackersTableReferences
                                ._userIdTable(db),
                            referencedColumn: $$TrackersTableReferences
                                ._userIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (trackerFieldsRefs)
                        await $_getPrefetchedDataByColumns<
                          Tracker,
                          $TrackersTable,
                          TrackerField,
                          $TrackerFieldsTable
                        >(
                          currentTable: table,
                          referencedTable: $$TrackersTableReferences
                              ._trackerFieldsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TrackersTableReferences(
                                db,
                                table,
                                p0,
                              ).trackerFieldsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'tracker_id',
                          typedResults: items,
                        ),
                      if (trackerRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          Tracker,
                          $TrackersTable,
                          TrackerRecord,
                          $TrackerRecordsTable
                        >(
                          currentTable: table,
                          referencedTable: $$TrackersTableReferences
                              ._trackerRecordsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TrackersTableReferences(
                                db,
                                table,
                                p0,
                              ).trackerRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'tracker_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$TrackersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TrackersTable,
      Tracker,
      $$TrackersTableFilterComposer,
      $$TrackersTableOrderingComposer,
      $$TrackersTableAnnotationComposer,
      $$TrackersTableCreateCompanionBuilder,
      $$TrackersTableUpdateCompanionBuilder,
      (Tracker, $$TrackersTableReferences),
      Tracker,
      PrefetchHooks Function({
        bool userId,
        bool trackerFieldsRefs,
        bool trackerRecordsRefs,
      })
    >;
typedef $$TrackerFieldsTableCreateCompanionBuilder =
    TrackerFieldsCompanion Function({
      required String id,
      required String trackerId,
      required String label,
      required String tipeKolom,
      Value<bool> wajib,
      Value<String?> opsi,
      Value<String?> nilaiDefault,
      Value<double?> nilaiMinimum,
      Value<double?> nilaiMaksimum,
      Value<String?> satuan,
      Value<String?> teksBantuan,
      Value<String?> pesanKesalahan,
      required int urutan,
      required String createdAt,
      required String updatedAt,
      Value<int> rowid,
    });
typedef $$TrackerFieldsTableUpdateCompanionBuilder =
    TrackerFieldsCompanion Function({
      Value<String> id,
      Value<String> trackerId,
      Value<String> label,
      Value<String> tipeKolom,
      Value<bool> wajib,
      Value<String?> opsi,
      Value<String?> nilaiDefault,
      Value<double?> nilaiMinimum,
      Value<double?> nilaiMaksimum,
      Value<String?> satuan,
      Value<String?> teksBantuan,
      Value<String?> pesanKesalahan,
      Value<int> urutan,
      Value<String> createdAt,
      Value<String> updatedAt,
      Value<int> rowid,
    });

final class $$TrackerFieldsTableReferences
    extends BaseReferences<_$AppDatabase, $TrackerFieldsTable, TrackerField> {
  $$TrackerFieldsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TrackersTable _trackerIdTable(_$AppDatabase db) =>
      db.trackers.createAlias('tracker_fields__tracker_id__trackers__id');

  $$TrackersTableProcessedTableManager get trackerId {
    final $_column = $_itemColumn<String>('tracker_id')!;

    final manager = $$TrackersTableTableManager(
      $_db,
      $_db.trackers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_trackerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$TrackerValuesTable, List<TrackerValue>>
  _trackerValuesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.trackerValues,
    aliasName: 'tracker_fields__id__tracker_values__field_id',
  );

  $$TrackerValuesTableProcessedTableManager get trackerValuesRefs {
    final manager = $$TrackerValuesTableTableManager(
      $_db,
      $_db.trackerValues,
    ).filter((f) => f.fieldId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_trackerValuesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TrackerFieldsTableFilterComposer
    extends Composer<_$AppDatabase, $TrackerFieldsTable> {
  $$TrackerFieldsTableFilterComposer({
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

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipeKolom => $composableBuilder(
    column: $table.tipeKolom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get wajib => $composableBuilder(
    column: $table.wajib,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get opsi => $composableBuilder(
    column: $table.opsi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nilaiDefault => $composableBuilder(
    column: $table.nilaiDefault,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get nilaiMinimum => $composableBuilder(
    column: $table.nilaiMinimum,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get nilaiMaksimum => $composableBuilder(
    column: $table.nilaiMaksimum,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get satuan => $composableBuilder(
    column: $table.satuan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get teksBantuan => $composableBuilder(
    column: $table.teksBantuan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pesanKesalahan => $composableBuilder(
    column: $table.pesanKesalahan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get urutan => $composableBuilder(
    column: $table.urutan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$TrackersTableFilterComposer get trackerId {
    final $$TrackersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trackerId,
      referencedTable: $db.trackers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrackersTableFilterComposer(
            $db: $db,
            $table: $db.trackers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> trackerValuesRefs(
    Expression<bool> Function($$TrackerValuesTableFilterComposer f) f,
  ) {
    final $$TrackerValuesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.trackerValues,
      getReferencedColumn: (t) => t.fieldId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrackerValuesTableFilterComposer(
            $db: $db,
            $table: $db.trackerValues,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TrackerFieldsTableOrderingComposer
    extends Composer<_$AppDatabase, $TrackerFieldsTable> {
  $$TrackerFieldsTableOrderingComposer({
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

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipeKolom => $composableBuilder(
    column: $table.tipeKolom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get wajib => $composableBuilder(
    column: $table.wajib,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get opsi => $composableBuilder(
    column: $table.opsi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nilaiDefault => $composableBuilder(
    column: $table.nilaiDefault,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get nilaiMinimum => $composableBuilder(
    column: $table.nilaiMinimum,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get nilaiMaksimum => $composableBuilder(
    column: $table.nilaiMaksimum,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get satuan => $composableBuilder(
    column: $table.satuan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get teksBantuan => $composableBuilder(
    column: $table.teksBantuan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pesanKesalahan => $composableBuilder(
    column: $table.pesanKesalahan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get urutan => $composableBuilder(
    column: $table.urutan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$TrackersTableOrderingComposer get trackerId {
    final $$TrackersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trackerId,
      referencedTable: $db.trackers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrackersTableOrderingComposer(
            $db: $db,
            $table: $db.trackers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TrackerFieldsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TrackerFieldsTable> {
  $$TrackerFieldsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<String> get tipeKolom =>
      $composableBuilder(column: $table.tipeKolom, builder: (column) => column);

  GeneratedColumn<bool> get wajib =>
      $composableBuilder(column: $table.wajib, builder: (column) => column);

  GeneratedColumn<String> get opsi =>
      $composableBuilder(column: $table.opsi, builder: (column) => column);

  GeneratedColumn<String> get nilaiDefault => $composableBuilder(
    column: $table.nilaiDefault,
    builder: (column) => column,
  );

  GeneratedColumn<double> get nilaiMinimum => $composableBuilder(
    column: $table.nilaiMinimum,
    builder: (column) => column,
  );

  GeneratedColumn<double> get nilaiMaksimum => $composableBuilder(
    column: $table.nilaiMaksimum,
    builder: (column) => column,
  );

  GeneratedColumn<String> get satuan =>
      $composableBuilder(column: $table.satuan, builder: (column) => column);

  GeneratedColumn<String> get teksBantuan => $composableBuilder(
    column: $table.teksBantuan,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pesanKesalahan => $composableBuilder(
    column: $table.pesanKesalahan,
    builder: (column) => column,
  );

  GeneratedColumn<int> get urutan =>
      $composableBuilder(column: $table.urutan, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$TrackersTableAnnotationComposer get trackerId {
    final $$TrackersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trackerId,
      referencedTable: $db.trackers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrackersTableAnnotationComposer(
            $db: $db,
            $table: $db.trackers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> trackerValuesRefs<T extends Object>(
    Expression<T> Function($$TrackerValuesTableAnnotationComposer a) f,
  ) {
    final $$TrackerValuesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.trackerValues,
      getReferencedColumn: (t) => t.fieldId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrackerValuesTableAnnotationComposer(
            $db: $db,
            $table: $db.trackerValues,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TrackerFieldsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TrackerFieldsTable,
          TrackerField,
          $$TrackerFieldsTableFilterComposer,
          $$TrackerFieldsTableOrderingComposer,
          $$TrackerFieldsTableAnnotationComposer,
          $$TrackerFieldsTableCreateCompanionBuilder,
          $$TrackerFieldsTableUpdateCompanionBuilder,
          (TrackerField, $$TrackerFieldsTableReferences),
          TrackerField,
          PrefetchHooks Function({bool trackerId, bool trackerValuesRefs})
        > {
  $$TrackerFieldsTableTableManager(_$AppDatabase db, $TrackerFieldsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TrackerFieldsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TrackerFieldsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TrackerFieldsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> trackerId = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<String> tipeKolom = const Value.absent(),
                Value<bool> wajib = const Value.absent(),
                Value<String?> opsi = const Value.absent(),
                Value<String?> nilaiDefault = const Value.absent(),
                Value<double?> nilaiMinimum = const Value.absent(),
                Value<double?> nilaiMaksimum = const Value.absent(),
                Value<String?> satuan = const Value.absent(),
                Value<String?> teksBantuan = const Value.absent(),
                Value<String?> pesanKesalahan = const Value.absent(),
                Value<int> urutan = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrackerFieldsCompanion(
                id: id,
                trackerId: trackerId,
                label: label,
                tipeKolom: tipeKolom,
                wajib: wajib,
                opsi: opsi,
                nilaiDefault: nilaiDefault,
                nilaiMinimum: nilaiMinimum,
                nilaiMaksimum: nilaiMaksimum,
                satuan: satuan,
                teksBantuan: teksBantuan,
                pesanKesalahan: pesanKesalahan,
                urutan: urutan,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String trackerId,
                required String label,
                required String tipeKolom,
                Value<bool> wajib = const Value.absent(),
                Value<String?> opsi = const Value.absent(),
                Value<String?> nilaiDefault = const Value.absent(),
                Value<double?> nilaiMinimum = const Value.absent(),
                Value<double?> nilaiMaksimum = const Value.absent(),
                Value<String?> satuan = const Value.absent(),
                Value<String?> teksBantuan = const Value.absent(),
                Value<String?> pesanKesalahan = const Value.absent(),
                required int urutan,
                required String createdAt,
                required String updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => TrackerFieldsCompanion.insert(
                id: id,
                trackerId: trackerId,
                label: label,
                tipeKolom: tipeKolom,
                wajib: wajib,
                opsi: opsi,
                nilaiDefault: nilaiDefault,
                nilaiMinimum: nilaiMinimum,
                nilaiMaksimum: nilaiMaksimum,
                satuan: satuan,
                teksBantuan: teksBantuan,
                pesanKesalahan: pesanKesalahan,
                urutan: urutan,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TrackerFieldsTable, TrackerField>(table),
                  $$TrackerFieldsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({trackerId = false, trackerValuesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (trackerValuesRefs) db.trackerValues,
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
                        if (trackerId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.trackerId,
                            referencedTable: $$TrackerFieldsTableReferences
                                ._trackerIdTable(db),
                            referencedColumn: $$TrackerFieldsTableReferences
                                ._trackerIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (trackerValuesRefs)
                        await $_getPrefetchedDataByColumns<
                          TrackerField,
                          $TrackerFieldsTable,
                          TrackerValue,
                          $TrackerValuesTable
                        >(
                          currentTable: table,
                          referencedTable: $$TrackerFieldsTableReferences
                              ._trackerValuesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TrackerFieldsTableReferences(
                                db,
                                table,
                                p0,
                              ).trackerValuesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'field_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$TrackerFieldsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TrackerFieldsTable,
      TrackerField,
      $$TrackerFieldsTableFilterComposer,
      $$TrackerFieldsTableOrderingComposer,
      $$TrackerFieldsTableAnnotationComposer,
      $$TrackerFieldsTableCreateCompanionBuilder,
      $$TrackerFieldsTableUpdateCompanionBuilder,
      (TrackerField, $$TrackerFieldsTableReferences),
      TrackerField,
      PrefetchHooks Function({bool trackerId, bool trackerValuesRefs})
    >;
typedef $$TrackerRecordsTableCreateCompanionBuilder =
    TrackerRecordsCompanion Function({
      required String id,
      required String trackerId,
      required String waktu,
      required String judulRingkas,
      Value<String?> catatan,
      Value<bool> favorit,
      required String createdAt,
      required String updatedAt,
      Value<String?> deletedAt,
      Value<int> rowid,
    });
typedef $$TrackerRecordsTableUpdateCompanionBuilder =
    TrackerRecordsCompanion Function({
      Value<String> id,
      Value<String> trackerId,
      Value<String> waktu,
      Value<String> judulRingkas,
      Value<String?> catatan,
      Value<bool> favorit,
      Value<String> createdAt,
      Value<String> updatedAt,
      Value<String?> deletedAt,
      Value<int> rowid,
    });

final class $$TrackerRecordsTableReferences
    extends BaseReferences<_$AppDatabase, $TrackerRecordsTable, TrackerRecord> {
  $$TrackerRecordsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TrackersTable _trackerIdTable(_$AppDatabase db) =>
      db.trackers.createAlias('tracker_records__tracker_id__trackers__id');

  $$TrackersTableProcessedTableManager get trackerId {
    final $_column = $_itemColumn<String>('tracker_id')!;

    final manager = $$TrackersTableTableManager(
      $_db,
      $_db.trackers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_trackerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$TrackerValuesTable, List<TrackerValue>>
  _trackerValuesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.trackerValues,
    aliasName: 'tracker_records__id__tracker_values__record_id',
  );

  $$TrackerValuesTableProcessedTableManager get trackerValuesRefs {
    final manager = $$TrackerValuesTableTableManager(
      $_db,
      $_db.trackerValues,
    ).filter((f) => f.recordId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_trackerValuesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TrackerRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $TrackerRecordsTable> {
  $$TrackerRecordsTableFilterComposer({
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

  ColumnFilters<String> get waktu => $composableBuilder(
    column: $table.waktu,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get judulRingkas => $composableBuilder(
    column: $table.judulRingkas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get favorit => $composableBuilder(
    column: $table.favorit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$TrackersTableFilterComposer get trackerId {
    final $$TrackersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trackerId,
      referencedTable: $db.trackers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrackersTableFilterComposer(
            $db: $db,
            $table: $db.trackers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> trackerValuesRefs(
    Expression<bool> Function($$TrackerValuesTableFilterComposer f) f,
  ) {
    final $$TrackerValuesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.trackerValues,
      getReferencedColumn: (t) => t.recordId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrackerValuesTableFilterComposer(
            $db: $db,
            $table: $db.trackerValues,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TrackerRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $TrackerRecordsTable> {
  $$TrackerRecordsTableOrderingComposer({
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

  ColumnOrderings<String> get waktu => $composableBuilder(
    column: $table.waktu,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get judulRingkas => $composableBuilder(
    column: $table.judulRingkas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get favorit => $composableBuilder(
    column: $table.favorit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$TrackersTableOrderingComposer get trackerId {
    final $$TrackersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trackerId,
      referencedTable: $db.trackers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrackersTableOrderingComposer(
            $db: $db,
            $table: $db.trackers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TrackerRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TrackerRecordsTable> {
  $$TrackerRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get waktu =>
      $composableBuilder(column: $table.waktu, builder: (column) => column);

  GeneratedColumn<String> get judulRingkas => $composableBuilder(
    column: $table.judulRingkas,
    builder: (column) => column,
  );

  GeneratedColumn<String> get catatan =>
      $composableBuilder(column: $table.catatan, builder: (column) => column);

  GeneratedColumn<bool> get favorit =>
      $composableBuilder(column: $table.favorit, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  $$TrackersTableAnnotationComposer get trackerId {
    final $$TrackersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trackerId,
      referencedTable: $db.trackers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrackersTableAnnotationComposer(
            $db: $db,
            $table: $db.trackers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> trackerValuesRefs<T extends Object>(
    Expression<T> Function($$TrackerValuesTableAnnotationComposer a) f,
  ) {
    final $$TrackerValuesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.trackerValues,
      getReferencedColumn: (t) => t.recordId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrackerValuesTableAnnotationComposer(
            $db: $db,
            $table: $db.trackerValues,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TrackerRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TrackerRecordsTable,
          TrackerRecord,
          $$TrackerRecordsTableFilterComposer,
          $$TrackerRecordsTableOrderingComposer,
          $$TrackerRecordsTableAnnotationComposer,
          $$TrackerRecordsTableCreateCompanionBuilder,
          $$TrackerRecordsTableUpdateCompanionBuilder,
          (TrackerRecord, $$TrackerRecordsTableReferences),
          TrackerRecord,
          PrefetchHooks Function({bool trackerId, bool trackerValuesRefs})
        > {
  $$TrackerRecordsTableTableManager(
    _$AppDatabase db,
    $TrackerRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TrackerRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TrackerRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TrackerRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> trackerId = const Value.absent(),
                Value<String> waktu = const Value.absent(),
                Value<String> judulRingkas = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<bool> favorit = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrackerRecordsCompanion(
                id: id,
                trackerId: trackerId,
                waktu: waktu,
                judulRingkas: judulRingkas,
                catatan: catatan,
                favorit: favorit,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String trackerId,
                required String waktu,
                required String judulRingkas,
                Value<String?> catatan = const Value.absent(),
                Value<bool> favorit = const Value.absent(),
                required String createdAt,
                required String updatedAt,
                Value<String?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrackerRecordsCompanion.insert(
                id: id,
                trackerId: trackerId,
                waktu: waktu,
                judulRingkas: judulRingkas,
                catatan: catatan,
                favorit: favorit,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TrackerRecordsTable, TrackerRecord>(table),
                  $$TrackerRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({trackerId = false, trackerValuesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (trackerValuesRefs) db.trackerValues,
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
                        if (trackerId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.trackerId,
                            referencedTable: $$TrackerRecordsTableReferences
                                ._trackerIdTable(db),
                            referencedColumn: $$TrackerRecordsTableReferences
                                ._trackerIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (trackerValuesRefs)
                        await $_getPrefetchedDataByColumns<
                          TrackerRecord,
                          $TrackerRecordsTable,
                          TrackerValue,
                          $TrackerValuesTable
                        >(
                          currentTable: table,
                          referencedTable: $$TrackerRecordsTableReferences
                              ._trackerValuesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TrackerRecordsTableReferences(
                                db,
                                table,
                                p0,
                              ).trackerValuesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'record_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$TrackerRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TrackerRecordsTable,
      TrackerRecord,
      $$TrackerRecordsTableFilterComposer,
      $$TrackerRecordsTableOrderingComposer,
      $$TrackerRecordsTableAnnotationComposer,
      $$TrackerRecordsTableCreateCompanionBuilder,
      $$TrackerRecordsTableUpdateCompanionBuilder,
      (TrackerRecord, $$TrackerRecordsTableReferences),
      TrackerRecord,
      PrefetchHooks Function({bool trackerId, bool trackerValuesRefs})
    >;
typedef $$TrackerValuesTableCreateCompanionBuilder =
    TrackerValuesCompanion Function({
      required String id,
      required String recordId,
      required String fieldId,
      Value<String?> nilaiTeks,
      Value<double?> nilaiAngka,
      Value<String?> nilaiTanggal,
      Value<String?> nilaiBerkas,
      Value<bool?> nilaiBool,
      Value<String?> nilaiJson,
      Value<int> rowid,
    });
typedef $$TrackerValuesTableUpdateCompanionBuilder =
    TrackerValuesCompanion Function({
      Value<String> id,
      Value<String> recordId,
      Value<String> fieldId,
      Value<String?> nilaiTeks,
      Value<double?> nilaiAngka,
      Value<String?> nilaiTanggal,
      Value<String?> nilaiBerkas,
      Value<bool?> nilaiBool,
      Value<String?> nilaiJson,
      Value<int> rowid,
    });

final class $$TrackerValuesTableReferences
    extends BaseReferences<_$AppDatabase, $TrackerValuesTable, TrackerValue> {
  $$TrackerValuesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TrackerRecordsTable _recordIdTable(_$AppDatabase db) => db
      .trackerRecords
      .createAlias('tracker_values__record_id__tracker_records__id');

  $$TrackerRecordsTableProcessedTableManager get recordId {
    final $_column = $_itemColumn<String>('record_id')!;

    final manager = $$TrackerRecordsTableTableManager(
      $_db,
      $_db.trackerRecords,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recordIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $TrackerFieldsTable _fieldIdTable(_$AppDatabase db) => db.trackerFields
      .createAlias('tracker_values__field_id__tracker_fields__id');

  $$TrackerFieldsTableProcessedTableManager get fieldId {
    final $_column = $_itemColumn<String>('field_id')!;

    final manager = $$TrackerFieldsTableTableManager(
      $_db,
      $_db.trackerFields,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_fieldIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TrackerValuesTableFilterComposer
    extends Composer<_$AppDatabase, $TrackerValuesTable> {
  $$TrackerValuesTableFilterComposer({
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

  ColumnFilters<String> get nilaiTeks => $composableBuilder(
    column: $table.nilaiTeks,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get nilaiAngka => $composableBuilder(
    column: $table.nilaiAngka,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nilaiTanggal => $composableBuilder(
    column: $table.nilaiTanggal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nilaiBerkas => $composableBuilder(
    column: $table.nilaiBerkas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get nilaiBool => $composableBuilder(
    column: $table.nilaiBool,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nilaiJson => $composableBuilder(
    column: $table.nilaiJson,
    builder: (column) => ColumnFilters(column),
  );

  $$TrackerRecordsTableFilterComposer get recordId {
    final $$TrackerRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recordId,
      referencedTable: $db.trackerRecords,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrackerRecordsTableFilterComposer(
            $db: $db,
            $table: $db.trackerRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TrackerFieldsTableFilterComposer get fieldId {
    final $$TrackerFieldsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.fieldId,
      referencedTable: $db.trackerFields,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrackerFieldsTableFilterComposer(
            $db: $db,
            $table: $db.trackerFields,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TrackerValuesTableOrderingComposer
    extends Composer<_$AppDatabase, $TrackerValuesTable> {
  $$TrackerValuesTableOrderingComposer({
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

  ColumnOrderings<String> get nilaiTeks => $composableBuilder(
    column: $table.nilaiTeks,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get nilaiAngka => $composableBuilder(
    column: $table.nilaiAngka,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nilaiTanggal => $composableBuilder(
    column: $table.nilaiTanggal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nilaiBerkas => $composableBuilder(
    column: $table.nilaiBerkas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get nilaiBool => $composableBuilder(
    column: $table.nilaiBool,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nilaiJson => $composableBuilder(
    column: $table.nilaiJson,
    builder: (column) => ColumnOrderings(column),
  );

  $$TrackerRecordsTableOrderingComposer get recordId {
    final $$TrackerRecordsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recordId,
      referencedTable: $db.trackerRecords,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrackerRecordsTableOrderingComposer(
            $db: $db,
            $table: $db.trackerRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TrackerFieldsTableOrderingComposer get fieldId {
    final $$TrackerFieldsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.fieldId,
      referencedTable: $db.trackerFields,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrackerFieldsTableOrderingComposer(
            $db: $db,
            $table: $db.trackerFields,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TrackerValuesTableAnnotationComposer
    extends Composer<_$AppDatabase, $TrackerValuesTable> {
  $$TrackerValuesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nilaiTeks =>
      $composableBuilder(column: $table.nilaiTeks, builder: (column) => column);

  GeneratedColumn<double> get nilaiAngka => $composableBuilder(
    column: $table.nilaiAngka,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nilaiTanggal => $composableBuilder(
    column: $table.nilaiTanggal,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nilaiBerkas => $composableBuilder(
    column: $table.nilaiBerkas,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get nilaiBool =>
      $composableBuilder(column: $table.nilaiBool, builder: (column) => column);

  GeneratedColumn<String> get nilaiJson =>
      $composableBuilder(column: $table.nilaiJson, builder: (column) => column);

  $$TrackerRecordsTableAnnotationComposer get recordId {
    final $$TrackerRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recordId,
      referencedTable: $db.trackerRecords,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrackerRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.trackerRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TrackerFieldsTableAnnotationComposer get fieldId {
    final $$TrackerFieldsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.fieldId,
      referencedTable: $db.trackerFields,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrackerFieldsTableAnnotationComposer(
            $db: $db,
            $table: $db.trackerFields,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TrackerValuesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TrackerValuesTable,
          TrackerValue,
          $$TrackerValuesTableFilterComposer,
          $$TrackerValuesTableOrderingComposer,
          $$TrackerValuesTableAnnotationComposer,
          $$TrackerValuesTableCreateCompanionBuilder,
          $$TrackerValuesTableUpdateCompanionBuilder,
          (TrackerValue, $$TrackerValuesTableReferences),
          TrackerValue,
          PrefetchHooks Function({bool recordId, bool fieldId})
        > {
  $$TrackerValuesTableTableManager(_$AppDatabase db, $TrackerValuesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TrackerValuesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TrackerValuesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TrackerValuesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> recordId = const Value.absent(),
                Value<String> fieldId = const Value.absent(),
                Value<String?> nilaiTeks = const Value.absent(),
                Value<double?> nilaiAngka = const Value.absent(),
                Value<String?> nilaiTanggal = const Value.absent(),
                Value<String?> nilaiBerkas = const Value.absent(),
                Value<bool?> nilaiBool = const Value.absent(),
                Value<String?> nilaiJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrackerValuesCompanion(
                id: id,
                recordId: recordId,
                fieldId: fieldId,
                nilaiTeks: nilaiTeks,
                nilaiAngka: nilaiAngka,
                nilaiTanggal: nilaiTanggal,
                nilaiBerkas: nilaiBerkas,
                nilaiBool: nilaiBool,
                nilaiJson: nilaiJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String recordId,
                required String fieldId,
                Value<String?> nilaiTeks = const Value.absent(),
                Value<double?> nilaiAngka = const Value.absent(),
                Value<String?> nilaiTanggal = const Value.absent(),
                Value<String?> nilaiBerkas = const Value.absent(),
                Value<bool?> nilaiBool = const Value.absent(),
                Value<String?> nilaiJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrackerValuesCompanion.insert(
                id: id,
                recordId: recordId,
                fieldId: fieldId,
                nilaiTeks: nilaiTeks,
                nilaiAngka: nilaiAngka,
                nilaiTanggal: nilaiTanggal,
                nilaiBerkas: nilaiBerkas,
                nilaiBool: nilaiBool,
                nilaiJson: nilaiJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TrackerValuesTable, TrackerValue>(table),
                  $$TrackerValuesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({recordId = false, fieldId = false}) {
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
                    if (recordId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.recordId,
                        referencedTable: $$TrackerValuesTableReferences
                            ._recordIdTable(db),
                        referencedColumn: $$TrackerValuesTableReferences
                            ._recordIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (fieldId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.fieldId,
                        referencedTable: $$TrackerValuesTableReferences
                            ._fieldIdTable(db),
                        referencedColumn: $$TrackerValuesTableReferences
                            ._fieldIdTable(db)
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

typedef $$TrackerValuesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TrackerValuesTable,
      TrackerValue,
      $$TrackerValuesTableFilterComposer,
      $$TrackerValuesTableOrderingComposer,
      $$TrackerValuesTableAnnotationComposer,
      $$TrackerValuesTableCreateCompanionBuilder,
      $$TrackerValuesTableUpdateCompanionBuilder,
      (TrackerValue, $$TrackerValuesTableReferences),
      TrackerValue,
      PrefetchHooks Function({bool recordId, bool fieldId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UsersTableTableManager get users =>
      $$UsersTableTableManager(_db, _db.users);
  $$WalletsTableTableManager get wallets =>
      $$WalletsTableTableManager(_db, _db.wallets);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db, _db.categories);
  $$BudgetsTableTableManager get budgets =>
      $$BudgetsTableTableManager(_db, _db.budgets);
  $$TransactionsTableTableManager get transactions =>
      $$TransactionsTableTableManager(_db, _db.transactions);
  $$SchedulesTableTableManager get schedules =>
      $$SchedulesTableTableManager(_db, _db.schedules);
  $$GoalsTableTableManager get goals =>
      $$GoalsTableTableManager(_db, _db.goals);
  $$NotificationsTableTableManager get notifications =>
      $$NotificationsTableTableManager(_db, _db.notifications);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
  $$TrackersTableTableManager get trackers =>
      $$TrackersTableTableManager(_db, _db.trackers);
  $$TrackerFieldsTableTableManager get trackerFields =>
      $$TrackerFieldsTableTableManager(_db, _db.trackerFields);
  $$TrackerRecordsTableTableManager get trackerRecords =>
      $$TrackerRecordsTableTableManager(_db, _db.trackerRecords);
  $$TrackerValuesTableTableManager get trackerValues =>
      $$TrackerValuesTableTableManager(_db, _db.trackerValues);
}
