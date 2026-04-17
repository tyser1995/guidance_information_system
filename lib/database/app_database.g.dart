// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $UsersTableTable extends UsersTable
    with TableInfo<$UsersTableTable, UsersTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UsersTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _usernameMeta = const VerificationMeta(
    'username',
  );
  @override
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
    'username',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _passwordHashMeta = const VerificationMeta(
    'passwordHash',
  );
  @override
  late final GeneratedColumn<String> passwordHash = GeneratedColumn<String>(
    'password_hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _saltMeta = const VerificationMeta('salt');
  @override
  late final GeneratedColumn<String> salt = GeneratedColumn<String>(
    'salt',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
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
  static const VerificationMeta _fullNameMeta = const VerificationMeta(
    'fullName',
  );
  @override
  late final GeneratedColumn<String> fullName = GeneratedColumn<String>(
    'full_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _collegeMeta = const VerificationMeta(
    'college',
  );
  @override
  late final GeneratedColumn<String> college = GeneratedColumn<String>(
    'college',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  static const VerificationMeta _lastLoginMeta = const VerificationMeta(
    'lastLogin',
  );
  @override
  late final GeneratedColumn<DateTime> lastLogin = GeneratedColumn<DateTime>(
    'last_login',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _loginAttemptsMeta = const VerificationMeta(
    'loginAttempts',
  );
  @override
  late final GeneratedColumn<int> loginAttempts = GeneratedColumn<int>(
    'login_attempts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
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
    username,
    passwordHash,
    salt,
    role,
    fullName,
    email,
    college,
    isActive,
    lastLogin,
    loginAttempts,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'users';
  @override
  VerificationContext validateIntegrity(
    Insertable<UsersTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
      );
    } else if (isInserting) {
      context.missing(_usernameMeta);
    }
    if (data.containsKey('password_hash')) {
      context.handle(
        _passwordHashMeta,
        passwordHash.isAcceptableOrUnknown(
          data['password_hash']!,
          _passwordHashMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_passwordHashMeta);
    }
    if (data.containsKey('salt')) {
      context.handle(
        _saltMeta,
        salt.isAcceptableOrUnknown(data['salt']!, _saltMeta),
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
    if (data.containsKey('full_name')) {
      context.handle(
        _fullNameMeta,
        fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fullNameMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('college')) {
      context.handle(
        _collegeMeta,
        college.isAcceptableOrUnknown(data['college']!, _collegeMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('last_login')) {
      context.handle(
        _lastLoginMeta,
        lastLogin.isAcceptableOrUnknown(data['last_login']!, _lastLoginMeta),
      );
    }
    if (data.containsKey('login_attempts')) {
      context.handle(
        _loginAttemptsMeta,
        loginAttempts.isAcceptableOrUnknown(
          data['login_attempts']!,
          _loginAttemptsMeta,
        ),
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
  UsersTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UsersTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      )!,
      passwordHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}password_hash'],
      )!,
      salt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}salt'],
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      fullName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}full_name'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      ),
      college: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}college'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      lastLogin: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_login'],
      ),
      loginAttempts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}login_attempts'],
      )!,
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
  $UsersTableTable createAlias(String alias) {
    return $UsersTableTable(attachedDatabase, alias);
  }
}

class UsersTableData extends DataClass implements Insertable<UsersTableData> {
  final String id;
  final String username;
  final String passwordHash;
  final String salt;
  final String role;
  final String fullName;
  final String? email;
  final String? college;
  final bool isActive;
  final DateTime? lastLogin;
  final int loginAttempts;
  final DateTime createdAt;
  final DateTime updatedAt;
  const UsersTableData({
    required this.id,
    required this.username,
    required this.passwordHash,
    required this.salt,
    required this.role,
    required this.fullName,
    this.email,
    this.college,
    required this.isActive,
    this.lastLogin,
    required this.loginAttempts,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['username'] = Variable<String>(username);
    map['password_hash'] = Variable<String>(passwordHash);
    map['salt'] = Variable<String>(salt);
    map['role'] = Variable<String>(role);
    map['full_name'] = Variable<String>(fullName);
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || college != null) {
      map['college'] = Variable<String>(college);
    }
    map['is_active'] = Variable<bool>(isActive);
    if (!nullToAbsent || lastLogin != null) {
      map['last_login'] = Variable<DateTime>(lastLogin);
    }
    map['login_attempts'] = Variable<int>(loginAttempts);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  UsersTableCompanion toCompanion(bool nullToAbsent) {
    return UsersTableCompanion(
      id: Value(id),
      username: Value(username),
      passwordHash: Value(passwordHash),
      salt: Value(salt),
      role: Value(role),
      fullName: Value(fullName),
      email: email == null && nullToAbsent
          ? const Value.absent()
          : Value(email),
      college: college == null && nullToAbsent
          ? const Value.absent()
          : Value(college),
      isActive: Value(isActive),
      lastLogin: lastLogin == null && nullToAbsent
          ? const Value.absent()
          : Value(lastLogin),
      loginAttempts: Value(loginAttempts),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory UsersTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UsersTableData(
      id: serializer.fromJson<String>(json['id']),
      username: serializer.fromJson<String>(json['username']),
      passwordHash: serializer.fromJson<String>(json['passwordHash']),
      salt: serializer.fromJson<String>(json['salt']),
      role: serializer.fromJson<String>(json['role']),
      fullName: serializer.fromJson<String>(json['fullName']),
      email: serializer.fromJson<String?>(json['email']),
      college: serializer.fromJson<String?>(json['college']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      lastLogin: serializer.fromJson<DateTime?>(json['lastLogin']),
      loginAttempts: serializer.fromJson<int>(json['loginAttempts']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'username': serializer.toJson<String>(username),
      'passwordHash': serializer.toJson<String>(passwordHash),
      'salt': serializer.toJson<String>(salt),
      'role': serializer.toJson<String>(role),
      'fullName': serializer.toJson<String>(fullName),
      'email': serializer.toJson<String?>(email),
      'college': serializer.toJson<String?>(college),
      'isActive': serializer.toJson<bool>(isActive),
      'lastLogin': serializer.toJson<DateTime?>(lastLogin),
      'loginAttempts': serializer.toJson<int>(loginAttempts),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  UsersTableData copyWith({
    String? id,
    String? username,
    String? passwordHash,
    String? salt,
    String? role,
    String? fullName,
    Value<String?> email = const Value.absent(),
    Value<String?> college = const Value.absent(),
    bool? isActive,
    Value<DateTime?> lastLogin = const Value.absent(),
    int? loginAttempts,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => UsersTableData(
    id: id ?? this.id,
    username: username ?? this.username,
    passwordHash: passwordHash ?? this.passwordHash,
    salt: salt ?? this.salt,
    role: role ?? this.role,
    fullName: fullName ?? this.fullName,
    email: email.present ? email.value : this.email,
    college: college.present ? college.value : this.college,
    isActive: isActive ?? this.isActive,
    lastLogin: lastLogin.present ? lastLogin.value : this.lastLogin,
    loginAttempts: loginAttempts ?? this.loginAttempts,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  UsersTableData copyWithCompanion(UsersTableCompanion data) {
    return UsersTableData(
      id: data.id.present ? data.id.value : this.id,
      username: data.username.present ? data.username.value : this.username,
      passwordHash: data.passwordHash.present
          ? data.passwordHash.value
          : this.passwordHash,
      salt: data.salt.present ? data.salt.value : this.salt,
      role: data.role.present ? data.role.value : this.role,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      email: data.email.present ? data.email.value : this.email,
      college: data.college.present ? data.college.value : this.college,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      lastLogin: data.lastLogin.present ? data.lastLogin.value : this.lastLogin,
      loginAttempts: data.loginAttempts.present
          ? data.loginAttempts.value
          : this.loginAttempts,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UsersTableData(')
          ..write('id: $id, ')
          ..write('username: $username, ')
          ..write('passwordHash: $passwordHash, ')
          ..write('salt: $salt, ')
          ..write('role: $role, ')
          ..write('fullName: $fullName, ')
          ..write('email: $email, ')
          ..write('college: $college, ')
          ..write('isActive: $isActive, ')
          ..write('lastLogin: $lastLogin, ')
          ..write('loginAttempts: $loginAttempts, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    username,
    passwordHash,
    salt,
    role,
    fullName,
    email,
    college,
    isActive,
    lastLogin,
    loginAttempts,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UsersTableData &&
          other.id == this.id &&
          other.username == this.username &&
          other.passwordHash == this.passwordHash &&
          other.salt == this.salt &&
          other.role == this.role &&
          other.fullName == this.fullName &&
          other.email == this.email &&
          other.college == this.college &&
          other.isActive == this.isActive &&
          other.lastLogin == this.lastLogin &&
          other.loginAttempts == this.loginAttempts &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class UsersTableCompanion extends UpdateCompanion<UsersTableData> {
  final Value<String> id;
  final Value<String> username;
  final Value<String> passwordHash;
  final Value<String> salt;
  final Value<String> role;
  final Value<String> fullName;
  final Value<String?> email;
  final Value<String?> college;
  final Value<bool> isActive;
  final Value<DateTime?> lastLogin;
  final Value<int> loginAttempts;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const UsersTableCompanion({
    this.id = const Value.absent(),
    this.username = const Value.absent(),
    this.passwordHash = const Value.absent(),
    this.salt = const Value.absent(),
    this.role = const Value.absent(),
    this.fullName = const Value.absent(),
    this.email = const Value.absent(),
    this.college = const Value.absent(),
    this.isActive = const Value.absent(),
    this.lastLogin = const Value.absent(),
    this.loginAttempts = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UsersTableCompanion.insert({
    required String id,
    required String username,
    required String passwordHash,
    this.salt = const Value.absent(),
    required String role,
    required String fullName,
    this.email = const Value.absent(),
    this.college = const Value.absent(),
    this.isActive = const Value.absent(),
    this.lastLogin = const Value.absent(),
    this.loginAttempts = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       username = Value(username),
       passwordHash = Value(passwordHash),
       role = Value(role),
       fullName = Value(fullName);
  static Insertable<UsersTableData> custom({
    Expression<String>? id,
    Expression<String>? username,
    Expression<String>? passwordHash,
    Expression<String>? salt,
    Expression<String>? role,
    Expression<String>? fullName,
    Expression<String>? email,
    Expression<String>? college,
    Expression<bool>? isActive,
    Expression<DateTime>? lastLogin,
    Expression<int>? loginAttempts,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (username != null) 'username': username,
      if (passwordHash != null) 'password_hash': passwordHash,
      if (salt != null) 'salt': salt,
      if (role != null) 'role': role,
      if (fullName != null) 'full_name': fullName,
      if (email != null) 'email': email,
      if (college != null) 'college': college,
      if (isActive != null) 'is_active': isActive,
      if (lastLogin != null) 'last_login': lastLogin,
      if (loginAttempts != null) 'login_attempts': loginAttempts,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UsersTableCompanion copyWith({
    Value<String>? id,
    Value<String>? username,
    Value<String>? passwordHash,
    Value<String>? salt,
    Value<String>? role,
    Value<String>? fullName,
    Value<String?>? email,
    Value<String?>? college,
    Value<bool>? isActive,
    Value<DateTime?>? lastLogin,
    Value<int>? loginAttempts,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return UsersTableCompanion(
      id: id ?? this.id,
      username: username ?? this.username,
      passwordHash: passwordHash ?? this.passwordHash,
      salt: salt ?? this.salt,
      role: role ?? this.role,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      college: college ?? this.college,
      isActive: isActive ?? this.isActive,
      lastLogin: lastLogin ?? this.lastLogin,
      loginAttempts: loginAttempts ?? this.loginAttempts,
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
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (passwordHash.present) {
      map['password_hash'] = Variable<String>(passwordHash.value);
    }
    if (salt.present) {
      map['salt'] = Variable<String>(salt.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (college.present) {
      map['college'] = Variable<String>(college.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (lastLogin.present) {
      map['last_login'] = Variable<DateTime>(lastLogin.value);
    }
    if (loginAttempts.present) {
      map['login_attempts'] = Variable<int>(loginAttempts.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UsersTableCompanion(')
          ..write('id: $id, ')
          ..write('username: $username, ')
          ..write('passwordHash: $passwordHash, ')
          ..write('salt: $salt, ')
          ..write('role: $role, ')
          ..write('fullName: $fullName, ')
          ..write('email: $email, ')
          ..write('college: $college, ')
          ..write('isActive: $isActive, ')
          ..write('lastLogin: $lastLogin, ')
          ..write('loginAttempts: $loginAttempts, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StudentsTableTable extends StudentsTable
    with TableInfo<$StudentsTableTable, StudentsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StudentsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _studentIdMeta = const VerificationMeta(
    'studentId',
  );
  @override
  late final GeneratedColumn<String> studentId = GeneratedColumn<String>(
    'student_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _firstNameMeta = const VerificationMeta(
    'firstName',
  );
  @override
  late final GeneratedColumn<String> firstName = GeneratedColumn<String>(
    'first_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _middleNameMeta = const VerificationMeta(
    'middleName',
  );
  @override
  late final GeneratedColumn<String> middleName = GeneratedColumn<String>(
    'middle_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastNameMeta = const VerificationMeta(
    'lastName',
  );
  @override
  late final GeneratedColumn<String> lastName = GeneratedColumn<String>(
    'last_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _suffixMeta = const VerificationMeta('suffix');
  @override
  late final GeneratedColumn<String> suffix = GeneratedColumn<String>(
    'suffix',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _genderMeta = const VerificationMeta('gender');
  @override
  late final GeneratedColumn<String> gender = GeneratedColumn<String>(
    'gender',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _birthDateMeta = const VerificationMeta(
    'birthDate',
  );
  @override
  late final GeneratedColumn<DateTime> birthDate = GeneratedColumn<DateTime>(
    'birth_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _birthPlaceMeta = const VerificationMeta(
    'birthPlace',
  );
  @override
  late final GeneratedColumn<String> birthPlace = GeneratedColumn<String>(
    'birth_place',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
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
  static const VerificationMeta _religionMeta = const VerificationMeta(
    'religion',
  );
  @override
  late final GeneratedColumn<String> religion = GeneratedColumn<String>(
    'religion',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nationalityMeta = const VerificationMeta(
    'nationality',
  );
  @override
  late final GeneratedColumn<String> nationality = GeneratedColumn<String>(
    'nationality',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Filipino'),
  );
  static const VerificationMeta _collegeMeta = const VerificationMeta(
    'college',
  );
  @override
  late final GeneratedColumn<String> college = GeneratedColumn<String>(
    'college',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _courseMeta = const VerificationMeta('course');
  @override
  late final GeneratedColumn<String> course = GeneratedColumn<String>(
    'course',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _yearLevelMeta = const VerificationMeta(
    'yearLevel',
  );
  @override
  late final GeneratedColumn<String> yearLevel = GeneratedColumn<String>(
    'year_level',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _studentTypeMeta = const VerificationMeta(
    'studentType',
  );
  @override
  late final GeneratedColumn<String> studentType = GeneratedColumn<String>(
    'student_type',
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
    defaultValue: const Constant('active'),
  );
  static const VerificationMeta _fatherNameMeta = const VerificationMeta(
    'fatherName',
  );
  @override
  late final GeneratedColumn<String> fatherName = GeneratedColumn<String>(
    'father_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fatherOccupationMeta = const VerificationMeta(
    'fatherOccupation',
  );
  @override
  late final GeneratedColumn<String> fatherOccupation = GeneratedColumn<String>(
    'father_occupation',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _motherNameMeta = const VerificationMeta(
    'motherName',
  );
  @override
  late final GeneratedColumn<String> motherName = GeneratedColumn<String>(
    'mother_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _motherOccupationMeta = const VerificationMeta(
    'motherOccupation',
  );
  @override
  late final GeneratedColumn<String> motherOccupation = GeneratedColumn<String>(
    'mother_occupation',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _parentAddressMeta = const VerificationMeta(
    'parentAddress',
  );
  @override
  late final GeneratedColumn<String> parentAddress = GeneratedColumn<String>(
    'parent_address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _parentPhoneMeta = const VerificationMeta(
    'parentPhone',
  );
  @override
  late final GeneratedColumn<String> parentPhone = GeneratedColumn<String>(
    'parent_phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _emergencyContactMeta = const VerificationMeta(
    'emergencyContact',
  );
  @override
  late final GeneratedColumn<String> emergencyContact = GeneratedColumn<String>(
    'emergency_contact',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _emergencyRelationMeta = const VerificationMeta(
    'emergencyRelation',
  );
  @override
  late final GeneratedColumn<String> emergencyRelation =
      GeneratedColumn<String>(
        'emergency_relation',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _emergencyPhoneMeta = const VerificationMeta(
    'emergencyPhone',
  );
  @override
  late final GeneratedColumn<String> emergencyPhone = GeneratedColumn<String>(
    'emergency_phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _profileImageUrlMeta = const VerificationMeta(
    'profileImageUrl',
  );
  @override
  late final GeneratedColumn<String> profileImageUrl = GeneratedColumn<String>(
    'profile_image_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hasCumulativeRecordMeta =
      const VerificationMeta('hasCumulativeRecord');
  @override
  late final GeneratedColumn<bool> hasCumulativeRecord = GeneratedColumn<bool>(
    'has_cumulative_record',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_cumulative_record" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hasPsychTestMeta = const VerificationMeta(
    'hasPsychTest',
  );
  @override
  late final GeneratedColumn<bool> hasPsychTest = GeneratedColumn<bool>(
    'has_psych_test',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_psych_test" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _counselorIdMeta = const VerificationMeta(
    'counselorId',
  );
  @override
  late final GeneratedColumn<String> counselorId = GeneratedColumn<String>(
    'counselor_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _remarksMeta = const VerificationMeta(
    'remarks',
  );
  @override
  late final GeneratedColumn<String> remarks = GeneratedColumn<String>(
    'remarks',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _enrolledAtMeta = const VerificationMeta(
    'enrolledAt',
  );
  @override
  late final GeneratedColumn<DateTime> enrolledAt = GeneratedColumn<DateTime>(
    'enrolled_at',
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
    studentId,
    firstName,
    middleName,
    lastName,
    suffix,
    gender,
    birthDate,
    birthPlace,
    address,
    phone,
    email,
    religion,
    nationality,
    college,
    course,
    yearLevel,
    studentType,
    status,
    fatherName,
    fatherOccupation,
    motherName,
    motherOccupation,
    parentAddress,
    parentPhone,
    emergencyContact,
    emergencyRelation,
    emergencyPhone,
    profileImageUrl,
    hasCumulativeRecord,
    hasPsychTest,
    counselorId,
    remarks,
    enrolledAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'students';
  @override
  VerificationContext validateIntegrity(
    Insertable<StudentsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('student_id')) {
      context.handle(
        _studentIdMeta,
        studentId.isAcceptableOrUnknown(data['student_id']!, _studentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_studentIdMeta);
    }
    if (data.containsKey('first_name')) {
      context.handle(
        _firstNameMeta,
        firstName.isAcceptableOrUnknown(data['first_name']!, _firstNameMeta),
      );
    } else if (isInserting) {
      context.missing(_firstNameMeta);
    }
    if (data.containsKey('middle_name')) {
      context.handle(
        _middleNameMeta,
        middleName.isAcceptableOrUnknown(data['middle_name']!, _middleNameMeta),
      );
    }
    if (data.containsKey('last_name')) {
      context.handle(
        _lastNameMeta,
        lastName.isAcceptableOrUnknown(data['last_name']!, _lastNameMeta),
      );
    } else if (isInserting) {
      context.missing(_lastNameMeta);
    }
    if (data.containsKey('suffix')) {
      context.handle(
        _suffixMeta,
        suffix.isAcceptableOrUnknown(data['suffix']!, _suffixMeta),
      );
    }
    if (data.containsKey('gender')) {
      context.handle(
        _genderMeta,
        gender.isAcceptableOrUnknown(data['gender']!, _genderMeta),
      );
    } else if (isInserting) {
      context.missing(_genderMeta);
    }
    if (data.containsKey('birth_date')) {
      context.handle(
        _birthDateMeta,
        birthDate.isAcceptableOrUnknown(data['birth_date']!, _birthDateMeta),
      );
    }
    if (data.containsKey('birth_place')) {
      context.handle(
        _birthPlaceMeta,
        birthPlace.isAcceptableOrUnknown(data['birth_place']!, _birthPlaceMeta),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('religion')) {
      context.handle(
        _religionMeta,
        religion.isAcceptableOrUnknown(data['religion']!, _religionMeta),
      );
    }
    if (data.containsKey('nationality')) {
      context.handle(
        _nationalityMeta,
        nationality.isAcceptableOrUnknown(
          data['nationality']!,
          _nationalityMeta,
        ),
      );
    }
    if (data.containsKey('college')) {
      context.handle(
        _collegeMeta,
        college.isAcceptableOrUnknown(data['college']!, _collegeMeta),
      );
    } else if (isInserting) {
      context.missing(_collegeMeta);
    }
    if (data.containsKey('course')) {
      context.handle(
        _courseMeta,
        course.isAcceptableOrUnknown(data['course']!, _courseMeta),
      );
    } else if (isInserting) {
      context.missing(_courseMeta);
    }
    if (data.containsKey('year_level')) {
      context.handle(
        _yearLevelMeta,
        yearLevel.isAcceptableOrUnknown(data['year_level']!, _yearLevelMeta),
      );
    } else if (isInserting) {
      context.missing(_yearLevelMeta);
    }
    if (data.containsKey('student_type')) {
      context.handle(
        _studentTypeMeta,
        studentType.isAcceptableOrUnknown(
          data['student_type']!,
          _studentTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_studentTypeMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('father_name')) {
      context.handle(
        _fatherNameMeta,
        fatherName.isAcceptableOrUnknown(data['father_name']!, _fatherNameMeta),
      );
    }
    if (data.containsKey('father_occupation')) {
      context.handle(
        _fatherOccupationMeta,
        fatherOccupation.isAcceptableOrUnknown(
          data['father_occupation']!,
          _fatherOccupationMeta,
        ),
      );
    }
    if (data.containsKey('mother_name')) {
      context.handle(
        _motherNameMeta,
        motherName.isAcceptableOrUnknown(data['mother_name']!, _motherNameMeta),
      );
    }
    if (data.containsKey('mother_occupation')) {
      context.handle(
        _motherOccupationMeta,
        motherOccupation.isAcceptableOrUnknown(
          data['mother_occupation']!,
          _motherOccupationMeta,
        ),
      );
    }
    if (data.containsKey('parent_address')) {
      context.handle(
        _parentAddressMeta,
        parentAddress.isAcceptableOrUnknown(
          data['parent_address']!,
          _parentAddressMeta,
        ),
      );
    }
    if (data.containsKey('parent_phone')) {
      context.handle(
        _parentPhoneMeta,
        parentPhone.isAcceptableOrUnknown(
          data['parent_phone']!,
          _parentPhoneMeta,
        ),
      );
    }
    if (data.containsKey('emergency_contact')) {
      context.handle(
        _emergencyContactMeta,
        emergencyContact.isAcceptableOrUnknown(
          data['emergency_contact']!,
          _emergencyContactMeta,
        ),
      );
    }
    if (data.containsKey('emergency_relation')) {
      context.handle(
        _emergencyRelationMeta,
        emergencyRelation.isAcceptableOrUnknown(
          data['emergency_relation']!,
          _emergencyRelationMeta,
        ),
      );
    }
    if (data.containsKey('emergency_phone')) {
      context.handle(
        _emergencyPhoneMeta,
        emergencyPhone.isAcceptableOrUnknown(
          data['emergency_phone']!,
          _emergencyPhoneMeta,
        ),
      );
    }
    if (data.containsKey('profile_image_url')) {
      context.handle(
        _profileImageUrlMeta,
        profileImageUrl.isAcceptableOrUnknown(
          data['profile_image_url']!,
          _profileImageUrlMeta,
        ),
      );
    }
    if (data.containsKey('has_cumulative_record')) {
      context.handle(
        _hasCumulativeRecordMeta,
        hasCumulativeRecord.isAcceptableOrUnknown(
          data['has_cumulative_record']!,
          _hasCumulativeRecordMeta,
        ),
      );
    }
    if (data.containsKey('has_psych_test')) {
      context.handle(
        _hasPsychTestMeta,
        hasPsychTest.isAcceptableOrUnknown(
          data['has_psych_test']!,
          _hasPsychTestMeta,
        ),
      );
    }
    if (data.containsKey('counselor_id')) {
      context.handle(
        _counselorIdMeta,
        counselorId.isAcceptableOrUnknown(
          data['counselor_id']!,
          _counselorIdMeta,
        ),
      );
    }
    if (data.containsKey('remarks')) {
      context.handle(
        _remarksMeta,
        remarks.isAcceptableOrUnknown(data['remarks']!, _remarksMeta),
      );
    }
    if (data.containsKey('enrolled_at')) {
      context.handle(
        _enrolledAtMeta,
        enrolledAt.isAcceptableOrUnknown(data['enrolled_at']!, _enrolledAtMeta),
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
  StudentsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StudentsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      studentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}student_id'],
      )!,
      firstName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}first_name'],
      )!,
      middleName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}middle_name'],
      ),
      lastName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_name'],
      )!,
      suffix: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}suffix'],
      ),
      gender: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gender'],
      )!,
      birthDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}birth_date'],
      ),
      birthPlace: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}birth_place'],
      ),
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      ),
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      ),
      religion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}religion'],
      ),
      nationality: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nationality'],
      )!,
      college: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}college'],
      )!,
      course: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}course'],
      )!,
      yearLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}year_level'],
      )!,
      studentType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}student_type'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      fatherName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}father_name'],
      ),
      fatherOccupation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}father_occupation'],
      ),
      motherName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mother_name'],
      ),
      motherOccupation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mother_occupation'],
      ),
      parentAddress: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parent_address'],
      ),
      parentPhone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parent_phone'],
      ),
      emergencyContact: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}emergency_contact'],
      ),
      emergencyRelation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}emergency_relation'],
      ),
      emergencyPhone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}emergency_phone'],
      ),
      profileImageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_image_url'],
      ),
      hasCumulativeRecord: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_cumulative_record'],
      )!,
      hasPsychTest: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_psych_test'],
      )!,
      counselorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}counselor_id'],
      ),
      remarks: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remarks'],
      ),
      enrolledAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}enrolled_at'],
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
  $StudentsTableTable createAlias(String alias) {
    return $StudentsTableTable(attachedDatabase, alias);
  }
}

class StudentsTableData extends DataClass
    implements Insertable<StudentsTableData> {
  final String id;
  final String studentId;
  final String firstName;
  final String? middleName;
  final String lastName;
  final String? suffix;
  final String gender;
  final DateTime? birthDate;
  final String? birthPlace;
  final String? address;
  final String? phone;
  final String? email;
  final String? religion;
  final String nationality;
  final String college;
  final String course;
  final String yearLevel;
  final String studentType;
  final String status;
  final String? fatherName;
  final String? fatherOccupation;
  final String? motherName;
  final String? motherOccupation;
  final String? parentAddress;
  final String? parentPhone;
  final String? emergencyContact;
  final String? emergencyRelation;
  final String? emergencyPhone;
  final String? profileImageUrl;
  final bool hasCumulativeRecord;
  final bool hasPsychTest;
  final String? counselorId;
  final String? remarks;
  final DateTime? enrolledAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  const StudentsTableData({
    required this.id,
    required this.studentId,
    required this.firstName,
    this.middleName,
    required this.lastName,
    this.suffix,
    required this.gender,
    this.birthDate,
    this.birthPlace,
    this.address,
    this.phone,
    this.email,
    this.religion,
    required this.nationality,
    required this.college,
    required this.course,
    required this.yearLevel,
    required this.studentType,
    required this.status,
    this.fatherName,
    this.fatherOccupation,
    this.motherName,
    this.motherOccupation,
    this.parentAddress,
    this.parentPhone,
    this.emergencyContact,
    this.emergencyRelation,
    this.emergencyPhone,
    this.profileImageUrl,
    required this.hasCumulativeRecord,
    required this.hasPsychTest,
    this.counselorId,
    this.remarks,
    this.enrolledAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['student_id'] = Variable<String>(studentId);
    map['first_name'] = Variable<String>(firstName);
    if (!nullToAbsent || middleName != null) {
      map['middle_name'] = Variable<String>(middleName);
    }
    map['last_name'] = Variable<String>(lastName);
    if (!nullToAbsent || suffix != null) {
      map['suffix'] = Variable<String>(suffix);
    }
    map['gender'] = Variable<String>(gender);
    if (!nullToAbsent || birthDate != null) {
      map['birth_date'] = Variable<DateTime>(birthDate);
    }
    if (!nullToAbsent || birthPlace != null) {
      map['birth_place'] = Variable<String>(birthPlace);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || religion != null) {
      map['religion'] = Variable<String>(religion);
    }
    map['nationality'] = Variable<String>(nationality);
    map['college'] = Variable<String>(college);
    map['course'] = Variable<String>(course);
    map['year_level'] = Variable<String>(yearLevel);
    map['student_type'] = Variable<String>(studentType);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || fatherName != null) {
      map['father_name'] = Variable<String>(fatherName);
    }
    if (!nullToAbsent || fatherOccupation != null) {
      map['father_occupation'] = Variable<String>(fatherOccupation);
    }
    if (!nullToAbsent || motherName != null) {
      map['mother_name'] = Variable<String>(motherName);
    }
    if (!nullToAbsent || motherOccupation != null) {
      map['mother_occupation'] = Variable<String>(motherOccupation);
    }
    if (!nullToAbsent || parentAddress != null) {
      map['parent_address'] = Variable<String>(parentAddress);
    }
    if (!nullToAbsent || parentPhone != null) {
      map['parent_phone'] = Variable<String>(parentPhone);
    }
    if (!nullToAbsent || emergencyContact != null) {
      map['emergency_contact'] = Variable<String>(emergencyContact);
    }
    if (!nullToAbsent || emergencyRelation != null) {
      map['emergency_relation'] = Variable<String>(emergencyRelation);
    }
    if (!nullToAbsent || emergencyPhone != null) {
      map['emergency_phone'] = Variable<String>(emergencyPhone);
    }
    if (!nullToAbsent || profileImageUrl != null) {
      map['profile_image_url'] = Variable<String>(profileImageUrl);
    }
    map['has_cumulative_record'] = Variable<bool>(hasCumulativeRecord);
    map['has_psych_test'] = Variable<bool>(hasPsychTest);
    if (!nullToAbsent || counselorId != null) {
      map['counselor_id'] = Variable<String>(counselorId);
    }
    if (!nullToAbsent || remarks != null) {
      map['remarks'] = Variable<String>(remarks);
    }
    if (!nullToAbsent || enrolledAt != null) {
      map['enrolled_at'] = Variable<DateTime>(enrolledAt);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  StudentsTableCompanion toCompanion(bool nullToAbsent) {
    return StudentsTableCompanion(
      id: Value(id),
      studentId: Value(studentId),
      firstName: Value(firstName),
      middleName: middleName == null && nullToAbsent
          ? const Value.absent()
          : Value(middleName),
      lastName: Value(lastName),
      suffix: suffix == null && nullToAbsent
          ? const Value.absent()
          : Value(suffix),
      gender: Value(gender),
      birthDate: birthDate == null && nullToAbsent
          ? const Value.absent()
          : Value(birthDate),
      birthPlace: birthPlace == null && nullToAbsent
          ? const Value.absent()
          : Value(birthPlace),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      phone: phone == null && nullToAbsent
          ? const Value.absent()
          : Value(phone),
      email: email == null && nullToAbsent
          ? const Value.absent()
          : Value(email),
      religion: religion == null && nullToAbsent
          ? const Value.absent()
          : Value(religion),
      nationality: Value(nationality),
      college: Value(college),
      course: Value(course),
      yearLevel: Value(yearLevel),
      studentType: Value(studentType),
      status: Value(status),
      fatherName: fatherName == null && nullToAbsent
          ? const Value.absent()
          : Value(fatherName),
      fatherOccupation: fatherOccupation == null && nullToAbsent
          ? const Value.absent()
          : Value(fatherOccupation),
      motherName: motherName == null && nullToAbsent
          ? const Value.absent()
          : Value(motherName),
      motherOccupation: motherOccupation == null && nullToAbsent
          ? const Value.absent()
          : Value(motherOccupation),
      parentAddress: parentAddress == null && nullToAbsent
          ? const Value.absent()
          : Value(parentAddress),
      parentPhone: parentPhone == null && nullToAbsent
          ? const Value.absent()
          : Value(parentPhone),
      emergencyContact: emergencyContact == null && nullToAbsent
          ? const Value.absent()
          : Value(emergencyContact),
      emergencyRelation: emergencyRelation == null && nullToAbsent
          ? const Value.absent()
          : Value(emergencyRelation),
      emergencyPhone: emergencyPhone == null && nullToAbsent
          ? const Value.absent()
          : Value(emergencyPhone),
      profileImageUrl: profileImageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(profileImageUrl),
      hasCumulativeRecord: Value(hasCumulativeRecord),
      hasPsychTest: Value(hasPsychTest),
      counselorId: counselorId == null && nullToAbsent
          ? const Value.absent()
          : Value(counselorId),
      remarks: remarks == null && nullToAbsent
          ? const Value.absent()
          : Value(remarks),
      enrolledAt: enrolledAt == null && nullToAbsent
          ? const Value.absent()
          : Value(enrolledAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory StudentsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StudentsTableData(
      id: serializer.fromJson<String>(json['id']),
      studentId: serializer.fromJson<String>(json['studentId']),
      firstName: serializer.fromJson<String>(json['firstName']),
      middleName: serializer.fromJson<String?>(json['middleName']),
      lastName: serializer.fromJson<String>(json['lastName']),
      suffix: serializer.fromJson<String?>(json['suffix']),
      gender: serializer.fromJson<String>(json['gender']),
      birthDate: serializer.fromJson<DateTime?>(json['birthDate']),
      birthPlace: serializer.fromJson<String?>(json['birthPlace']),
      address: serializer.fromJson<String?>(json['address']),
      phone: serializer.fromJson<String?>(json['phone']),
      email: serializer.fromJson<String?>(json['email']),
      religion: serializer.fromJson<String?>(json['religion']),
      nationality: serializer.fromJson<String>(json['nationality']),
      college: serializer.fromJson<String>(json['college']),
      course: serializer.fromJson<String>(json['course']),
      yearLevel: serializer.fromJson<String>(json['yearLevel']),
      studentType: serializer.fromJson<String>(json['studentType']),
      status: serializer.fromJson<String>(json['status']),
      fatherName: serializer.fromJson<String?>(json['fatherName']),
      fatherOccupation: serializer.fromJson<String?>(json['fatherOccupation']),
      motherName: serializer.fromJson<String?>(json['motherName']),
      motherOccupation: serializer.fromJson<String?>(json['motherOccupation']),
      parentAddress: serializer.fromJson<String?>(json['parentAddress']),
      parentPhone: serializer.fromJson<String?>(json['parentPhone']),
      emergencyContact: serializer.fromJson<String?>(json['emergencyContact']),
      emergencyRelation: serializer.fromJson<String?>(
        json['emergencyRelation'],
      ),
      emergencyPhone: serializer.fromJson<String?>(json['emergencyPhone']),
      profileImageUrl: serializer.fromJson<String?>(json['profileImageUrl']),
      hasCumulativeRecord: serializer.fromJson<bool>(
        json['hasCumulativeRecord'],
      ),
      hasPsychTest: serializer.fromJson<bool>(json['hasPsychTest']),
      counselorId: serializer.fromJson<String?>(json['counselorId']),
      remarks: serializer.fromJson<String?>(json['remarks']),
      enrolledAt: serializer.fromJson<DateTime?>(json['enrolledAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'studentId': serializer.toJson<String>(studentId),
      'firstName': serializer.toJson<String>(firstName),
      'middleName': serializer.toJson<String?>(middleName),
      'lastName': serializer.toJson<String>(lastName),
      'suffix': serializer.toJson<String?>(suffix),
      'gender': serializer.toJson<String>(gender),
      'birthDate': serializer.toJson<DateTime?>(birthDate),
      'birthPlace': serializer.toJson<String?>(birthPlace),
      'address': serializer.toJson<String?>(address),
      'phone': serializer.toJson<String?>(phone),
      'email': serializer.toJson<String?>(email),
      'religion': serializer.toJson<String?>(religion),
      'nationality': serializer.toJson<String>(nationality),
      'college': serializer.toJson<String>(college),
      'course': serializer.toJson<String>(course),
      'yearLevel': serializer.toJson<String>(yearLevel),
      'studentType': serializer.toJson<String>(studentType),
      'status': serializer.toJson<String>(status),
      'fatherName': serializer.toJson<String?>(fatherName),
      'fatherOccupation': serializer.toJson<String?>(fatherOccupation),
      'motherName': serializer.toJson<String?>(motherName),
      'motherOccupation': serializer.toJson<String?>(motherOccupation),
      'parentAddress': serializer.toJson<String?>(parentAddress),
      'parentPhone': serializer.toJson<String?>(parentPhone),
      'emergencyContact': serializer.toJson<String?>(emergencyContact),
      'emergencyRelation': serializer.toJson<String?>(emergencyRelation),
      'emergencyPhone': serializer.toJson<String?>(emergencyPhone),
      'profileImageUrl': serializer.toJson<String?>(profileImageUrl),
      'hasCumulativeRecord': serializer.toJson<bool>(hasCumulativeRecord),
      'hasPsychTest': serializer.toJson<bool>(hasPsychTest),
      'counselorId': serializer.toJson<String?>(counselorId),
      'remarks': serializer.toJson<String?>(remarks),
      'enrolledAt': serializer.toJson<DateTime?>(enrolledAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  StudentsTableData copyWith({
    String? id,
    String? studentId,
    String? firstName,
    Value<String?> middleName = const Value.absent(),
    String? lastName,
    Value<String?> suffix = const Value.absent(),
    String? gender,
    Value<DateTime?> birthDate = const Value.absent(),
    Value<String?> birthPlace = const Value.absent(),
    Value<String?> address = const Value.absent(),
    Value<String?> phone = const Value.absent(),
    Value<String?> email = const Value.absent(),
    Value<String?> religion = const Value.absent(),
    String? nationality,
    String? college,
    String? course,
    String? yearLevel,
    String? studentType,
    String? status,
    Value<String?> fatherName = const Value.absent(),
    Value<String?> fatherOccupation = const Value.absent(),
    Value<String?> motherName = const Value.absent(),
    Value<String?> motherOccupation = const Value.absent(),
    Value<String?> parentAddress = const Value.absent(),
    Value<String?> parentPhone = const Value.absent(),
    Value<String?> emergencyContact = const Value.absent(),
    Value<String?> emergencyRelation = const Value.absent(),
    Value<String?> emergencyPhone = const Value.absent(),
    Value<String?> profileImageUrl = const Value.absent(),
    bool? hasCumulativeRecord,
    bool? hasPsychTest,
    Value<String?> counselorId = const Value.absent(),
    Value<String?> remarks = const Value.absent(),
    Value<DateTime?> enrolledAt = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => StudentsTableData(
    id: id ?? this.id,
    studentId: studentId ?? this.studentId,
    firstName: firstName ?? this.firstName,
    middleName: middleName.present ? middleName.value : this.middleName,
    lastName: lastName ?? this.lastName,
    suffix: suffix.present ? suffix.value : this.suffix,
    gender: gender ?? this.gender,
    birthDate: birthDate.present ? birthDate.value : this.birthDate,
    birthPlace: birthPlace.present ? birthPlace.value : this.birthPlace,
    address: address.present ? address.value : this.address,
    phone: phone.present ? phone.value : this.phone,
    email: email.present ? email.value : this.email,
    religion: religion.present ? religion.value : this.religion,
    nationality: nationality ?? this.nationality,
    college: college ?? this.college,
    course: course ?? this.course,
    yearLevel: yearLevel ?? this.yearLevel,
    studentType: studentType ?? this.studentType,
    status: status ?? this.status,
    fatherName: fatherName.present ? fatherName.value : this.fatherName,
    fatherOccupation: fatherOccupation.present
        ? fatherOccupation.value
        : this.fatherOccupation,
    motherName: motherName.present ? motherName.value : this.motherName,
    motherOccupation: motherOccupation.present
        ? motherOccupation.value
        : this.motherOccupation,
    parentAddress: parentAddress.present
        ? parentAddress.value
        : this.parentAddress,
    parentPhone: parentPhone.present ? parentPhone.value : this.parentPhone,
    emergencyContact: emergencyContact.present
        ? emergencyContact.value
        : this.emergencyContact,
    emergencyRelation: emergencyRelation.present
        ? emergencyRelation.value
        : this.emergencyRelation,
    emergencyPhone: emergencyPhone.present
        ? emergencyPhone.value
        : this.emergencyPhone,
    profileImageUrl: profileImageUrl.present
        ? profileImageUrl.value
        : this.profileImageUrl,
    hasCumulativeRecord: hasCumulativeRecord ?? this.hasCumulativeRecord,
    hasPsychTest: hasPsychTest ?? this.hasPsychTest,
    counselorId: counselorId.present ? counselorId.value : this.counselorId,
    remarks: remarks.present ? remarks.value : this.remarks,
    enrolledAt: enrolledAt.present ? enrolledAt.value : this.enrolledAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  StudentsTableData copyWithCompanion(StudentsTableCompanion data) {
    return StudentsTableData(
      id: data.id.present ? data.id.value : this.id,
      studentId: data.studentId.present ? data.studentId.value : this.studentId,
      firstName: data.firstName.present ? data.firstName.value : this.firstName,
      middleName: data.middleName.present
          ? data.middleName.value
          : this.middleName,
      lastName: data.lastName.present ? data.lastName.value : this.lastName,
      suffix: data.suffix.present ? data.suffix.value : this.suffix,
      gender: data.gender.present ? data.gender.value : this.gender,
      birthDate: data.birthDate.present ? data.birthDate.value : this.birthDate,
      birthPlace: data.birthPlace.present
          ? data.birthPlace.value
          : this.birthPlace,
      address: data.address.present ? data.address.value : this.address,
      phone: data.phone.present ? data.phone.value : this.phone,
      email: data.email.present ? data.email.value : this.email,
      religion: data.religion.present ? data.religion.value : this.religion,
      nationality: data.nationality.present
          ? data.nationality.value
          : this.nationality,
      college: data.college.present ? data.college.value : this.college,
      course: data.course.present ? data.course.value : this.course,
      yearLevel: data.yearLevel.present ? data.yearLevel.value : this.yearLevel,
      studentType: data.studentType.present
          ? data.studentType.value
          : this.studentType,
      status: data.status.present ? data.status.value : this.status,
      fatherName: data.fatherName.present
          ? data.fatherName.value
          : this.fatherName,
      fatherOccupation: data.fatherOccupation.present
          ? data.fatherOccupation.value
          : this.fatherOccupation,
      motherName: data.motherName.present
          ? data.motherName.value
          : this.motherName,
      motherOccupation: data.motherOccupation.present
          ? data.motherOccupation.value
          : this.motherOccupation,
      parentAddress: data.parentAddress.present
          ? data.parentAddress.value
          : this.parentAddress,
      parentPhone: data.parentPhone.present
          ? data.parentPhone.value
          : this.parentPhone,
      emergencyContact: data.emergencyContact.present
          ? data.emergencyContact.value
          : this.emergencyContact,
      emergencyRelation: data.emergencyRelation.present
          ? data.emergencyRelation.value
          : this.emergencyRelation,
      emergencyPhone: data.emergencyPhone.present
          ? data.emergencyPhone.value
          : this.emergencyPhone,
      profileImageUrl: data.profileImageUrl.present
          ? data.profileImageUrl.value
          : this.profileImageUrl,
      hasCumulativeRecord: data.hasCumulativeRecord.present
          ? data.hasCumulativeRecord.value
          : this.hasCumulativeRecord,
      hasPsychTest: data.hasPsychTest.present
          ? data.hasPsychTest.value
          : this.hasPsychTest,
      counselorId: data.counselorId.present
          ? data.counselorId.value
          : this.counselorId,
      remarks: data.remarks.present ? data.remarks.value : this.remarks,
      enrolledAt: data.enrolledAt.present
          ? data.enrolledAt.value
          : this.enrolledAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StudentsTableData(')
          ..write('id: $id, ')
          ..write('studentId: $studentId, ')
          ..write('firstName: $firstName, ')
          ..write('middleName: $middleName, ')
          ..write('lastName: $lastName, ')
          ..write('suffix: $suffix, ')
          ..write('gender: $gender, ')
          ..write('birthDate: $birthDate, ')
          ..write('birthPlace: $birthPlace, ')
          ..write('address: $address, ')
          ..write('phone: $phone, ')
          ..write('email: $email, ')
          ..write('religion: $religion, ')
          ..write('nationality: $nationality, ')
          ..write('college: $college, ')
          ..write('course: $course, ')
          ..write('yearLevel: $yearLevel, ')
          ..write('studentType: $studentType, ')
          ..write('status: $status, ')
          ..write('fatherName: $fatherName, ')
          ..write('fatherOccupation: $fatherOccupation, ')
          ..write('motherName: $motherName, ')
          ..write('motherOccupation: $motherOccupation, ')
          ..write('parentAddress: $parentAddress, ')
          ..write('parentPhone: $parentPhone, ')
          ..write('emergencyContact: $emergencyContact, ')
          ..write('emergencyRelation: $emergencyRelation, ')
          ..write('emergencyPhone: $emergencyPhone, ')
          ..write('profileImageUrl: $profileImageUrl, ')
          ..write('hasCumulativeRecord: $hasCumulativeRecord, ')
          ..write('hasPsychTest: $hasPsychTest, ')
          ..write('counselorId: $counselorId, ')
          ..write('remarks: $remarks, ')
          ..write('enrolledAt: $enrolledAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    studentId,
    firstName,
    middleName,
    lastName,
    suffix,
    gender,
    birthDate,
    birthPlace,
    address,
    phone,
    email,
    religion,
    nationality,
    college,
    course,
    yearLevel,
    studentType,
    status,
    fatherName,
    fatherOccupation,
    motherName,
    motherOccupation,
    parentAddress,
    parentPhone,
    emergencyContact,
    emergencyRelation,
    emergencyPhone,
    profileImageUrl,
    hasCumulativeRecord,
    hasPsychTest,
    counselorId,
    remarks,
    enrolledAt,
    createdAt,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StudentsTableData &&
          other.id == this.id &&
          other.studentId == this.studentId &&
          other.firstName == this.firstName &&
          other.middleName == this.middleName &&
          other.lastName == this.lastName &&
          other.suffix == this.suffix &&
          other.gender == this.gender &&
          other.birthDate == this.birthDate &&
          other.birthPlace == this.birthPlace &&
          other.address == this.address &&
          other.phone == this.phone &&
          other.email == this.email &&
          other.religion == this.religion &&
          other.nationality == this.nationality &&
          other.college == this.college &&
          other.course == this.course &&
          other.yearLevel == this.yearLevel &&
          other.studentType == this.studentType &&
          other.status == this.status &&
          other.fatherName == this.fatherName &&
          other.fatherOccupation == this.fatherOccupation &&
          other.motherName == this.motherName &&
          other.motherOccupation == this.motherOccupation &&
          other.parentAddress == this.parentAddress &&
          other.parentPhone == this.parentPhone &&
          other.emergencyContact == this.emergencyContact &&
          other.emergencyRelation == this.emergencyRelation &&
          other.emergencyPhone == this.emergencyPhone &&
          other.profileImageUrl == this.profileImageUrl &&
          other.hasCumulativeRecord == this.hasCumulativeRecord &&
          other.hasPsychTest == this.hasPsychTest &&
          other.counselorId == this.counselorId &&
          other.remarks == this.remarks &&
          other.enrolledAt == this.enrolledAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class StudentsTableCompanion extends UpdateCompanion<StudentsTableData> {
  final Value<String> id;
  final Value<String> studentId;
  final Value<String> firstName;
  final Value<String?> middleName;
  final Value<String> lastName;
  final Value<String?> suffix;
  final Value<String> gender;
  final Value<DateTime?> birthDate;
  final Value<String?> birthPlace;
  final Value<String?> address;
  final Value<String?> phone;
  final Value<String?> email;
  final Value<String?> religion;
  final Value<String> nationality;
  final Value<String> college;
  final Value<String> course;
  final Value<String> yearLevel;
  final Value<String> studentType;
  final Value<String> status;
  final Value<String?> fatherName;
  final Value<String?> fatherOccupation;
  final Value<String?> motherName;
  final Value<String?> motherOccupation;
  final Value<String?> parentAddress;
  final Value<String?> parentPhone;
  final Value<String?> emergencyContact;
  final Value<String?> emergencyRelation;
  final Value<String?> emergencyPhone;
  final Value<String?> profileImageUrl;
  final Value<bool> hasCumulativeRecord;
  final Value<bool> hasPsychTest;
  final Value<String?> counselorId;
  final Value<String?> remarks;
  final Value<DateTime?> enrolledAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const StudentsTableCompanion({
    this.id = const Value.absent(),
    this.studentId = const Value.absent(),
    this.firstName = const Value.absent(),
    this.middleName = const Value.absent(),
    this.lastName = const Value.absent(),
    this.suffix = const Value.absent(),
    this.gender = const Value.absent(),
    this.birthDate = const Value.absent(),
    this.birthPlace = const Value.absent(),
    this.address = const Value.absent(),
    this.phone = const Value.absent(),
    this.email = const Value.absent(),
    this.religion = const Value.absent(),
    this.nationality = const Value.absent(),
    this.college = const Value.absent(),
    this.course = const Value.absent(),
    this.yearLevel = const Value.absent(),
    this.studentType = const Value.absent(),
    this.status = const Value.absent(),
    this.fatherName = const Value.absent(),
    this.fatherOccupation = const Value.absent(),
    this.motherName = const Value.absent(),
    this.motherOccupation = const Value.absent(),
    this.parentAddress = const Value.absent(),
    this.parentPhone = const Value.absent(),
    this.emergencyContact = const Value.absent(),
    this.emergencyRelation = const Value.absent(),
    this.emergencyPhone = const Value.absent(),
    this.profileImageUrl = const Value.absent(),
    this.hasCumulativeRecord = const Value.absent(),
    this.hasPsychTest = const Value.absent(),
    this.counselorId = const Value.absent(),
    this.remarks = const Value.absent(),
    this.enrolledAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StudentsTableCompanion.insert({
    required String id,
    required String studentId,
    required String firstName,
    this.middleName = const Value.absent(),
    required String lastName,
    this.suffix = const Value.absent(),
    required String gender,
    this.birthDate = const Value.absent(),
    this.birthPlace = const Value.absent(),
    this.address = const Value.absent(),
    this.phone = const Value.absent(),
    this.email = const Value.absent(),
    this.religion = const Value.absent(),
    this.nationality = const Value.absent(),
    required String college,
    required String course,
    required String yearLevel,
    required String studentType,
    this.status = const Value.absent(),
    this.fatherName = const Value.absent(),
    this.fatherOccupation = const Value.absent(),
    this.motherName = const Value.absent(),
    this.motherOccupation = const Value.absent(),
    this.parentAddress = const Value.absent(),
    this.parentPhone = const Value.absent(),
    this.emergencyContact = const Value.absent(),
    this.emergencyRelation = const Value.absent(),
    this.emergencyPhone = const Value.absent(),
    this.profileImageUrl = const Value.absent(),
    this.hasCumulativeRecord = const Value.absent(),
    this.hasPsychTest = const Value.absent(),
    this.counselorId = const Value.absent(),
    this.remarks = const Value.absent(),
    this.enrolledAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       studentId = Value(studentId),
       firstName = Value(firstName),
       lastName = Value(lastName),
       gender = Value(gender),
       college = Value(college),
       course = Value(course),
       yearLevel = Value(yearLevel),
       studentType = Value(studentType);
  static Insertable<StudentsTableData> custom({
    Expression<String>? id,
    Expression<String>? studentId,
    Expression<String>? firstName,
    Expression<String>? middleName,
    Expression<String>? lastName,
    Expression<String>? suffix,
    Expression<String>? gender,
    Expression<DateTime>? birthDate,
    Expression<String>? birthPlace,
    Expression<String>? address,
    Expression<String>? phone,
    Expression<String>? email,
    Expression<String>? religion,
    Expression<String>? nationality,
    Expression<String>? college,
    Expression<String>? course,
    Expression<String>? yearLevel,
    Expression<String>? studentType,
    Expression<String>? status,
    Expression<String>? fatherName,
    Expression<String>? fatherOccupation,
    Expression<String>? motherName,
    Expression<String>? motherOccupation,
    Expression<String>? parentAddress,
    Expression<String>? parentPhone,
    Expression<String>? emergencyContact,
    Expression<String>? emergencyRelation,
    Expression<String>? emergencyPhone,
    Expression<String>? profileImageUrl,
    Expression<bool>? hasCumulativeRecord,
    Expression<bool>? hasPsychTest,
    Expression<String>? counselorId,
    Expression<String>? remarks,
    Expression<DateTime>? enrolledAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (studentId != null) 'student_id': studentId,
      if (firstName != null) 'first_name': firstName,
      if (middleName != null) 'middle_name': middleName,
      if (lastName != null) 'last_name': lastName,
      if (suffix != null) 'suffix': suffix,
      if (gender != null) 'gender': gender,
      if (birthDate != null) 'birth_date': birthDate,
      if (birthPlace != null) 'birth_place': birthPlace,
      if (address != null) 'address': address,
      if (phone != null) 'phone': phone,
      if (email != null) 'email': email,
      if (religion != null) 'religion': religion,
      if (nationality != null) 'nationality': nationality,
      if (college != null) 'college': college,
      if (course != null) 'course': course,
      if (yearLevel != null) 'year_level': yearLevel,
      if (studentType != null) 'student_type': studentType,
      if (status != null) 'status': status,
      if (fatherName != null) 'father_name': fatherName,
      if (fatherOccupation != null) 'father_occupation': fatherOccupation,
      if (motherName != null) 'mother_name': motherName,
      if (motherOccupation != null) 'mother_occupation': motherOccupation,
      if (parentAddress != null) 'parent_address': parentAddress,
      if (parentPhone != null) 'parent_phone': parentPhone,
      if (emergencyContact != null) 'emergency_contact': emergencyContact,
      if (emergencyRelation != null) 'emergency_relation': emergencyRelation,
      if (emergencyPhone != null) 'emergency_phone': emergencyPhone,
      if (profileImageUrl != null) 'profile_image_url': profileImageUrl,
      if (hasCumulativeRecord != null)
        'has_cumulative_record': hasCumulativeRecord,
      if (hasPsychTest != null) 'has_psych_test': hasPsychTest,
      if (counselorId != null) 'counselor_id': counselorId,
      if (remarks != null) 'remarks': remarks,
      if (enrolledAt != null) 'enrolled_at': enrolledAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StudentsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? studentId,
    Value<String>? firstName,
    Value<String?>? middleName,
    Value<String>? lastName,
    Value<String?>? suffix,
    Value<String>? gender,
    Value<DateTime?>? birthDate,
    Value<String?>? birthPlace,
    Value<String?>? address,
    Value<String?>? phone,
    Value<String?>? email,
    Value<String?>? religion,
    Value<String>? nationality,
    Value<String>? college,
    Value<String>? course,
    Value<String>? yearLevel,
    Value<String>? studentType,
    Value<String>? status,
    Value<String?>? fatherName,
    Value<String?>? fatherOccupation,
    Value<String?>? motherName,
    Value<String?>? motherOccupation,
    Value<String?>? parentAddress,
    Value<String?>? parentPhone,
    Value<String?>? emergencyContact,
    Value<String?>? emergencyRelation,
    Value<String?>? emergencyPhone,
    Value<String?>? profileImageUrl,
    Value<bool>? hasCumulativeRecord,
    Value<bool>? hasPsychTest,
    Value<String?>? counselorId,
    Value<String?>? remarks,
    Value<DateTime?>? enrolledAt,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return StudentsTableCompanion(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      firstName: firstName ?? this.firstName,
      middleName: middleName ?? this.middleName,
      lastName: lastName ?? this.lastName,
      suffix: suffix ?? this.suffix,
      gender: gender ?? this.gender,
      birthDate: birthDate ?? this.birthDate,
      birthPlace: birthPlace ?? this.birthPlace,
      address: address ?? this.address,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      religion: religion ?? this.religion,
      nationality: nationality ?? this.nationality,
      college: college ?? this.college,
      course: course ?? this.course,
      yearLevel: yearLevel ?? this.yearLevel,
      studentType: studentType ?? this.studentType,
      status: status ?? this.status,
      fatherName: fatherName ?? this.fatherName,
      fatherOccupation: fatherOccupation ?? this.fatherOccupation,
      motherName: motherName ?? this.motherName,
      motherOccupation: motherOccupation ?? this.motherOccupation,
      parentAddress: parentAddress ?? this.parentAddress,
      parentPhone: parentPhone ?? this.parentPhone,
      emergencyContact: emergencyContact ?? this.emergencyContact,
      emergencyRelation: emergencyRelation ?? this.emergencyRelation,
      emergencyPhone: emergencyPhone ?? this.emergencyPhone,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      hasCumulativeRecord: hasCumulativeRecord ?? this.hasCumulativeRecord,
      hasPsychTest: hasPsychTest ?? this.hasPsychTest,
      counselorId: counselorId ?? this.counselorId,
      remarks: remarks ?? this.remarks,
      enrolledAt: enrolledAt ?? this.enrolledAt,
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
    if (studentId.present) {
      map['student_id'] = Variable<String>(studentId.value);
    }
    if (firstName.present) {
      map['first_name'] = Variable<String>(firstName.value);
    }
    if (middleName.present) {
      map['middle_name'] = Variable<String>(middleName.value);
    }
    if (lastName.present) {
      map['last_name'] = Variable<String>(lastName.value);
    }
    if (suffix.present) {
      map['suffix'] = Variable<String>(suffix.value);
    }
    if (gender.present) {
      map['gender'] = Variable<String>(gender.value);
    }
    if (birthDate.present) {
      map['birth_date'] = Variable<DateTime>(birthDate.value);
    }
    if (birthPlace.present) {
      map['birth_place'] = Variable<String>(birthPlace.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (religion.present) {
      map['religion'] = Variable<String>(religion.value);
    }
    if (nationality.present) {
      map['nationality'] = Variable<String>(nationality.value);
    }
    if (college.present) {
      map['college'] = Variable<String>(college.value);
    }
    if (course.present) {
      map['course'] = Variable<String>(course.value);
    }
    if (yearLevel.present) {
      map['year_level'] = Variable<String>(yearLevel.value);
    }
    if (studentType.present) {
      map['student_type'] = Variable<String>(studentType.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (fatherName.present) {
      map['father_name'] = Variable<String>(fatherName.value);
    }
    if (fatherOccupation.present) {
      map['father_occupation'] = Variable<String>(fatherOccupation.value);
    }
    if (motherName.present) {
      map['mother_name'] = Variable<String>(motherName.value);
    }
    if (motherOccupation.present) {
      map['mother_occupation'] = Variable<String>(motherOccupation.value);
    }
    if (parentAddress.present) {
      map['parent_address'] = Variable<String>(parentAddress.value);
    }
    if (parentPhone.present) {
      map['parent_phone'] = Variable<String>(parentPhone.value);
    }
    if (emergencyContact.present) {
      map['emergency_contact'] = Variable<String>(emergencyContact.value);
    }
    if (emergencyRelation.present) {
      map['emergency_relation'] = Variable<String>(emergencyRelation.value);
    }
    if (emergencyPhone.present) {
      map['emergency_phone'] = Variable<String>(emergencyPhone.value);
    }
    if (profileImageUrl.present) {
      map['profile_image_url'] = Variable<String>(profileImageUrl.value);
    }
    if (hasCumulativeRecord.present) {
      map['has_cumulative_record'] = Variable<bool>(hasCumulativeRecord.value);
    }
    if (hasPsychTest.present) {
      map['has_psych_test'] = Variable<bool>(hasPsychTest.value);
    }
    if (counselorId.present) {
      map['counselor_id'] = Variable<String>(counselorId.value);
    }
    if (remarks.present) {
      map['remarks'] = Variable<String>(remarks.value);
    }
    if (enrolledAt.present) {
      map['enrolled_at'] = Variable<DateTime>(enrolledAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StudentsTableCompanion(')
          ..write('id: $id, ')
          ..write('studentId: $studentId, ')
          ..write('firstName: $firstName, ')
          ..write('middleName: $middleName, ')
          ..write('lastName: $lastName, ')
          ..write('suffix: $suffix, ')
          ..write('gender: $gender, ')
          ..write('birthDate: $birthDate, ')
          ..write('birthPlace: $birthPlace, ')
          ..write('address: $address, ')
          ..write('phone: $phone, ')
          ..write('email: $email, ')
          ..write('religion: $religion, ')
          ..write('nationality: $nationality, ')
          ..write('college: $college, ')
          ..write('course: $course, ')
          ..write('yearLevel: $yearLevel, ')
          ..write('studentType: $studentType, ')
          ..write('status: $status, ')
          ..write('fatherName: $fatherName, ')
          ..write('fatherOccupation: $fatherOccupation, ')
          ..write('motherName: $motherName, ')
          ..write('motherOccupation: $motherOccupation, ')
          ..write('parentAddress: $parentAddress, ')
          ..write('parentPhone: $parentPhone, ')
          ..write('emergencyContact: $emergencyContact, ')
          ..write('emergencyRelation: $emergencyRelation, ')
          ..write('emergencyPhone: $emergencyPhone, ')
          ..write('profileImageUrl: $profileImageUrl, ')
          ..write('hasCumulativeRecord: $hasCumulativeRecord, ')
          ..write('hasPsychTest: $hasPsychTest, ')
          ..write('counselorId: $counselorId, ')
          ..write('remarks: $remarks, ')
          ..write('enrolledAt: $enrolledAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PsychologicalTestsTableTable extends PsychologicalTestsTable
    with TableInfo<$PsychologicalTestsTableTable, PsychologicalTestsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PsychologicalTestsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _studentIdMeta = const VerificationMeta(
    'studentId',
  );
  @override
  late final GeneratedColumn<String> studentId = GeneratedColumn<String>(
    'student_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES students (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _testTypeMeta = const VerificationMeta(
    'testType',
  );
  @override
  late final GeneratedColumn<String> testType = GeneratedColumn<String>(
    'test_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _schoolYearMeta = const VerificationMeta(
    'schoolYear',
  );
  @override
  late final GeneratedColumn<String> schoolYear = GeneratedColumn<String>(
    'school_year',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _semesterMeta = const VerificationMeta(
    'semester',
  );
  @override
  late final GeneratedColumn<String> semester = GeneratedColumn<String>(
    'semester',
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
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _testDateMeta = const VerificationMeta(
    'testDate',
  );
  @override
  late final GeneratedColumn<DateTime> testDate = GeneratedColumn<DateTime>(
    'test_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _interpretedAtMeta = const VerificationMeta(
    'interpretedAt',
  );
  @override
  late final GeneratedColumn<DateTime> interpretedAt =
      GeneratedColumn<DateTime>(
        'interpreted_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _rawScoresMeta = const VerificationMeta(
    'rawScores',
  );
  @override
  late final GeneratedColumn<String> rawScores = GeneratedColumn<String>(
    'raw_scores',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _anxietyLevelMeta = const VerificationMeta(
    'anxietyLevel',
  );
  @override
  late final GeneratedColumn<String> anxietyLevel = GeneratedColumn<String>(
    'anxiety_level',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _depressionLevelMeta = const VerificationMeta(
    'depressionLevel',
  );
  @override
  late final GeneratedColumn<String> depressionLevel = GeneratedColumn<String>(
    'depression_level',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stressLevelMeta = const VerificationMeta(
    'stressLevel',
  );
  @override
  late final GeneratedColumn<String> stressLevel = GeneratedColumn<String>(
    'stress_level',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _selfEsteemLevelMeta = const VerificationMeta(
    'selfEsteemLevel',
  );
  @override
  late final GeneratedColumn<String> selfEsteemLevel = GeneratedColumn<String>(
    'self_esteem_level',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _totalScoreMeta = const VerificationMeta(
    'totalScore',
  );
  @override
  late final GeneratedColumn<double> totalScore = GeneratedColumn<double>(
    'total_score',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _overallInterpretationMeta =
      const VerificationMeta('overallInterpretation');
  @override
  late final GeneratedColumn<String> overallInterpretation =
      GeneratedColumn<String>(
        'overall_interpretation',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _casScaleMeta = const VerificationMeta(
    'casScale',
  );
  @override
  late final GeneratedColumn<String> casScale = GeneratedColumn<String>(
    'cas_scale',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _needsCounselingMeta = const VerificationMeta(
    'needsCounseling',
  );
  @override
  late final GeneratedColumn<bool> needsCounseling = GeneratedColumn<bool>(
    'needs_counseling',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("needs_counseling" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _administeredByMeta = const VerificationMeta(
    'administeredBy',
  );
  @override
  late final GeneratedColumn<String> administeredBy = GeneratedColumn<String>(
    'administered_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _interpretedByMeta = const VerificationMeta(
    'interpretedBy',
  );
  @override
  late final GeneratedColumn<String> interpretedBy = GeneratedColumn<String>(
    'interpreted_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _remarksMeta = const VerificationMeta(
    'remarks',
  );
  @override
  late final GeneratedColumn<String> remarks = GeneratedColumn<String>(
    'remarks',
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
    studentId,
    testType,
    schoolYear,
    semester,
    status,
    testDate,
    interpretedAt,
    rawScores,
    anxietyLevel,
    depressionLevel,
    stressLevel,
    selfEsteemLevel,
    totalScore,
    overallInterpretation,
    casScale,
    needsCounseling,
    administeredBy,
    interpretedBy,
    remarks,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'psychological_tests';
  @override
  VerificationContext validateIntegrity(
    Insertable<PsychologicalTestsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('student_id')) {
      context.handle(
        _studentIdMeta,
        studentId.isAcceptableOrUnknown(data['student_id']!, _studentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_studentIdMeta);
    }
    if (data.containsKey('test_type')) {
      context.handle(
        _testTypeMeta,
        testType.isAcceptableOrUnknown(data['test_type']!, _testTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_testTypeMeta);
    }
    if (data.containsKey('school_year')) {
      context.handle(
        _schoolYearMeta,
        schoolYear.isAcceptableOrUnknown(data['school_year']!, _schoolYearMeta),
      );
    } else if (isInserting) {
      context.missing(_schoolYearMeta);
    }
    if (data.containsKey('semester')) {
      context.handle(
        _semesterMeta,
        semester.isAcceptableOrUnknown(data['semester']!, _semesterMeta),
      );
    } else if (isInserting) {
      context.missing(_semesterMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('test_date')) {
      context.handle(
        _testDateMeta,
        testDate.isAcceptableOrUnknown(data['test_date']!, _testDateMeta),
      );
    }
    if (data.containsKey('interpreted_at')) {
      context.handle(
        _interpretedAtMeta,
        interpretedAt.isAcceptableOrUnknown(
          data['interpreted_at']!,
          _interpretedAtMeta,
        ),
      );
    }
    if (data.containsKey('raw_scores')) {
      context.handle(
        _rawScoresMeta,
        rawScores.isAcceptableOrUnknown(data['raw_scores']!, _rawScoresMeta),
      );
    }
    if (data.containsKey('anxiety_level')) {
      context.handle(
        _anxietyLevelMeta,
        anxietyLevel.isAcceptableOrUnknown(
          data['anxiety_level']!,
          _anxietyLevelMeta,
        ),
      );
    }
    if (data.containsKey('depression_level')) {
      context.handle(
        _depressionLevelMeta,
        depressionLevel.isAcceptableOrUnknown(
          data['depression_level']!,
          _depressionLevelMeta,
        ),
      );
    }
    if (data.containsKey('stress_level')) {
      context.handle(
        _stressLevelMeta,
        stressLevel.isAcceptableOrUnknown(
          data['stress_level']!,
          _stressLevelMeta,
        ),
      );
    }
    if (data.containsKey('self_esteem_level')) {
      context.handle(
        _selfEsteemLevelMeta,
        selfEsteemLevel.isAcceptableOrUnknown(
          data['self_esteem_level']!,
          _selfEsteemLevelMeta,
        ),
      );
    }
    if (data.containsKey('total_score')) {
      context.handle(
        _totalScoreMeta,
        totalScore.isAcceptableOrUnknown(data['total_score']!, _totalScoreMeta),
      );
    }
    if (data.containsKey('overall_interpretation')) {
      context.handle(
        _overallInterpretationMeta,
        overallInterpretation.isAcceptableOrUnknown(
          data['overall_interpretation']!,
          _overallInterpretationMeta,
        ),
      );
    }
    if (data.containsKey('cas_scale')) {
      context.handle(
        _casScaleMeta,
        casScale.isAcceptableOrUnknown(data['cas_scale']!, _casScaleMeta),
      );
    }
    if (data.containsKey('needs_counseling')) {
      context.handle(
        _needsCounselingMeta,
        needsCounseling.isAcceptableOrUnknown(
          data['needs_counseling']!,
          _needsCounselingMeta,
        ),
      );
    }
    if (data.containsKey('administered_by')) {
      context.handle(
        _administeredByMeta,
        administeredBy.isAcceptableOrUnknown(
          data['administered_by']!,
          _administeredByMeta,
        ),
      );
    }
    if (data.containsKey('interpreted_by')) {
      context.handle(
        _interpretedByMeta,
        interpretedBy.isAcceptableOrUnknown(
          data['interpreted_by']!,
          _interpretedByMeta,
        ),
      );
    }
    if (data.containsKey('remarks')) {
      context.handle(
        _remarksMeta,
        remarks.isAcceptableOrUnknown(data['remarks']!, _remarksMeta),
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
  PsychologicalTestsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PsychologicalTestsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      studentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}student_id'],
      )!,
      testType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}test_type'],
      )!,
      schoolYear: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}school_year'],
      )!,
      semester: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}semester'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      testDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}test_date'],
      ),
      interpretedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}interpreted_at'],
      ),
      rawScores: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}raw_scores'],
      ),
      anxietyLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}anxiety_level'],
      ),
      depressionLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}depression_level'],
      ),
      stressLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}stress_level'],
      ),
      selfEsteemLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}self_esteem_level'],
      ),
      totalScore: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_score'],
      ),
      overallInterpretation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}overall_interpretation'],
      ),
      casScale: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cas_scale'],
      ),
      needsCounseling: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}needs_counseling'],
      )!,
      administeredBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}administered_by'],
      ),
      interpretedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}interpreted_by'],
      ),
      remarks: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remarks'],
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
  $PsychologicalTestsTableTable createAlias(String alias) {
    return $PsychologicalTestsTableTable(attachedDatabase, alias);
  }
}

class PsychologicalTestsTableData extends DataClass
    implements Insertable<PsychologicalTestsTableData> {
  final String id;
  final String studentId;
  final String testType;
  final String schoolYear;
  final String semester;
  final String status;
  final DateTime? testDate;
  final DateTime? interpretedAt;
  final String? rawScores;
  final String? anxietyLevel;
  final String? depressionLevel;
  final String? stressLevel;
  final String? selfEsteemLevel;
  final double? totalScore;
  final String? overallInterpretation;
  final String? casScale;
  final bool needsCounseling;
  final String? administeredBy;
  final String? interpretedBy;
  final String? remarks;
  final DateTime createdAt;
  final DateTime updatedAt;
  const PsychologicalTestsTableData({
    required this.id,
    required this.studentId,
    required this.testType,
    required this.schoolYear,
    required this.semester,
    required this.status,
    this.testDate,
    this.interpretedAt,
    this.rawScores,
    this.anxietyLevel,
    this.depressionLevel,
    this.stressLevel,
    this.selfEsteemLevel,
    this.totalScore,
    this.overallInterpretation,
    this.casScale,
    required this.needsCounseling,
    this.administeredBy,
    this.interpretedBy,
    this.remarks,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['student_id'] = Variable<String>(studentId);
    map['test_type'] = Variable<String>(testType);
    map['school_year'] = Variable<String>(schoolYear);
    map['semester'] = Variable<String>(semester);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || testDate != null) {
      map['test_date'] = Variable<DateTime>(testDate);
    }
    if (!nullToAbsent || interpretedAt != null) {
      map['interpreted_at'] = Variable<DateTime>(interpretedAt);
    }
    if (!nullToAbsent || rawScores != null) {
      map['raw_scores'] = Variable<String>(rawScores);
    }
    if (!nullToAbsent || anxietyLevel != null) {
      map['anxiety_level'] = Variable<String>(anxietyLevel);
    }
    if (!nullToAbsent || depressionLevel != null) {
      map['depression_level'] = Variable<String>(depressionLevel);
    }
    if (!nullToAbsent || stressLevel != null) {
      map['stress_level'] = Variable<String>(stressLevel);
    }
    if (!nullToAbsent || selfEsteemLevel != null) {
      map['self_esteem_level'] = Variable<String>(selfEsteemLevel);
    }
    if (!nullToAbsent || totalScore != null) {
      map['total_score'] = Variable<double>(totalScore);
    }
    if (!nullToAbsent || overallInterpretation != null) {
      map['overall_interpretation'] = Variable<String>(overallInterpretation);
    }
    if (!nullToAbsent || casScale != null) {
      map['cas_scale'] = Variable<String>(casScale);
    }
    map['needs_counseling'] = Variable<bool>(needsCounseling);
    if (!nullToAbsent || administeredBy != null) {
      map['administered_by'] = Variable<String>(administeredBy);
    }
    if (!nullToAbsent || interpretedBy != null) {
      map['interpreted_by'] = Variable<String>(interpretedBy);
    }
    if (!nullToAbsent || remarks != null) {
      map['remarks'] = Variable<String>(remarks);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  PsychologicalTestsTableCompanion toCompanion(bool nullToAbsent) {
    return PsychologicalTestsTableCompanion(
      id: Value(id),
      studentId: Value(studentId),
      testType: Value(testType),
      schoolYear: Value(schoolYear),
      semester: Value(semester),
      status: Value(status),
      testDate: testDate == null && nullToAbsent
          ? const Value.absent()
          : Value(testDate),
      interpretedAt: interpretedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(interpretedAt),
      rawScores: rawScores == null && nullToAbsent
          ? const Value.absent()
          : Value(rawScores),
      anxietyLevel: anxietyLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(anxietyLevel),
      depressionLevel: depressionLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(depressionLevel),
      stressLevel: stressLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(stressLevel),
      selfEsteemLevel: selfEsteemLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(selfEsteemLevel),
      totalScore: totalScore == null && nullToAbsent
          ? const Value.absent()
          : Value(totalScore),
      overallInterpretation: overallInterpretation == null && nullToAbsent
          ? const Value.absent()
          : Value(overallInterpretation),
      casScale: casScale == null && nullToAbsent
          ? const Value.absent()
          : Value(casScale),
      needsCounseling: Value(needsCounseling),
      administeredBy: administeredBy == null && nullToAbsent
          ? const Value.absent()
          : Value(administeredBy),
      interpretedBy: interpretedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(interpretedBy),
      remarks: remarks == null && nullToAbsent
          ? const Value.absent()
          : Value(remarks),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory PsychologicalTestsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PsychologicalTestsTableData(
      id: serializer.fromJson<String>(json['id']),
      studentId: serializer.fromJson<String>(json['studentId']),
      testType: serializer.fromJson<String>(json['testType']),
      schoolYear: serializer.fromJson<String>(json['schoolYear']),
      semester: serializer.fromJson<String>(json['semester']),
      status: serializer.fromJson<String>(json['status']),
      testDate: serializer.fromJson<DateTime?>(json['testDate']),
      interpretedAt: serializer.fromJson<DateTime?>(json['interpretedAt']),
      rawScores: serializer.fromJson<String?>(json['rawScores']),
      anxietyLevel: serializer.fromJson<String?>(json['anxietyLevel']),
      depressionLevel: serializer.fromJson<String?>(json['depressionLevel']),
      stressLevel: serializer.fromJson<String?>(json['stressLevel']),
      selfEsteemLevel: serializer.fromJson<String?>(json['selfEsteemLevel']),
      totalScore: serializer.fromJson<double?>(json['totalScore']),
      overallInterpretation: serializer.fromJson<String?>(
        json['overallInterpretation'],
      ),
      casScale: serializer.fromJson<String?>(json['casScale']),
      needsCounseling: serializer.fromJson<bool>(json['needsCounseling']),
      administeredBy: serializer.fromJson<String?>(json['administeredBy']),
      interpretedBy: serializer.fromJson<String?>(json['interpretedBy']),
      remarks: serializer.fromJson<String?>(json['remarks']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'studentId': serializer.toJson<String>(studentId),
      'testType': serializer.toJson<String>(testType),
      'schoolYear': serializer.toJson<String>(schoolYear),
      'semester': serializer.toJson<String>(semester),
      'status': serializer.toJson<String>(status),
      'testDate': serializer.toJson<DateTime?>(testDate),
      'interpretedAt': serializer.toJson<DateTime?>(interpretedAt),
      'rawScores': serializer.toJson<String?>(rawScores),
      'anxietyLevel': serializer.toJson<String?>(anxietyLevel),
      'depressionLevel': serializer.toJson<String?>(depressionLevel),
      'stressLevel': serializer.toJson<String?>(stressLevel),
      'selfEsteemLevel': serializer.toJson<String?>(selfEsteemLevel),
      'totalScore': serializer.toJson<double?>(totalScore),
      'overallInterpretation': serializer.toJson<String?>(
        overallInterpretation,
      ),
      'casScale': serializer.toJson<String?>(casScale),
      'needsCounseling': serializer.toJson<bool>(needsCounseling),
      'administeredBy': serializer.toJson<String?>(administeredBy),
      'interpretedBy': serializer.toJson<String?>(interpretedBy),
      'remarks': serializer.toJson<String?>(remarks),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  PsychologicalTestsTableData copyWith({
    String? id,
    String? studentId,
    String? testType,
    String? schoolYear,
    String? semester,
    String? status,
    Value<DateTime?> testDate = const Value.absent(),
    Value<DateTime?> interpretedAt = const Value.absent(),
    Value<String?> rawScores = const Value.absent(),
    Value<String?> anxietyLevel = const Value.absent(),
    Value<String?> depressionLevel = const Value.absent(),
    Value<String?> stressLevel = const Value.absent(),
    Value<String?> selfEsteemLevel = const Value.absent(),
    Value<double?> totalScore = const Value.absent(),
    Value<String?> overallInterpretation = const Value.absent(),
    Value<String?> casScale = const Value.absent(),
    bool? needsCounseling,
    Value<String?> administeredBy = const Value.absent(),
    Value<String?> interpretedBy = const Value.absent(),
    Value<String?> remarks = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => PsychologicalTestsTableData(
    id: id ?? this.id,
    studentId: studentId ?? this.studentId,
    testType: testType ?? this.testType,
    schoolYear: schoolYear ?? this.schoolYear,
    semester: semester ?? this.semester,
    status: status ?? this.status,
    testDate: testDate.present ? testDate.value : this.testDate,
    interpretedAt: interpretedAt.present
        ? interpretedAt.value
        : this.interpretedAt,
    rawScores: rawScores.present ? rawScores.value : this.rawScores,
    anxietyLevel: anxietyLevel.present ? anxietyLevel.value : this.anxietyLevel,
    depressionLevel: depressionLevel.present
        ? depressionLevel.value
        : this.depressionLevel,
    stressLevel: stressLevel.present ? stressLevel.value : this.stressLevel,
    selfEsteemLevel: selfEsteemLevel.present
        ? selfEsteemLevel.value
        : this.selfEsteemLevel,
    totalScore: totalScore.present ? totalScore.value : this.totalScore,
    overallInterpretation: overallInterpretation.present
        ? overallInterpretation.value
        : this.overallInterpretation,
    casScale: casScale.present ? casScale.value : this.casScale,
    needsCounseling: needsCounseling ?? this.needsCounseling,
    administeredBy: administeredBy.present
        ? administeredBy.value
        : this.administeredBy,
    interpretedBy: interpretedBy.present
        ? interpretedBy.value
        : this.interpretedBy,
    remarks: remarks.present ? remarks.value : this.remarks,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  PsychologicalTestsTableData copyWithCompanion(
    PsychologicalTestsTableCompanion data,
  ) {
    return PsychologicalTestsTableData(
      id: data.id.present ? data.id.value : this.id,
      studentId: data.studentId.present ? data.studentId.value : this.studentId,
      testType: data.testType.present ? data.testType.value : this.testType,
      schoolYear: data.schoolYear.present
          ? data.schoolYear.value
          : this.schoolYear,
      semester: data.semester.present ? data.semester.value : this.semester,
      status: data.status.present ? data.status.value : this.status,
      testDate: data.testDate.present ? data.testDate.value : this.testDate,
      interpretedAt: data.interpretedAt.present
          ? data.interpretedAt.value
          : this.interpretedAt,
      rawScores: data.rawScores.present ? data.rawScores.value : this.rawScores,
      anxietyLevel: data.anxietyLevel.present
          ? data.anxietyLevel.value
          : this.anxietyLevel,
      depressionLevel: data.depressionLevel.present
          ? data.depressionLevel.value
          : this.depressionLevel,
      stressLevel: data.stressLevel.present
          ? data.stressLevel.value
          : this.stressLevel,
      selfEsteemLevel: data.selfEsteemLevel.present
          ? data.selfEsteemLevel.value
          : this.selfEsteemLevel,
      totalScore: data.totalScore.present
          ? data.totalScore.value
          : this.totalScore,
      overallInterpretation: data.overallInterpretation.present
          ? data.overallInterpretation.value
          : this.overallInterpretation,
      casScale: data.casScale.present ? data.casScale.value : this.casScale,
      needsCounseling: data.needsCounseling.present
          ? data.needsCounseling.value
          : this.needsCounseling,
      administeredBy: data.administeredBy.present
          ? data.administeredBy.value
          : this.administeredBy,
      interpretedBy: data.interpretedBy.present
          ? data.interpretedBy.value
          : this.interpretedBy,
      remarks: data.remarks.present ? data.remarks.value : this.remarks,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PsychologicalTestsTableData(')
          ..write('id: $id, ')
          ..write('studentId: $studentId, ')
          ..write('testType: $testType, ')
          ..write('schoolYear: $schoolYear, ')
          ..write('semester: $semester, ')
          ..write('status: $status, ')
          ..write('testDate: $testDate, ')
          ..write('interpretedAt: $interpretedAt, ')
          ..write('rawScores: $rawScores, ')
          ..write('anxietyLevel: $anxietyLevel, ')
          ..write('depressionLevel: $depressionLevel, ')
          ..write('stressLevel: $stressLevel, ')
          ..write('selfEsteemLevel: $selfEsteemLevel, ')
          ..write('totalScore: $totalScore, ')
          ..write('overallInterpretation: $overallInterpretation, ')
          ..write('casScale: $casScale, ')
          ..write('needsCounseling: $needsCounseling, ')
          ..write('administeredBy: $administeredBy, ')
          ..write('interpretedBy: $interpretedBy, ')
          ..write('remarks: $remarks, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    studentId,
    testType,
    schoolYear,
    semester,
    status,
    testDate,
    interpretedAt,
    rawScores,
    anxietyLevel,
    depressionLevel,
    stressLevel,
    selfEsteemLevel,
    totalScore,
    overallInterpretation,
    casScale,
    needsCounseling,
    administeredBy,
    interpretedBy,
    remarks,
    createdAt,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PsychologicalTestsTableData &&
          other.id == this.id &&
          other.studentId == this.studentId &&
          other.testType == this.testType &&
          other.schoolYear == this.schoolYear &&
          other.semester == this.semester &&
          other.status == this.status &&
          other.testDate == this.testDate &&
          other.interpretedAt == this.interpretedAt &&
          other.rawScores == this.rawScores &&
          other.anxietyLevel == this.anxietyLevel &&
          other.depressionLevel == this.depressionLevel &&
          other.stressLevel == this.stressLevel &&
          other.selfEsteemLevel == this.selfEsteemLevel &&
          other.totalScore == this.totalScore &&
          other.overallInterpretation == this.overallInterpretation &&
          other.casScale == this.casScale &&
          other.needsCounseling == this.needsCounseling &&
          other.administeredBy == this.administeredBy &&
          other.interpretedBy == this.interpretedBy &&
          other.remarks == this.remarks &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class PsychologicalTestsTableCompanion
    extends UpdateCompanion<PsychologicalTestsTableData> {
  final Value<String> id;
  final Value<String> studentId;
  final Value<String> testType;
  final Value<String> schoolYear;
  final Value<String> semester;
  final Value<String> status;
  final Value<DateTime?> testDate;
  final Value<DateTime?> interpretedAt;
  final Value<String?> rawScores;
  final Value<String?> anxietyLevel;
  final Value<String?> depressionLevel;
  final Value<String?> stressLevel;
  final Value<String?> selfEsteemLevel;
  final Value<double?> totalScore;
  final Value<String?> overallInterpretation;
  final Value<String?> casScale;
  final Value<bool> needsCounseling;
  final Value<String?> administeredBy;
  final Value<String?> interpretedBy;
  final Value<String?> remarks;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const PsychologicalTestsTableCompanion({
    this.id = const Value.absent(),
    this.studentId = const Value.absent(),
    this.testType = const Value.absent(),
    this.schoolYear = const Value.absent(),
    this.semester = const Value.absent(),
    this.status = const Value.absent(),
    this.testDate = const Value.absent(),
    this.interpretedAt = const Value.absent(),
    this.rawScores = const Value.absent(),
    this.anxietyLevel = const Value.absent(),
    this.depressionLevel = const Value.absent(),
    this.stressLevel = const Value.absent(),
    this.selfEsteemLevel = const Value.absent(),
    this.totalScore = const Value.absent(),
    this.overallInterpretation = const Value.absent(),
    this.casScale = const Value.absent(),
    this.needsCounseling = const Value.absent(),
    this.administeredBy = const Value.absent(),
    this.interpretedBy = const Value.absent(),
    this.remarks = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PsychologicalTestsTableCompanion.insert({
    required String id,
    required String studentId,
    required String testType,
    required String schoolYear,
    required String semester,
    this.status = const Value.absent(),
    this.testDate = const Value.absent(),
    this.interpretedAt = const Value.absent(),
    this.rawScores = const Value.absent(),
    this.anxietyLevel = const Value.absent(),
    this.depressionLevel = const Value.absent(),
    this.stressLevel = const Value.absent(),
    this.selfEsteemLevel = const Value.absent(),
    this.totalScore = const Value.absent(),
    this.overallInterpretation = const Value.absent(),
    this.casScale = const Value.absent(),
    this.needsCounseling = const Value.absent(),
    this.administeredBy = const Value.absent(),
    this.interpretedBy = const Value.absent(),
    this.remarks = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       studentId = Value(studentId),
       testType = Value(testType),
       schoolYear = Value(schoolYear),
       semester = Value(semester);
  static Insertable<PsychologicalTestsTableData> custom({
    Expression<String>? id,
    Expression<String>? studentId,
    Expression<String>? testType,
    Expression<String>? schoolYear,
    Expression<String>? semester,
    Expression<String>? status,
    Expression<DateTime>? testDate,
    Expression<DateTime>? interpretedAt,
    Expression<String>? rawScores,
    Expression<String>? anxietyLevel,
    Expression<String>? depressionLevel,
    Expression<String>? stressLevel,
    Expression<String>? selfEsteemLevel,
    Expression<double>? totalScore,
    Expression<String>? overallInterpretation,
    Expression<String>? casScale,
    Expression<bool>? needsCounseling,
    Expression<String>? administeredBy,
    Expression<String>? interpretedBy,
    Expression<String>? remarks,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (studentId != null) 'student_id': studentId,
      if (testType != null) 'test_type': testType,
      if (schoolYear != null) 'school_year': schoolYear,
      if (semester != null) 'semester': semester,
      if (status != null) 'status': status,
      if (testDate != null) 'test_date': testDate,
      if (interpretedAt != null) 'interpreted_at': interpretedAt,
      if (rawScores != null) 'raw_scores': rawScores,
      if (anxietyLevel != null) 'anxiety_level': anxietyLevel,
      if (depressionLevel != null) 'depression_level': depressionLevel,
      if (stressLevel != null) 'stress_level': stressLevel,
      if (selfEsteemLevel != null) 'self_esteem_level': selfEsteemLevel,
      if (totalScore != null) 'total_score': totalScore,
      if (overallInterpretation != null)
        'overall_interpretation': overallInterpretation,
      if (casScale != null) 'cas_scale': casScale,
      if (needsCounseling != null) 'needs_counseling': needsCounseling,
      if (administeredBy != null) 'administered_by': administeredBy,
      if (interpretedBy != null) 'interpreted_by': interpretedBy,
      if (remarks != null) 'remarks': remarks,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PsychologicalTestsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? studentId,
    Value<String>? testType,
    Value<String>? schoolYear,
    Value<String>? semester,
    Value<String>? status,
    Value<DateTime?>? testDate,
    Value<DateTime?>? interpretedAt,
    Value<String?>? rawScores,
    Value<String?>? anxietyLevel,
    Value<String?>? depressionLevel,
    Value<String?>? stressLevel,
    Value<String?>? selfEsteemLevel,
    Value<double?>? totalScore,
    Value<String?>? overallInterpretation,
    Value<String?>? casScale,
    Value<bool>? needsCounseling,
    Value<String?>? administeredBy,
    Value<String?>? interpretedBy,
    Value<String?>? remarks,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return PsychologicalTestsTableCompanion(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      testType: testType ?? this.testType,
      schoolYear: schoolYear ?? this.schoolYear,
      semester: semester ?? this.semester,
      status: status ?? this.status,
      testDate: testDate ?? this.testDate,
      interpretedAt: interpretedAt ?? this.interpretedAt,
      rawScores: rawScores ?? this.rawScores,
      anxietyLevel: anxietyLevel ?? this.anxietyLevel,
      depressionLevel: depressionLevel ?? this.depressionLevel,
      stressLevel: stressLevel ?? this.stressLevel,
      selfEsteemLevel: selfEsteemLevel ?? this.selfEsteemLevel,
      totalScore: totalScore ?? this.totalScore,
      overallInterpretation:
          overallInterpretation ?? this.overallInterpretation,
      casScale: casScale ?? this.casScale,
      needsCounseling: needsCounseling ?? this.needsCounseling,
      administeredBy: administeredBy ?? this.administeredBy,
      interpretedBy: interpretedBy ?? this.interpretedBy,
      remarks: remarks ?? this.remarks,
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
    if (studentId.present) {
      map['student_id'] = Variable<String>(studentId.value);
    }
    if (testType.present) {
      map['test_type'] = Variable<String>(testType.value);
    }
    if (schoolYear.present) {
      map['school_year'] = Variable<String>(schoolYear.value);
    }
    if (semester.present) {
      map['semester'] = Variable<String>(semester.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (testDate.present) {
      map['test_date'] = Variable<DateTime>(testDate.value);
    }
    if (interpretedAt.present) {
      map['interpreted_at'] = Variable<DateTime>(interpretedAt.value);
    }
    if (rawScores.present) {
      map['raw_scores'] = Variable<String>(rawScores.value);
    }
    if (anxietyLevel.present) {
      map['anxiety_level'] = Variable<String>(anxietyLevel.value);
    }
    if (depressionLevel.present) {
      map['depression_level'] = Variable<String>(depressionLevel.value);
    }
    if (stressLevel.present) {
      map['stress_level'] = Variable<String>(stressLevel.value);
    }
    if (selfEsteemLevel.present) {
      map['self_esteem_level'] = Variable<String>(selfEsteemLevel.value);
    }
    if (totalScore.present) {
      map['total_score'] = Variable<double>(totalScore.value);
    }
    if (overallInterpretation.present) {
      map['overall_interpretation'] = Variable<String>(
        overallInterpretation.value,
      );
    }
    if (casScale.present) {
      map['cas_scale'] = Variable<String>(casScale.value);
    }
    if (needsCounseling.present) {
      map['needs_counseling'] = Variable<bool>(needsCounseling.value);
    }
    if (administeredBy.present) {
      map['administered_by'] = Variable<String>(administeredBy.value);
    }
    if (interpretedBy.present) {
      map['interpreted_by'] = Variable<String>(interpretedBy.value);
    }
    if (remarks.present) {
      map['remarks'] = Variable<String>(remarks.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PsychologicalTestsTableCompanion(')
          ..write('id: $id, ')
          ..write('studentId: $studentId, ')
          ..write('testType: $testType, ')
          ..write('schoolYear: $schoolYear, ')
          ..write('semester: $semester, ')
          ..write('status: $status, ')
          ..write('testDate: $testDate, ')
          ..write('interpretedAt: $interpretedAt, ')
          ..write('rawScores: $rawScores, ')
          ..write('anxietyLevel: $anxietyLevel, ')
          ..write('depressionLevel: $depressionLevel, ')
          ..write('stressLevel: $stressLevel, ')
          ..write('selfEsteemLevel: $selfEsteemLevel, ')
          ..write('totalScore: $totalScore, ')
          ..write('overallInterpretation: $overallInterpretation, ')
          ..write('casScale: $casScale, ')
          ..write('needsCounseling: $needsCounseling, ')
          ..write('administeredBy: $administeredBy, ')
          ..write('interpretedBy: $interpretedBy, ')
          ..write('remarks: $remarks, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CounselingSessionsTableTable extends CounselingSessionsTable
    with TableInfo<$CounselingSessionsTableTable, CounselingSessionsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CounselingSessionsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _studentIdMeta = const VerificationMeta(
    'studentId',
  );
  @override
  late final GeneratedColumn<String> studentId = GeneratedColumn<String>(
    'student_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES students (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _counselorIdMeta = const VerificationMeta(
    'counselorId',
  );
  @override
  late final GeneratedColumn<String> counselorId = GeneratedColumn<String>(
    'counselor_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionTypeMeta = const VerificationMeta(
    'sessionType',
  );
  @override
  late final GeneratedColumn<String> sessionType = GeneratedColumn<String>(
    'session_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _concernMeta = const VerificationMeta(
    'concern',
  );
  @override
  late final GeneratedColumn<String> concern = GeneratedColumn<String>(
    'concern',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionDateMeta = const VerificationMeta(
    'sessionDate',
  );
  @override
  late final GeneratedColumn<String> sessionDate = GeneratedColumn<String>(
    'session_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startTimeMeta = const VerificationMeta(
    'startTime',
  );
  @override
  late final GeneratedColumn<String> startTime = GeneratedColumn<String>(
    'start_time',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _endTimeMeta = const VerificationMeta(
    'endTime',
  );
  @override
  late final GeneratedColumn<String> endTime = GeneratedColumn<String>(
    'end_time',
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
    defaultValue: const Constant('scheduled'),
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
  static const VerificationMeta _interventionsMeta = const VerificationMeta(
    'interventions',
  );
  @override
  late final GeneratedColumn<String> interventions = GeneratedColumn<String>(
    'interventions',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _recommendationsMeta = const VerificationMeta(
    'recommendations',
  );
  @override
  late final GeneratedColumn<String> recommendations = GeneratedColumn<String>(
    'recommendations',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _requiresFollowUpMeta = const VerificationMeta(
    'requiresFollowUp',
  );
  @override
  late final GeneratedColumn<bool> requiresFollowUp = GeneratedColumn<bool>(
    'requires_follow_up',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("requires_follow_up" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _followUpDateMeta = const VerificationMeta(
    'followUpDate',
  );
  @override
  late final GeneratedColumn<String> followUpDate = GeneratedColumn<String>(
    'follow_up_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sessionNumberMeta = const VerificationMeta(
    'sessionNumber',
  );
  @override
  late final GeneratedColumn<int> sessionNumber = GeneratedColumn<int>(
    'session_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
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
    studentId,
    counselorId,
    sessionType,
    concern,
    sessionDate,
    startTime,
    endTime,
    status,
    notes,
    interventions,
    recommendations,
    requiresFollowUp,
    followUpDate,
    sessionNumber,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'counseling_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<CounselingSessionsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('student_id')) {
      context.handle(
        _studentIdMeta,
        studentId.isAcceptableOrUnknown(data['student_id']!, _studentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_studentIdMeta);
    }
    if (data.containsKey('counselor_id')) {
      context.handle(
        _counselorIdMeta,
        counselorId.isAcceptableOrUnknown(
          data['counselor_id']!,
          _counselorIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_counselorIdMeta);
    }
    if (data.containsKey('session_type')) {
      context.handle(
        _sessionTypeMeta,
        sessionType.isAcceptableOrUnknown(
          data['session_type']!,
          _sessionTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sessionTypeMeta);
    }
    if (data.containsKey('concern')) {
      context.handle(
        _concernMeta,
        concern.isAcceptableOrUnknown(data['concern']!, _concernMeta),
      );
    } else if (isInserting) {
      context.missing(_concernMeta);
    }
    if (data.containsKey('session_date')) {
      context.handle(
        _sessionDateMeta,
        sessionDate.isAcceptableOrUnknown(
          data['session_date']!,
          _sessionDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sessionDateMeta);
    }
    if (data.containsKey('start_time')) {
      context.handle(
        _startTimeMeta,
        startTime.isAcceptableOrUnknown(data['start_time']!, _startTimeMeta),
      );
    }
    if (data.containsKey('end_time')) {
      context.handle(
        _endTimeMeta,
        endTime.isAcceptableOrUnknown(data['end_time']!, _endTimeMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('interventions')) {
      context.handle(
        _interventionsMeta,
        interventions.isAcceptableOrUnknown(
          data['interventions']!,
          _interventionsMeta,
        ),
      );
    }
    if (data.containsKey('recommendations')) {
      context.handle(
        _recommendationsMeta,
        recommendations.isAcceptableOrUnknown(
          data['recommendations']!,
          _recommendationsMeta,
        ),
      );
    }
    if (data.containsKey('requires_follow_up')) {
      context.handle(
        _requiresFollowUpMeta,
        requiresFollowUp.isAcceptableOrUnknown(
          data['requires_follow_up']!,
          _requiresFollowUpMeta,
        ),
      );
    }
    if (data.containsKey('follow_up_date')) {
      context.handle(
        _followUpDateMeta,
        followUpDate.isAcceptableOrUnknown(
          data['follow_up_date']!,
          _followUpDateMeta,
        ),
      );
    }
    if (data.containsKey('session_number')) {
      context.handle(
        _sessionNumberMeta,
        sessionNumber.isAcceptableOrUnknown(
          data['session_number']!,
          _sessionNumberMeta,
        ),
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
  CounselingSessionsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CounselingSessionsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      studentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}student_id'],
      )!,
      counselorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}counselor_id'],
      )!,
      sessionType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_type'],
      )!,
      concern: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}concern'],
      )!,
      sessionDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_date'],
      )!,
      startTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}start_time'],
      ),
      endTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}end_time'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      interventions: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}interventions'],
      ),
      recommendations: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recommendations'],
      ),
      requiresFollowUp: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}requires_follow_up'],
      )!,
      followUpDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}follow_up_date'],
      ),
      sessionNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}session_number'],
      )!,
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
  $CounselingSessionsTableTable createAlias(String alias) {
    return $CounselingSessionsTableTable(attachedDatabase, alias);
  }
}

class CounselingSessionsTableData extends DataClass
    implements Insertable<CounselingSessionsTableData> {
  final String id;
  final String studentId;
  final String counselorId;
  final String sessionType;
  final String concern;
  final String sessionDate;
  final String? startTime;
  final String? endTime;
  final String status;
  final String? notes;
  final String? interventions;
  final String? recommendations;
  final bool requiresFollowUp;
  final String? followUpDate;
  final int sessionNumber;
  final DateTime createdAt;
  final DateTime updatedAt;
  const CounselingSessionsTableData({
    required this.id,
    required this.studentId,
    required this.counselorId,
    required this.sessionType,
    required this.concern,
    required this.sessionDate,
    this.startTime,
    this.endTime,
    required this.status,
    this.notes,
    this.interventions,
    this.recommendations,
    required this.requiresFollowUp,
    this.followUpDate,
    required this.sessionNumber,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['student_id'] = Variable<String>(studentId);
    map['counselor_id'] = Variable<String>(counselorId);
    map['session_type'] = Variable<String>(sessionType);
    map['concern'] = Variable<String>(concern);
    map['session_date'] = Variable<String>(sessionDate);
    if (!nullToAbsent || startTime != null) {
      map['start_time'] = Variable<String>(startTime);
    }
    if (!nullToAbsent || endTime != null) {
      map['end_time'] = Variable<String>(endTime);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || interventions != null) {
      map['interventions'] = Variable<String>(interventions);
    }
    if (!nullToAbsent || recommendations != null) {
      map['recommendations'] = Variable<String>(recommendations);
    }
    map['requires_follow_up'] = Variable<bool>(requiresFollowUp);
    if (!nullToAbsent || followUpDate != null) {
      map['follow_up_date'] = Variable<String>(followUpDate);
    }
    map['session_number'] = Variable<int>(sessionNumber);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CounselingSessionsTableCompanion toCompanion(bool nullToAbsent) {
    return CounselingSessionsTableCompanion(
      id: Value(id),
      studentId: Value(studentId),
      counselorId: Value(counselorId),
      sessionType: Value(sessionType),
      concern: Value(concern),
      sessionDate: Value(sessionDate),
      startTime: startTime == null && nullToAbsent
          ? const Value.absent()
          : Value(startTime),
      endTime: endTime == null && nullToAbsent
          ? const Value.absent()
          : Value(endTime),
      status: Value(status),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      interventions: interventions == null && nullToAbsent
          ? const Value.absent()
          : Value(interventions),
      recommendations: recommendations == null && nullToAbsent
          ? const Value.absent()
          : Value(recommendations),
      requiresFollowUp: Value(requiresFollowUp),
      followUpDate: followUpDate == null && nullToAbsent
          ? const Value.absent()
          : Value(followUpDate),
      sessionNumber: Value(sessionNumber),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory CounselingSessionsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CounselingSessionsTableData(
      id: serializer.fromJson<String>(json['id']),
      studentId: serializer.fromJson<String>(json['studentId']),
      counselorId: serializer.fromJson<String>(json['counselorId']),
      sessionType: serializer.fromJson<String>(json['sessionType']),
      concern: serializer.fromJson<String>(json['concern']),
      sessionDate: serializer.fromJson<String>(json['sessionDate']),
      startTime: serializer.fromJson<String?>(json['startTime']),
      endTime: serializer.fromJson<String?>(json['endTime']),
      status: serializer.fromJson<String>(json['status']),
      notes: serializer.fromJson<String?>(json['notes']),
      interventions: serializer.fromJson<String?>(json['interventions']),
      recommendations: serializer.fromJson<String?>(json['recommendations']),
      requiresFollowUp: serializer.fromJson<bool>(json['requiresFollowUp']),
      followUpDate: serializer.fromJson<String?>(json['followUpDate']),
      sessionNumber: serializer.fromJson<int>(json['sessionNumber']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'studentId': serializer.toJson<String>(studentId),
      'counselorId': serializer.toJson<String>(counselorId),
      'sessionType': serializer.toJson<String>(sessionType),
      'concern': serializer.toJson<String>(concern),
      'sessionDate': serializer.toJson<String>(sessionDate),
      'startTime': serializer.toJson<String?>(startTime),
      'endTime': serializer.toJson<String?>(endTime),
      'status': serializer.toJson<String>(status),
      'notes': serializer.toJson<String?>(notes),
      'interventions': serializer.toJson<String?>(interventions),
      'recommendations': serializer.toJson<String?>(recommendations),
      'requiresFollowUp': serializer.toJson<bool>(requiresFollowUp),
      'followUpDate': serializer.toJson<String?>(followUpDate),
      'sessionNumber': serializer.toJson<int>(sessionNumber),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  CounselingSessionsTableData copyWith({
    String? id,
    String? studentId,
    String? counselorId,
    String? sessionType,
    String? concern,
    String? sessionDate,
    Value<String?> startTime = const Value.absent(),
    Value<String?> endTime = const Value.absent(),
    String? status,
    Value<String?> notes = const Value.absent(),
    Value<String?> interventions = const Value.absent(),
    Value<String?> recommendations = const Value.absent(),
    bool? requiresFollowUp,
    Value<String?> followUpDate = const Value.absent(),
    int? sessionNumber,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => CounselingSessionsTableData(
    id: id ?? this.id,
    studentId: studentId ?? this.studentId,
    counselorId: counselorId ?? this.counselorId,
    sessionType: sessionType ?? this.sessionType,
    concern: concern ?? this.concern,
    sessionDate: sessionDate ?? this.sessionDate,
    startTime: startTime.present ? startTime.value : this.startTime,
    endTime: endTime.present ? endTime.value : this.endTime,
    status: status ?? this.status,
    notes: notes.present ? notes.value : this.notes,
    interventions: interventions.present
        ? interventions.value
        : this.interventions,
    recommendations: recommendations.present
        ? recommendations.value
        : this.recommendations,
    requiresFollowUp: requiresFollowUp ?? this.requiresFollowUp,
    followUpDate: followUpDate.present ? followUpDate.value : this.followUpDate,
    sessionNumber: sessionNumber ?? this.sessionNumber,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  CounselingSessionsTableData copyWithCompanion(
    CounselingSessionsTableCompanion data,
  ) {
    return CounselingSessionsTableData(
      id: data.id.present ? data.id.value : this.id,
      studentId: data.studentId.present ? data.studentId.value : this.studentId,
      counselorId: data.counselorId.present
          ? data.counselorId.value
          : this.counselorId,
      sessionType: data.sessionType.present
          ? data.sessionType.value
          : this.sessionType,
      concern: data.concern.present ? data.concern.value : this.concern,
      sessionDate: data.sessionDate.present
          ? data.sessionDate.value
          : this.sessionDate,
      startTime: data.startTime.present ? data.startTime.value : this.startTime,
      endTime: data.endTime.present ? data.endTime.value : this.endTime,
      status: data.status.present ? data.status.value : this.status,
      notes: data.notes.present ? data.notes.value : this.notes,
      interventions: data.interventions.present
          ? data.interventions.value
          : this.interventions,
      recommendations: data.recommendations.present
          ? data.recommendations.value
          : this.recommendations,
      requiresFollowUp: data.requiresFollowUp.present
          ? data.requiresFollowUp.value
          : this.requiresFollowUp,
      followUpDate: data.followUpDate.present
          ? data.followUpDate.value
          : this.followUpDate,
      sessionNumber: data.sessionNumber.present
          ? data.sessionNumber.value
          : this.sessionNumber,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CounselingSessionsTableData(')
          ..write('id: $id, ')
          ..write('studentId: $studentId, ')
          ..write('counselorId: $counselorId, ')
          ..write('sessionType: $sessionType, ')
          ..write('concern: $concern, ')
          ..write('sessionDate: $sessionDate, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('status: $status, ')
          ..write('notes: $notes, ')
          ..write('interventions: $interventions, ')
          ..write('recommendations: $recommendations, ')
          ..write('requiresFollowUp: $requiresFollowUp, ')
          ..write('followUpDate: $followUpDate, ')
          ..write('sessionNumber: $sessionNumber, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    studentId,
    counselorId,
    sessionType,
    concern,
    sessionDate,
    startTime,
    endTime,
    status,
    notes,
    interventions,
    recommendations,
    requiresFollowUp,
    followUpDate,
    sessionNumber,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CounselingSessionsTableData &&
          other.id == this.id &&
          other.studentId == this.studentId &&
          other.counselorId == this.counselorId &&
          other.sessionType == this.sessionType &&
          other.concern == this.concern &&
          other.sessionDate == this.sessionDate &&
          other.startTime == this.startTime &&
          other.endTime == this.endTime &&
          other.status == this.status &&
          other.notes == this.notes &&
          other.interventions == this.interventions &&
          other.recommendations == this.recommendations &&
          other.requiresFollowUp == this.requiresFollowUp &&
          other.followUpDate == this.followUpDate &&
          other.sessionNumber == this.sessionNumber &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class CounselingSessionsTableCompanion
    extends UpdateCompanion<CounselingSessionsTableData> {
  final Value<String> id;
  final Value<String> studentId;
  final Value<String> counselorId;
  final Value<String> sessionType;
  final Value<String> concern;
  final Value<String> sessionDate;
  final Value<String?> startTime;
  final Value<String?> endTime;
  final Value<String> status;
  final Value<String?> notes;
  final Value<String?> interventions;
  final Value<String?> recommendations;
  final Value<bool> requiresFollowUp;
  final Value<String?> followUpDate;
  final Value<int> sessionNumber;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const CounselingSessionsTableCompanion({
    this.id = const Value.absent(),
    this.studentId = const Value.absent(),
    this.counselorId = const Value.absent(),
    this.sessionType = const Value.absent(),
    this.concern = const Value.absent(),
    this.sessionDate = const Value.absent(),
    this.startTime = const Value.absent(),
    this.endTime = const Value.absent(),
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
    this.interventions = const Value.absent(),
    this.recommendations = const Value.absent(),
    this.requiresFollowUp = const Value.absent(),
    this.followUpDate = const Value.absent(),
    this.sessionNumber = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CounselingSessionsTableCompanion.insert({
    required String id,
    required String studentId,
    required String counselorId,
    required String sessionType,
    required String concern,
    required String sessionDate,
    this.startTime = const Value.absent(),
    this.endTime = const Value.absent(),
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
    this.interventions = const Value.absent(),
    this.recommendations = const Value.absent(),
    this.requiresFollowUp = const Value.absent(),
    this.followUpDate = const Value.absent(),
    this.sessionNumber = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       studentId = Value(studentId),
       counselorId = Value(counselorId),
       sessionType = Value(sessionType),
       concern = Value(concern),
       sessionDate = Value(sessionDate);
  static Insertable<CounselingSessionsTableData> custom({
    Expression<String>? id,
    Expression<String>? studentId,
    Expression<String>? counselorId,
    Expression<String>? sessionType,
    Expression<String>? concern,
    Expression<String>? sessionDate,
    Expression<String>? startTime,
    Expression<String>? endTime,
    Expression<String>? status,
    Expression<String>? notes,
    Expression<String>? interventions,
    Expression<String>? recommendations,
    Expression<bool>? requiresFollowUp,
    Expression<String>? followUpDate,
    Expression<int>? sessionNumber,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (studentId != null) 'student_id': studentId,
      if (counselorId != null) 'counselor_id': counselorId,
      if (sessionType != null) 'session_type': sessionType,
      if (concern != null) 'concern': concern,
      if (sessionDate != null) 'session_date': sessionDate,
      if (startTime != null) 'start_time': startTime,
      if (endTime != null) 'end_time': endTime,
      if (status != null) 'status': status,
      if (notes != null) 'notes': notes,
      if (interventions != null) 'interventions': interventions,
      if (recommendations != null) 'recommendations': recommendations,
      if (requiresFollowUp != null) 'requires_follow_up': requiresFollowUp,
      if (followUpDate != null) 'follow_up_date': followUpDate,
      if (sessionNumber != null) 'session_number': sessionNumber,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CounselingSessionsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? studentId,
    Value<String>? counselorId,
    Value<String>? sessionType,
    Value<String>? concern,
    Value<String>? sessionDate,
    Value<String?>? startTime,
    Value<String?>? endTime,
    Value<String>? status,
    Value<String?>? notes,
    Value<String?>? interventions,
    Value<String?>? recommendations,
    Value<bool>? requiresFollowUp,
    Value<String?>? followUpDate,
    Value<int>? sessionNumber,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return CounselingSessionsTableCompanion(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      counselorId: counselorId ?? this.counselorId,
      sessionType: sessionType ?? this.sessionType,
      concern: concern ?? this.concern,
      sessionDate: sessionDate ?? this.sessionDate,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      interventions: interventions ?? this.interventions,
      recommendations: recommendations ?? this.recommendations,
      requiresFollowUp: requiresFollowUp ?? this.requiresFollowUp,
      followUpDate: followUpDate ?? this.followUpDate,
      sessionNumber: sessionNumber ?? this.sessionNumber,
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
    if (studentId.present) {
      map['student_id'] = Variable<String>(studentId.value);
    }
    if (counselorId.present) {
      map['counselor_id'] = Variable<String>(counselorId.value);
    }
    if (sessionType.present) {
      map['session_type'] = Variable<String>(sessionType.value);
    }
    if (concern.present) {
      map['concern'] = Variable<String>(concern.value);
    }
    if (sessionDate.present) {
      map['session_date'] = Variable<String>(sessionDate.value);
    }
    if (startTime.present) {
      map['start_time'] = Variable<String>(startTime.value);
    }
    if (endTime.present) {
      map['end_time'] = Variable<String>(endTime.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (interventions.present) {
      map['interventions'] = Variable<String>(interventions.value);
    }
    if (recommendations.present) {
      map['recommendations'] = Variable<String>(recommendations.value);
    }
    if (requiresFollowUp.present) {
      map['requires_follow_up'] = Variable<bool>(requiresFollowUp.value);
    }
    if (followUpDate.present) {
      map['follow_up_date'] = Variable<String>(followUpDate.value);
    }
    if (sessionNumber.present) {
      map['session_number'] = Variable<int>(sessionNumber.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CounselingSessionsTableCompanion(')
          ..write('id: $id, ')
          ..write('studentId: $studentId, ')
          ..write('counselorId: $counselorId, ')
          ..write('sessionType: $sessionType, ')
          ..write('concern: $concern, ')
          ..write('sessionDate: $sessionDate, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('status: $status, ')
          ..write('notes: $notes, ')
          ..write('interventions: $interventions, ')
          ..write('recommendations: $recommendations, ')
          ..write('requiresFollowUp: $requiresFollowUp, ')
          ..write('followUpDate: $followUpDate, ')
          ..write('sessionNumber: $sessionNumber, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CumulativeRecordsTableTable extends CumulativeRecordsTable
    with TableInfo<$CumulativeRecordsTableTable, CumulativeRecordsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CumulativeRecordsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _studentIdMeta = const VerificationMeta(
    'studentId',
  );
  @override
  late final GeneratedColumn<String> studentId = GeneratedColumn<String>(
    'student_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'UNIQUE REFERENCES students (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _submittedAtMeta = const VerificationMeta(
    'submittedAt',
  );
  @override
  late final GeneratedColumn<DateTime> submittedAt = GeneratedColumn<DateTime>(
    'submitted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _submittedToMeta = const VerificationMeta(
    'submittedTo',
  );
  @override
  late final GeneratedColumn<String> submittedTo = GeneratedColumn<String>(
    'submitted_to',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isCompleteMeta = const VerificationMeta(
    'isComplete',
  );
  @override
  late final GeneratedColumn<bool> isComplete = GeneratedColumn<bool>(
    'is_complete',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_complete" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _missingFieldsMeta = const VerificationMeta(
    'missingFields',
  );
  @override
  late final GeneratedColumn<String> missingFields = GeneratedColumn<String>(
    'missing_fields',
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
    studentId,
    submittedAt,
    submittedTo,
    isComplete,
    missingFields,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cumulative_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<CumulativeRecordsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('student_id')) {
      context.handle(
        _studentIdMeta,
        studentId.isAcceptableOrUnknown(data['student_id']!, _studentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_studentIdMeta);
    }
    if (data.containsKey('submitted_at')) {
      context.handle(
        _submittedAtMeta,
        submittedAt.isAcceptableOrUnknown(
          data['submitted_at']!,
          _submittedAtMeta,
        ),
      );
    }
    if (data.containsKey('submitted_to')) {
      context.handle(
        _submittedToMeta,
        submittedTo.isAcceptableOrUnknown(
          data['submitted_to']!,
          _submittedToMeta,
        ),
      );
    }
    if (data.containsKey('is_complete')) {
      context.handle(
        _isCompleteMeta,
        isComplete.isAcceptableOrUnknown(data['is_complete']!, _isCompleteMeta),
      );
    }
    if (data.containsKey('missing_fields')) {
      context.handle(
        _missingFieldsMeta,
        missingFields.isAcceptableOrUnknown(
          data['missing_fields']!,
          _missingFieldsMeta,
        ),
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
  CumulativeRecordsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CumulativeRecordsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      studentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}student_id'],
      )!,
      submittedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}submitted_at'],
      ),
      submittedTo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}submitted_to'],
      ),
      isComplete: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_complete'],
      )!,
      missingFields: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}missing_fields'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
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
  $CumulativeRecordsTableTable createAlias(String alias) {
    return $CumulativeRecordsTableTable(attachedDatabase, alias);
  }
}

class CumulativeRecordsTableData extends DataClass
    implements Insertable<CumulativeRecordsTableData> {
  final String id;
  final String studentId;
  final DateTime? submittedAt;
  final String? submittedTo;
  final bool isComplete;
  final String? missingFields;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const CumulativeRecordsTableData({
    required this.id,
    required this.studentId,
    this.submittedAt,
    this.submittedTo,
    required this.isComplete,
    this.missingFields,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['student_id'] = Variable<String>(studentId);
    if (!nullToAbsent || submittedAt != null) {
      map['submitted_at'] = Variable<DateTime>(submittedAt);
    }
    if (!nullToAbsent || submittedTo != null) {
      map['submitted_to'] = Variable<String>(submittedTo);
    }
    map['is_complete'] = Variable<bool>(isComplete);
    if (!nullToAbsent || missingFields != null) {
      map['missing_fields'] = Variable<String>(missingFields);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CumulativeRecordsTableCompanion toCompanion(bool nullToAbsent) {
    return CumulativeRecordsTableCompanion(
      id: Value(id),
      studentId: Value(studentId),
      submittedAt: submittedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(submittedAt),
      submittedTo: submittedTo == null && nullToAbsent
          ? const Value.absent()
          : Value(submittedTo),
      isComplete: Value(isComplete),
      missingFields: missingFields == null && nullToAbsent
          ? const Value.absent()
          : Value(missingFields),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory CumulativeRecordsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CumulativeRecordsTableData(
      id: serializer.fromJson<String>(json['id']),
      studentId: serializer.fromJson<String>(json['studentId']),
      submittedAt: serializer.fromJson<DateTime?>(json['submittedAt']),
      submittedTo: serializer.fromJson<String?>(json['submittedTo']),
      isComplete: serializer.fromJson<bool>(json['isComplete']),
      missingFields: serializer.fromJson<String?>(json['missingFields']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'studentId': serializer.toJson<String>(studentId),
      'submittedAt': serializer.toJson<DateTime?>(submittedAt),
      'submittedTo': serializer.toJson<String?>(submittedTo),
      'isComplete': serializer.toJson<bool>(isComplete),
      'missingFields': serializer.toJson<String?>(missingFields),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  CumulativeRecordsTableData copyWith({
    String? id,
    String? studentId,
    Value<DateTime?> submittedAt = const Value.absent(),
    Value<String?> submittedTo = const Value.absent(),
    bool? isComplete,
    Value<String?> missingFields = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => CumulativeRecordsTableData(
    id: id ?? this.id,
    studentId: studentId ?? this.studentId,
    submittedAt: submittedAt.present ? submittedAt.value : this.submittedAt,
    submittedTo: submittedTo.present ? submittedTo.value : this.submittedTo,
    isComplete: isComplete ?? this.isComplete,
    missingFields: missingFields.present
        ? missingFields.value
        : this.missingFields,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  CumulativeRecordsTableData copyWithCompanion(
    CumulativeRecordsTableCompanion data,
  ) {
    return CumulativeRecordsTableData(
      id: data.id.present ? data.id.value : this.id,
      studentId: data.studentId.present ? data.studentId.value : this.studentId,
      submittedAt: data.submittedAt.present
          ? data.submittedAt.value
          : this.submittedAt,
      submittedTo: data.submittedTo.present
          ? data.submittedTo.value
          : this.submittedTo,
      isComplete: data.isComplete.present
          ? data.isComplete.value
          : this.isComplete,
      missingFields: data.missingFields.present
          ? data.missingFields.value
          : this.missingFields,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CumulativeRecordsTableData(')
          ..write('id: $id, ')
          ..write('studentId: $studentId, ')
          ..write('submittedAt: $submittedAt, ')
          ..write('submittedTo: $submittedTo, ')
          ..write('isComplete: $isComplete, ')
          ..write('missingFields: $missingFields, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    studentId,
    submittedAt,
    submittedTo,
    isComplete,
    missingFields,
    notes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CumulativeRecordsTableData &&
          other.id == this.id &&
          other.studentId == this.studentId &&
          other.submittedAt == this.submittedAt &&
          other.submittedTo == this.submittedTo &&
          other.isComplete == this.isComplete &&
          other.missingFields == this.missingFields &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class CumulativeRecordsTableCompanion
    extends UpdateCompanion<CumulativeRecordsTableData> {
  final Value<String> id;
  final Value<String> studentId;
  final Value<DateTime?> submittedAt;
  final Value<String?> submittedTo;
  final Value<bool> isComplete;
  final Value<String?> missingFields;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const CumulativeRecordsTableCompanion({
    this.id = const Value.absent(),
    this.studentId = const Value.absent(),
    this.submittedAt = const Value.absent(),
    this.submittedTo = const Value.absent(),
    this.isComplete = const Value.absent(),
    this.missingFields = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CumulativeRecordsTableCompanion.insert({
    required String id,
    required String studentId,
    this.submittedAt = const Value.absent(),
    this.submittedTo = const Value.absent(),
    this.isComplete = const Value.absent(),
    this.missingFields = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       studentId = Value(studentId);
  static Insertable<CumulativeRecordsTableData> custom({
    Expression<String>? id,
    Expression<String>? studentId,
    Expression<DateTime>? submittedAt,
    Expression<String>? submittedTo,
    Expression<bool>? isComplete,
    Expression<String>? missingFields,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (studentId != null) 'student_id': studentId,
      if (submittedAt != null) 'submitted_at': submittedAt,
      if (submittedTo != null) 'submitted_to': submittedTo,
      if (isComplete != null) 'is_complete': isComplete,
      if (missingFields != null) 'missing_fields': missingFields,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CumulativeRecordsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? studentId,
    Value<DateTime?>? submittedAt,
    Value<String?>? submittedTo,
    Value<bool>? isComplete,
    Value<String?>? missingFields,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return CumulativeRecordsTableCompanion(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      submittedAt: submittedAt ?? this.submittedAt,
      submittedTo: submittedTo ?? this.submittedTo,
      isComplete: isComplete ?? this.isComplete,
      missingFields: missingFields ?? this.missingFields,
      notes: notes ?? this.notes,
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
    if (studentId.present) {
      map['student_id'] = Variable<String>(studentId.value);
    }
    if (submittedAt.present) {
      map['submitted_at'] = Variable<DateTime>(submittedAt.value);
    }
    if (submittedTo.present) {
      map['submitted_to'] = Variable<String>(submittedTo.value);
    }
    if (isComplete.present) {
      map['is_complete'] = Variable<bool>(isComplete.value);
    }
    if (missingFields.present) {
      map['missing_fields'] = Variable<String>(missingFields.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CumulativeRecordsTableCompanion(')
          ..write('id: $id, ')
          ..write('studentId: $studentId, ')
          ..write('submittedAt: $submittedAt, ')
          ..write('submittedTo: $submittedTo, ')
          ..write('isComplete: $isComplete, ')
          ..write('missingFields: $missingFields, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AcademicRecordsTableTable extends AcademicRecordsTable
    with TableInfo<$AcademicRecordsTableTable, AcademicRecordsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcademicRecordsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _studentIdMeta = const VerificationMeta(
    'studentId',
  );
  @override
  late final GeneratedColumn<String> studentId = GeneratedColumn<String>(
    'student_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES students (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _schoolYearMeta = const VerificationMeta(
    'schoolYear',
  );
  @override
  late final GeneratedColumn<String> schoolYear = GeneratedColumn<String>(
    'school_year',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _semesterMeta = const VerificationMeta(
    'semester',
  );
  @override
  late final GeneratedColumn<String> semester = GeneratedColumn<String>(
    'semester',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _yearLevelMeta = const VerificationMeta(
    'yearLevel',
  );
  @override
  late final GeneratedColumn<String> yearLevel = GeneratedColumn<String>(
    'year_level',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gwaMeta = const VerificationMeta('gwa');
  @override
  late final GeneratedColumn<double> gwa = GeneratedColumn<double>(
    'gwa',
    aliasedName,
    true,
    type: DriftSqlType.double,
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
    defaultValue: const Constant('regular'),
  );
  static const VerificationMeta _isProbationaryMeta = const VerificationMeta(
    'isProbationary',
  );
  @override
  late final GeneratedColumn<bool> isProbationary = GeneratedColumn<bool>(
    'is_probationary',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_probationary" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _unitsEnrolledMeta = const VerificationMeta(
    'unitsEnrolled',
  );
  @override
  late final GeneratedColumn<int> unitsEnrolled = GeneratedColumn<int>(
    'units_enrolled',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _unitsPassedMeta = const VerificationMeta(
    'unitsPassed',
  );
  @override
  late final GeneratedColumn<int> unitsPassed = GeneratedColumn<int>(
    'units_passed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _remarksMeta = const VerificationMeta(
    'remarks',
  );
  @override
  late final GeneratedColumn<String> remarks = GeneratedColumn<String>(
    'remarks',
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
    studentId,
    schoolYear,
    semester,
    yearLevel,
    gwa,
    status,
    isProbationary,
    unitsEnrolled,
    unitsPassed,
    remarks,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'academic_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<AcademicRecordsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('student_id')) {
      context.handle(
        _studentIdMeta,
        studentId.isAcceptableOrUnknown(data['student_id']!, _studentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_studentIdMeta);
    }
    if (data.containsKey('school_year')) {
      context.handle(
        _schoolYearMeta,
        schoolYear.isAcceptableOrUnknown(data['school_year']!, _schoolYearMeta),
      );
    } else if (isInserting) {
      context.missing(_schoolYearMeta);
    }
    if (data.containsKey('semester')) {
      context.handle(
        _semesterMeta,
        semester.isAcceptableOrUnknown(data['semester']!, _semesterMeta),
      );
    } else if (isInserting) {
      context.missing(_semesterMeta);
    }
    if (data.containsKey('year_level')) {
      context.handle(
        _yearLevelMeta,
        yearLevel.isAcceptableOrUnknown(data['year_level']!, _yearLevelMeta),
      );
    } else if (isInserting) {
      context.missing(_yearLevelMeta);
    }
    if (data.containsKey('gwa')) {
      context.handle(
        _gwaMeta,
        gwa.isAcceptableOrUnknown(data['gwa']!, _gwaMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('is_probationary')) {
      context.handle(
        _isProbationaryMeta,
        isProbationary.isAcceptableOrUnknown(
          data['is_probationary']!,
          _isProbationaryMeta,
        ),
      );
    }
    if (data.containsKey('units_enrolled')) {
      context.handle(
        _unitsEnrolledMeta,
        unitsEnrolled.isAcceptableOrUnknown(
          data['units_enrolled']!,
          _unitsEnrolledMeta,
        ),
      );
    }
    if (data.containsKey('units_passed')) {
      context.handle(
        _unitsPassedMeta,
        unitsPassed.isAcceptableOrUnknown(
          data['units_passed']!,
          _unitsPassedMeta,
        ),
      );
    }
    if (data.containsKey('remarks')) {
      context.handle(
        _remarksMeta,
        remarks.isAcceptableOrUnknown(data['remarks']!, _remarksMeta),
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
  AcademicRecordsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcademicRecordsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      studentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}student_id'],
      )!,
      schoolYear: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}school_year'],
      )!,
      semester: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}semester'],
      )!,
      yearLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}year_level'],
      )!,
      gwa: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}gwa'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      isProbationary: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_probationary'],
      )!,
      unitsEnrolled: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}units_enrolled'],
      )!,
      unitsPassed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}units_passed'],
      )!,
      remarks: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remarks'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $AcademicRecordsTableTable createAlias(String alias) {
    return $AcademicRecordsTableTable(attachedDatabase, alias);
  }
}

class AcademicRecordsTableData extends DataClass
    implements Insertable<AcademicRecordsTableData> {
  final String id;
  final String studentId;
  final String schoolYear;
  final String semester;
  final String yearLevel;
  final double? gwa;
  final String status;
  final bool isProbationary;
  final int unitsEnrolled;
  final int unitsPassed;
  final String? remarks;
  final DateTime createdAt;
  const AcademicRecordsTableData({
    required this.id,
    required this.studentId,
    required this.schoolYear,
    required this.semester,
    required this.yearLevel,
    this.gwa,
    required this.status,
    required this.isProbationary,
    required this.unitsEnrolled,
    required this.unitsPassed,
    this.remarks,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['student_id'] = Variable<String>(studentId);
    map['school_year'] = Variable<String>(schoolYear);
    map['semester'] = Variable<String>(semester);
    map['year_level'] = Variable<String>(yearLevel);
    if (!nullToAbsent || gwa != null) {
      map['gwa'] = Variable<double>(gwa);
    }
    map['status'] = Variable<String>(status);
    map['is_probationary'] = Variable<bool>(isProbationary);
    map['units_enrolled'] = Variable<int>(unitsEnrolled);
    map['units_passed'] = Variable<int>(unitsPassed);
    if (!nullToAbsent || remarks != null) {
      map['remarks'] = Variable<String>(remarks);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  AcademicRecordsTableCompanion toCompanion(bool nullToAbsent) {
    return AcademicRecordsTableCompanion(
      id: Value(id),
      studentId: Value(studentId),
      schoolYear: Value(schoolYear),
      semester: Value(semester),
      yearLevel: Value(yearLevel),
      gwa: gwa == null && nullToAbsent ? const Value.absent() : Value(gwa),
      status: Value(status),
      isProbationary: Value(isProbationary),
      unitsEnrolled: Value(unitsEnrolled),
      unitsPassed: Value(unitsPassed),
      remarks: remarks == null && nullToAbsent
          ? const Value.absent()
          : Value(remarks),
      createdAt: Value(createdAt),
    );
  }

  factory AcademicRecordsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcademicRecordsTableData(
      id: serializer.fromJson<String>(json['id']),
      studentId: serializer.fromJson<String>(json['studentId']),
      schoolYear: serializer.fromJson<String>(json['schoolYear']),
      semester: serializer.fromJson<String>(json['semester']),
      yearLevel: serializer.fromJson<String>(json['yearLevel']),
      gwa: serializer.fromJson<double?>(json['gwa']),
      status: serializer.fromJson<String>(json['status']),
      isProbationary: serializer.fromJson<bool>(json['isProbationary']),
      unitsEnrolled: serializer.fromJson<int>(json['unitsEnrolled']),
      unitsPassed: serializer.fromJson<int>(json['unitsPassed']),
      remarks: serializer.fromJson<String?>(json['remarks']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'studentId': serializer.toJson<String>(studentId),
      'schoolYear': serializer.toJson<String>(schoolYear),
      'semester': serializer.toJson<String>(semester),
      'yearLevel': serializer.toJson<String>(yearLevel),
      'gwa': serializer.toJson<double?>(gwa),
      'status': serializer.toJson<String>(status),
      'isProbationary': serializer.toJson<bool>(isProbationary),
      'unitsEnrolled': serializer.toJson<int>(unitsEnrolled),
      'unitsPassed': serializer.toJson<int>(unitsPassed),
      'remarks': serializer.toJson<String?>(remarks),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  AcademicRecordsTableData copyWith({
    String? id,
    String? studentId,
    String? schoolYear,
    String? semester,
    String? yearLevel,
    Value<double?> gwa = const Value.absent(),
    String? status,
    bool? isProbationary,
    int? unitsEnrolled,
    int? unitsPassed,
    Value<String?> remarks = const Value.absent(),
    DateTime? createdAt,
  }) => AcademicRecordsTableData(
    id: id ?? this.id,
    studentId: studentId ?? this.studentId,
    schoolYear: schoolYear ?? this.schoolYear,
    semester: semester ?? this.semester,
    yearLevel: yearLevel ?? this.yearLevel,
    gwa: gwa.present ? gwa.value : this.gwa,
    status: status ?? this.status,
    isProbationary: isProbationary ?? this.isProbationary,
    unitsEnrolled: unitsEnrolled ?? this.unitsEnrolled,
    unitsPassed: unitsPassed ?? this.unitsPassed,
    remarks: remarks.present ? remarks.value : this.remarks,
    createdAt: createdAt ?? this.createdAt,
  );
  AcademicRecordsTableData copyWithCompanion(
    AcademicRecordsTableCompanion data,
  ) {
    return AcademicRecordsTableData(
      id: data.id.present ? data.id.value : this.id,
      studentId: data.studentId.present ? data.studentId.value : this.studentId,
      schoolYear: data.schoolYear.present
          ? data.schoolYear.value
          : this.schoolYear,
      semester: data.semester.present ? data.semester.value : this.semester,
      yearLevel: data.yearLevel.present ? data.yearLevel.value : this.yearLevel,
      gwa: data.gwa.present ? data.gwa.value : this.gwa,
      status: data.status.present ? data.status.value : this.status,
      isProbationary: data.isProbationary.present
          ? data.isProbationary.value
          : this.isProbationary,
      unitsEnrolled: data.unitsEnrolled.present
          ? data.unitsEnrolled.value
          : this.unitsEnrolled,
      unitsPassed: data.unitsPassed.present
          ? data.unitsPassed.value
          : this.unitsPassed,
      remarks: data.remarks.present ? data.remarks.value : this.remarks,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AcademicRecordsTableData(')
          ..write('id: $id, ')
          ..write('studentId: $studentId, ')
          ..write('schoolYear: $schoolYear, ')
          ..write('semester: $semester, ')
          ..write('yearLevel: $yearLevel, ')
          ..write('gwa: $gwa, ')
          ..write('status: $status, ')
          ..write('isProbationary: $isProbationary, ')
          ..write('unitsEnrolled: $unitsEnrolled, ')
          ..write('unitsPassed: $unitsPassed, ')
          ..write('remarks: $remarks, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    studentId,
    schoolYear,
    semester,
    yearLevel,
    gwa,
    status,
    isProbationary,
    unitsEnrolled,
    unitsPassed,
    remarks,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcademicRecordsTableData &&
          other.id == this.id &&
          other.studentId == this.studentId &&
          other.schoolYear == this.schoolYear &&
          other.semester == this.semester &&
          other.yearLevel == this.yearLevel &&
          other.gwa == this.gwa &&
          other.status == this.status &&
          other.isProbationary == this.isProbationary &&
          other.unitsEnrolled == this.unitsEnrolled &&
          other.unitsPassed == this.unitsPassed &&
          other.remarks == this.remarks &&
          other.createdAt == this.createdAt);
}

class AcademicRecordsTableCompanion
    extends UpdateCompanion<AcademicRecordsTableData> {
  final Value<String> id;
  final Value<String> studentId;
  final Value<String> schoolYear;
  final Value<String> semester;
  final Value<String> yearLevel;
  final Value<double?> gwa;
  final Value<String> status;
  final Value<bool> isProbationary;
  final Value<int> unitsEnrolled;
  final Value<int> unitsPassed;
  final Value<String?> remarks;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const AcademicRecordsTableCompanion({
    this.id = const Value.absent(),
    this.studentId = const Value.absent(),
    this.schoolYear = const Value.absent(),
    this.semester = const Value.absent(),
    this.yearLevel = const Value.absent(),
    this.gwa = const Value.absent(),
    this.status = const Value.absent(),
    this.isProbationary = const Value.absent(),
    this.unitsEnrolled = const Value.absent(),
    this.unitsPassed = const Value.absent(),
    this.remarks = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcademicRecordsTableCompanion.insert({
    required String id,
    required String studentId,
    required String schoolYear,
    required String semester,
    required String yearLevel,
    this.gwa = const Value.absent(),
    this.status = const Value.absent(),
    this.isProbationary = const Value.absent(),
    this.unitsEnrolled = const Value.absent(),
    this.unitsPassed = const Value.absent(),
    this.remarks = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       studentId = Value(studentId),
       schoolYear = Value(schoolYear),
       semester = Value(semester),
       yearLevel = Value(yearLevel);
  static Insertable<AcademicRecordsTableData> custom({
    Expression<String>? id,
    Expression<String>? studentId,
    Expression<String>? schoolYear,
    Expression<String>? semester,
    Expression<String>? yearLevel,
    Expression<double>? gwa,
    Expression<String>? status,
    Expression<bool>? isProbationary,
    Expression<int>? unitsEnrolled,
    Expression<int>? unitsPassed,
    Expression<String>? remarks,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (studentId != null) 'student_id': studentId,
      if (schoolYear != null) 'school_year': schoolYear,
      if (semester != null) 'semester': semester,
      if (yearLevel != null) 'year_level': yearLevel,
      if (gwa != null) 'gwa': gwa,
      if (status != null) 'status': status,
      if (isProbationary != null) 'is_probationary': isProbationary,
      if (unitsEnrolled != null) 'units_enrolled': unitsEnrolled,
      if (unitsPassed != null) 'units_passed': unitsPassed,
      if (remarks != null) 'remarks': remarks,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcademicRecordsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? studentId,
    Value<String>? schoolYear,
    Value<String>? semester,
    Value<String>? yearLevel,
    Value<double?>? gwa,
    Value<String>? status,
    Value<bool>? isProbationary,
    Value<int>? unitsEnrolled,
    Value<int>? unitsPassed,
    Value<String?>? remarks,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return AcademicRecordsTableCompanion(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      schoolYear: schoolYear ?? this.schoolYear,
      semester: semester ?? this.semester,
      yearLevel: yearLevel ?? this.yearLevel,
      gwa: gwa ?? this.gwa,
      status: status ?? this.status,
      isProbationary: isProbationary ?? this.isProbationary,
      unitsEnrolled: unitsEnrolled ?? this.unitsEnrolled,
      unitsPassed: unitsPassed ?? this.unitsPassed,
      remarks: remarks ?? this.remarks,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (studentId.present) {
      map['student_id'] = Variable<String>(studentId.value);
    }
    if (schoolYear.present) {
      map['school_year'] = Variable<String>(schoolYear.value);
    }
    if (semester.present) {
      map['semester'] = Variable<String>(semester.value);
    }
    if (yearLevel.present) {
      map['year_level'] = Variable<String>(yearLevel.value);
    }
    if (gwa.present) {
      map['gwa'] = Variable<double>(gwa.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (isProbationary.present) {
      map['is_probationary'] = Variable<bool>(isProbationary.value);
    }
    if (unitsEnrolled.present) {
      map['units_enrolled'] = Variable<int>(unitsEnrolled.value);
    }
    if (unitsPassed.present) {
      map['units_passed'] = Variable<int>(unitsPassed.value);
    }
    if (remarks.present) {
      map['remarks'] = Variable<String>(remarks.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcademicRecordsTableCompanion(')
          ..write('id: $id, ')
          ..write('studentId: $studentId, ')
          ..write('schoolYear: $schoolYear, ')
          ..write('semester: $semester, ')
          ..write('yearLevel: $yearLevel, ')
          ..write('gwa: $gwa, ')
          ..write('status: $status, ')
          ..write('isProbationary: $isProbationary, ')
          ..write('unitsEnrolled: $unitsEnrolled, ')
          ..write('unitsPassed: $unitsPassed, ')
          ..write('remarks: $remarks, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BackupSettingsTableTable extends BackupSettingsTable
    with TableInfo<$BackupSettingsTableTable, BackupSettingsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BackupSettingsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scheduleMeta = const VerificationMeta(
    'schedule',
  );
  @override
  late final GeneratedColumn<String> schedule = GeneratedColumn<String>(
    'schedule',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _backupTimeMeta = const VerificationMeta(
    'backupTime',
  );
  @override
  late final GeneratedColumn<String> backupTime = GeneratedColumn<String>(
    'backup_time',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('02:00'),
  );
  static const VerificationMeta _retentionDaysMeta = const VerificationMeta(
    'retentionDays',
  );
  @override
  late final GeneratedColumn<int> retentionDays = GeneratedColumn<int>(
    'retention_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(30),
  );
  static const VerificationMeta _backupPathMeta = const VerificationMeta(
    'backupPath',
  );
  @override
  late final GeneratedColumn<String> backupPath = GeneratedColumn<String>(
    'backup_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastBackupAtMeta = const VerificationMeta(
    'lastBackupAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastBackupAt = GeneratedColumn<DateTime>(
    'last_backup_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastBackupFileMeta = const VerificationMeta(
    'lastBackupFile',
  );
  @override
  late final GeneratedColumn<String> lastBackupFile = GeneratedColumn<String>(
    'last_backup_file',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastBackupSuccessMeta = const VerificationMeta(
    'lastBackupSuccess',
  );
  @override
  late final GeneratedColumn<bool> lastBackupSuccess = GeneratedColumn<bool>(
    'last_backup_success',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("last_backup_success" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _lastBackupErrorMeta = const VerificationMeta(
    'lastBackupError',
  );
  @override
  late final GeneratedColumn<String> lastBackupError = GeneratedColumn<String>(
    'last_backup_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    schedule,
    backupTime,
    retentionDays,
    backupPath,
    lastBackupAt,
    lastBackupFile,
    lastBackupSuccess,
    lastBackupError,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'backup_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<BackupSettingsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('schedule')) {
      context.handle(
        _scheduleMeta,
        schedule.isAcceptableOrUnknown(data['schedule']!, _scheduleMeta),
      );
    } else if (isInserting) {
      context.missing(_scheduleMeta);
    }
    if (data.containsKey('backup_time')) {
      context.handle(
        _backupTimeMeta,
        backupTime.isAcceptableOrUnknown(data['backup_time']!, _backupTimeMeta),
      );
    }
    if (data.containsKey('retention_days')) {
      context.handle(
        _retentionDaysMeta,
        retentionDays.isAcceptableOrUnknown(
          data['retention_days']!,
          _retentionDaysMeta,
        ),
      );
    }
    if (data.containsKey('backup_path')) {
      context.handle(
        _backupPathMeta,
        backupPath.isAcceptableOrUnknown(data['backup_path']!, _backupPathMeta),
      );
    }
    if (data.containsKey('last_backup_at')) {
      context.handle(
        _lastBackupAtMeta,
        lastBackupAt.isAcceptableOrUnknown(
          data['last_backup_at']!,
          _lastBackupAtMeta,
        ),
      );
    }
    if (data.containsKey('last_backup_file')) {
      context.handle(
        _lastBackupFileMeta,
        lastBackupFile.isAcceptableOrUnknown(
          data['last_backup_file']!,
          _lastBackupFileMeta,
        ),
      );
    }
    if (data.containsKey('last_backup_success')) {
      context.handle(
        _lastBackupSuccessMeta,
        lastBackupSuccess.isAcceptableOrUnknown(
          data['last_backup_success']!,
          _lastBackupSuccessMeta,
        ),
      );
    }
    if (data.containsKey('last_backup_error')) {
      context.handle(
        _lastBackupErrorMeta,
        lastBackupError.isAcceptableOrUnknown(
          data['last_backup_error']!,
          _lastBackupErrorMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BackupSettingsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BackupSettingsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      schedule: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}schedule'],
      )!,
      backupTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}backup_time'],
      )!,
      retentionDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}retention_days'],
      )!,
      backupPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}backup_path'],
      ),
      lastBackupAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_backup_at'],
      ),
      lastBackupFile: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_backup_file'],
      ),
      lastBackupSuccess: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}last_backup_success'],
      )!,
      lastBackupError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_backup_error'],
      ),
    );
  }

  @override
  $BackupSettingsTableTable createAlias(String alias) {
    return $BackupSettingsTableTable(attachedDatabase, alias);
  }
}

class BackupSettingsTableData extends DataClass
    implements Insertable<BackupSettingsTableData> {
  final String id;
  final String schedule;
  final String backupTime;
  final int retentionDays;
  final String? backupPath;
  final DateTime? lastBackupAt;
  final String? lastBackupFile;
  final bool lastBackupSuccess;
  final String? lastBackupError;
  const BackupSettingsTableData({
    required this.id,
    required this.schedule,
    required this.backupTime,
    required this.retentionDays,
    this.backupPath,
    this.lastBackupAt,
    this.lastBackupFile,
    required this.lastBackupSuccess,
    this.lastBackupError,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['schedule'] = Variable<String>(schedule);
    map['backup_time'] = Variable<String>(backupTime);
    map['retention_days'] = Variable<int>(retentionDays);
    if (!nullToAbsent || backupPath != null) {
      map['backup_path'] = Variable<String>(backupPath);
    }
    if (!nullToAbsent || lastBackupAt != null) {
      map['last_backup_at'] = Variable<DateTime>(lastBackupAt);
    }
    if (!nullToAbsent || lastBackupFile != null) {
      map['last_backup_file'] = Variable<String>(lastBackupFile);
    }
    map['last_backup_success'] = Variable<bool>(lastBackupSuccess);
    if (!nullToAbsent || lastBackupError != null) {
      map['last_backup_error'] = Variable<String>(lastBackupError);
    }
    return map;
  }

  BackupSettingsTableCompanion toCompanion(bool nullToAbsent) {
    return BackupSettingsTableCompanion(
      id: Value(id),
      schedule: Value(schedule),
      backupTime: Value(backupTime),
      retentionDays: Value(retentionDays),
      backupPath: backupPath == null && nullToAbsent
          ? const Value.absent()
          : Value(backupPath),
      lastBackupAt: lastBackupAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastBackupAt),
      lastBackupFile: lastBackupFile == null && nullToAbsent
          ? const Value.absent()
          : Value(lastBackupFile),
      lastBackupSuccess: Value(lastBackupSuccess),
      lastBackupError: lastBackupError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastBackupError),
    );
  }

  factory BackupSettingsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BackupSettingsTableData(
      id: serializer.fromJson<String>(json['id']),
      schedule: serializer.fromJson<String>(json['schedule']),
      backupTime: serializer.fromJson<String>(json['backupTime']),
      retentionDays: serializer.fromJson<int>(json['retentionDays']),
      backupPath: serializer.fromJson<String?>(json['backupPath']),
      lastBackupAt: serializer.fromJson<DateTime?>(json['lastBackupAt']),
      lastBackupFile: serializer.fromJson<String?>(json['lastBackupFile']),
      lastBackupSuccess: serializer.fromJson<bool>(json['lastBackupSuccess']),
      lastBackupError: serializer.fromJson<String?>(json['lastBackupError']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'schedule': serializer.toJson<String>(schedule),
      'backupTime': serializer.toJson<String>(backupTime),
      'retentionDays': serializer.toJson<int>(retentionDays),
      'backupPath': serializer.toJson<String?>(backupPath),
      'lastBackupAt': serializer.toJson<DateTime?>(lastBackupAt),
      'lastBackupFile': serializer.toJson<String?>(lastBackupFile),
      'lastBackupSuccess': serializer.toJson<bool>(lastBackupSuccess),
      'lastBackupError': serializer.toJson<String?>(lastBackupError),
    };
  }

  BackupSettingsTableData copyWith({
    String? id,
    String? schedule,
    String? backupTime,
    int? retentionDays,
    Value<String?> backupPath = const Value.absent(),
    Value<DateTime?> lastBackupAt = const Value.absent(),
    Value<String?> lastBackupFile = const Value.absent(),
    bool? lastBackupSuccess,
    Value<String?> lastBackupError = const Value.absent(),
  }) => BackupSettingsTableData(
    id: id ?? this.id,
    schedule: schedule ?? this.schedule,
    backupTime: backupTime ?? this.backupTime,
    retentionDays: retentionDays ?? this.retentionDays,
    backupPath: backupPath.present ? backupPath.value : this.backupPath,
    lastBackupAt: lastBackupAt.present ? lastBackupAt.value : this.lastBackupAt,
    lastBackupFile: lastBackupFile.present
        ? lastBackupFile.value
        : this.lastBackupFile,
    lastBackupSuccess: lastBackupSuccess ?? this.lastBackupSuccess,
    lastBackupError: lastBackupError.present
        ? lastBackupError.value
        : this.lastBackupError,
  );
  BackupSettingsTableData copyWithCompanion(BackupSettingsTableCompanion data) {
    return BackupSettingsTableData(
      id: data.id.present ? data.id.value : this.id,
      schedule: data.schedule.present ? data.schedule.value : this.schedule,
      backupTime: data.backupTime.present
          ? data.backupTime.value
          : this.backupTime,
      retentionDays: data.retentionDays.present
          ? data.retentionDays.value
          : this.retentionDays,
      backupPath: data.backupPath.present
          ? data.backupPath.value
          : this.backupPath,
      lastBackupAt: data.lastBackupAt.present
          ? data.lastBackupAt.value
          : this.lastBackupAt,
      lastBackupFile: data.lastBackupFile.present
          ? data.lastBackupFile.value
          : this.lastBackupFile,
      lastBackupSuccess: data.lastBackupSuccess.present
          ? data.lastBackupSuccess.value
          : this.lastBackupSuccess,
      lastBackupError: data.lastBackupError.present
          ? data.lastBackupError.value
          : this.lastBackupError,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BackupSettingsTableData(')
          ..write('id: $id, ')
          ..write('schedule: $schedule, ')
          ..write('backupTime: $backupTime, ')
          ..write('retentionDays: $retentionDays, ')
          ..write('backupPath: $backupPath, ')
          ..write('lastBackupAt: $lastBackupAt, ')
          ..write('lastBackupFile: $lastBackupFile, ')
          ..write('lastBackupSuccess: $lastBackupSuccess, ')
          ..write('lastBackupError: $lastBackupError')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    schedule,
    backupTime,
    retentionDays,
    backupPath,
    lastBackupAt,
    lastBackupFile,
    lastBackupSuccess,
    lastBackupError,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BackupSettingsTableData &&
          other.id == this.id &&
          other.schedule == this.schedule &&
          other.backupTime == this.backupTime &&
          other.retentionDays == this.retentionDays &&
          other.backupPath == this.backupPath &&
          other.lastBackupAt == this.lastBackupAt &&
          other.lastBackupFile == this.lastBackupFile &&
          other.lastBackupSuccess == this.lastBackupSuccess &&
          other.lastBackupError == this.lastBackupError);
}

class BackupSettingsTableCompanion
    extends UpdateCompanion<BackupSettingsTableData> {
  final Value<String> id;
  final Value<String> schedule;
  final Value<String> backupTime;
  final Value<int> retentionDays;
  final Value<String?> backupPath;
  final Value<DateTime?> lastBackupAt;
  final Value<String?> lastBackupFile;
  final Value<bool> lastBackupSuccess;
  final Value<String?> lastBackupError;
  final Value<int> rowid;
  const BackupSettingsTableCompanion({
    this.id = const Value.absent(),
    this.schedule = const Value.absent(),
    this.backupTime = const Value.absent(),
    this.retentionDays = const Value.absent(),
    this.backupPath = const Value.absent(),
    this.lastBackupAt = const Value.absent(),
    this.lastBackupFile = const Value.absent(),
    this.lastBackupSuccess = const Value.absent(),
    this.lastBackupError = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BackupSettingsTableCompanion.insert({
    required String id,
    required String schedule,
    this.backupTime = const Value.absent(),
    this.retentionDays = const Value.absent(),
    this.backupPath = const Value.absent(),
    this.lastBackupAt = const Value.absent(),
    this.lastBackupFile = const Value.absent(),
    this.lastBackupSuccess = const Value.absent(),
    this.lastBackupError = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       schedule = Value(schedule);
  static Insertable<BackupSettingsTableData> custom({
    Expression<String>? id,
    Expression<String>? schedule,
    Expression<String>? backupTime,
    Expression<int>? retentionDays,
    Expression<String>? backupPath,
    Expression<DateTime>? lastBackupAt,
    Expression<String>? lastBackupFile,
    Expression<bool>? lastBackupSuccess,
    Expression<String>? lastBackupError,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (schedule != null) 'schedule': schedule,
      if (backupTime != null) 'backup_time': backupTime,
      if (retentionDays != null) 'retention_days': retentionDays,
      if (backupPath != null) 'backup_path': backupPath,
      if (lastBackupAt != null) 'last_backup_at': lastBackupAt,
      if (lastBackupFile != null) 'last_backup_file': lastBackupFile,
      if (lastBackupSuccess != null) 'last_backup_success': lastBackupSuccess,
      if (lastBackupError != null) 'last_backup_error': lastBackupError,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BackupSettingsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? schedule,
    Value<String>? backupTime,
    Value<int>? retentionDays,
    Value<String?>? backupPath,
    Value<DateTime?>? lastBackupAt,
    Value<String?>? lastBackupFile,
    Value<bool>? lastBackupSuccess,
    Value<String?>? lastBackupError,
    Value<int>? rowid,
  }) {
    return BackupSettingsTableCompanion(
      id: id ?? this.id,
      schedule: schedule ?? this.schedule,
      backupTime: backupTime ?? this.backupTime,
      retentionDays: retentionDays ?? this.retentionDays,
      backupPath: backupPath ?? this.backupPath,
      lastBackupAt: lastBackupAt ?? this.lastBackupAt,
      lastBackupFile: lastBackupFile ?? this.lastBackupFile,
      lastBackupSuccess: lastBackupSuccess ?? this.lastBackupSuccess,
      lastBackupError: lastBackupError ?? this.lastBackupError,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (schedule.present) {
      map['schedule'] = Variable<String>(schedule.value);
    }
    if (backupTime.present) {
      map['backup_time'] = Variable<String>(backupTime.value);
    }
    if (retentionDays.present) {
      map['retention_days'] = Variable<int>(retentionDays.value);
    }
    if (backupPath.present) {
      map['backup_path'] = Variable<String>(backupPath.value);
    }
    if (lastBackupAt.present) {
      map['last_backup_at'] = Variable<DateTime>(lastBackupAt.value);
    }
    if (lastBackupFile.present) {
      map['last_backup_file'] = Variable<String>(lastBackupFile.value);
    }
    if (lastBackupSuccess.present) {
      map['last_backup_success'] = Variable<bool>(lastBackupSuccess.value);
    }
    if (lastBackupError.present) {
      map['last_backup_error'] = Variable<String>(lastBackupError.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BackupSettingsTableCompanion(')
          ..write('id: $id, ')
          ..write('schedule: $schedule, ')
          ..write('backupTime: $backupTime, ')
          ..write('retentionDays: $retentionDays, ')
          ..write('backupPath: $backupPath, ')
          ..write('lastBackupAt: $lastBackupAt, ')
          ..write('lastBackupFile: $lastBackupFile, ')
          ..write('lastBackupSuccess: $lastBackupSuccess, ')
          ..write('lastBackupError: $lastBackupError, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AuditLogsTableTable extends AuditLogsTable
    with TableInfo<$AuditLogsTableTable, AuditLogsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AuditLogsTableTable(this.attachedDatabase, [this._alias]);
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
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ipAddressMeta = const VerificationMeta(
    'ipAddress',
  );
  @override
  late final GeneratedColumn<String> ipAddress = GeneratedColumn<String>(
    'ip_address',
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
    userId,
    action,
    entity,
    entityId,
    description,
    ipAddress,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'audit_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<AuditLogsTableData> instance, {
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
    if (data.containsKey('action')) {
      context.handle(
        _actionMeta,
        action.isAcceptableOrUnknown(data['action']!, _actionMeta),
      );
    } else if (isInserting) {
      context.missing(_actionMeta);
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
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('ip_address')) {
      context.handle(
        _ipAddressMeta,
        ipAddress.isAcceptableOrUnknown(data['ip_address']!, _ipAddressMeta),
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
  AuditLogsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AuditLogsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      action: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}action'],
      )!,
      entity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity'],
      )!,
      entityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_id'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      ipAddress: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ip_address'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $AuditLogsTableTable createAlias(String alias) {
    return $AuditLogsTableTable(attachedDatabase, alias);
  }
}

class AuditLogsTableData extends DataClass
    implements Insertable<AuditLogsTableData> {
  final String id;
  final String userId;
  final String action;
  final String entity;
  final String? entityId;
  final String description;
  final String? ipAddress;
  final DateTime createdAt;
  const AuditLogsTableData({
    required this.id,
    required this.userId,
    required this.action,
    required this.entity,
    this.entityId,
    required this.description,
    this.ipAddress,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['action'] = Variable<String>(action);
    map['entity'] = Variable<String>(entity);
    if (!nullToAbsent || entityId != null) {
      map['entity_id'] = Variable<String>(entityId);
    }
    map['description'] = Variable<String>(description);
    if (!nullToAbsent || ipAddress != null) {
      map['ip_address'] = Variable<String>(ipAddress);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  AuditLogsTableCompanion toCompanion(bool nullToAbsent) {
    return AuditLogsTableCompanion(
      id: Value(id),
      userId: Value(userId),
      action: Value(action),
      entity: Value(entity),
      entityId: entityId == null && nullToAbsent
          ? const Value.absent()
          : Value(entityId),
      description: Value(description),
      ipAddress: ipAddress == null && nullToAbsent
          ? const Value.absent()
          : Value(ipAddress),
      createdAt: Value(createdAt),
    );
  }

  factory AuditLogsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AuditLogsTableData(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      action: serializer.fromJson<String>(json['action']),
      entity: serializer.fromJson<String>(json['entity']),
      entityId: serializer.fromJson<String?>(json['entityId']),
      description: serializer.fromJson<String>(json['description']),
      ipAddress: serializer.fromJson<String?>(json['ipAddress']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'action': serializer.toJson<String>(action),
      'entity': serializer.toJson<String>(entity),
      'entityId': serializer.toJson<String?>(entityId),
      'description': serializer.toJson<String>(description),
      'ipAddress': serializer.toJson<String?>(ipAddress),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  AuditLogsTableData copyWith({
    String? id,
    String? userId,
    String? action,
    String? entity,
    Value<String?> entityId = const Value.absent(),
    String? description,
    Value<String?> ipAddress = const Value.absent(),
    DateTime? createdAt,
  }) => AuditLogsTableData(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    action: action ?? this.action,
    entity: entity ?? this.entity,
    entityId: entityId.present ? entityId.value : this.entityId,
    description: description ?? this.description,
    ipAddress: ipAddress.present ? ipAddress.value : this.ipAddress,
    createdAt: createdAt ?? this.createdAt,
  );
  AuditLogsTableData copyWithCompanion(AuditLogsTableCompanion data) {
    return AuditLogsTableData(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      action: data.action.present ? data.action.value : this.action,
      entity: data.entity.present ? data.entity.value : this.entity,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      description: data.description.present
          ? data.description.value
          : this.description,
      ipAddress: data.ipAddress.present ? data.ipAddress.value : this.ipAddress,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AuditLogsTableData(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('action: $action, ')
          ..write('entity: $entity, ')
          ..write('entityId: $entityId, ')
          ..write('description: $description, ')
          ..write('ipAddress: $ipAddress, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    action,
    entity,
    entityId,
    description,
    ipAddress,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuditLogsTableData &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.action == this.action &&
          other.entity == this.entity &&
          other.entityId == this.entityId &&
          other.description == this.description &&
          other.ipAddress == this.ipAddress &&
          other.createdAt == this.createdAt);
}

class AuditLogsTableCompanion extends UpdateCompanion<AuditLogsTableData> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> action;
  final Value<String> entity;
  final Value<String?> entityId;
  final Value<String> description;
  final Value<String?> ipAddress;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const AuditLogsTableCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.action = const Value.absent(),
    this.entity = const Value.absent(),
    this.entityId = const Value.absent(),
    this.description = const Value.absent(),
    this.ipAddress = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AuditLogsTableCompanion.insert({
    required String id,
    required String userId,
    required String action,
    required String entity,
    this.entityId = const Value.absent(),
    required String description,
    this.ipAddress = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       action = Value(action),
       entity = Value(entity),
       description = Value(description);
  static Insertable<AuditLogsTableData> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? action,
    Expression<String>? entity,
    Expression<String>? entityId,
    Expression<String>? description,
    Expression<String>? ipAddress,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (action != null) 'action': action,
      if (entity != null) 'entity': entity,
      if (entityId != null) 'entity_id': entityId,
      if (description != null) 'description': description,
      if (ipAddress != null) 'ip_address': ipAddress,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AuditLogsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? action,
    Value<String>? entity,
    Value<String?>? entityId,
    Value<String>? description,
    Value<String?>? ipAddress,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return AuditLogsTableCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      action: action ?? this.action,
      entity: entity ?? this.entity,
      entityId: entityId ?? this.entityId,
      description: description ?? this.description,
      ipAddress: ipAddress ?? this.ipAddress,
      createdAt: createdAt ?? this.createdAt,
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
    if (action.present) {
      map['action'] = Variable<String>(action.value);
    }
    if (entity.present) {
      map['entity'] = Variable<String>(entity.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (ipAddress.present) {
      map['ip_address'] = Variable<String>(ipAddress.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AuditLogsTableCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('action: $action, ')
          ..write('entity: $entity, ')
          ..write('entityId: $entityId, ')
          ..write('description: $description, ')
          ..write('ipAddress: $ipAddress, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MedicalHistoryTableTable extends MedicalHistoryTable
    with TableInfo<$MedicalHistoryTableTable, MedicalHistoryTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MedicalHistoryTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _studentIdMeta = const VerificationMeta(
    'studentId',
  );
  @override
  late final GeneratedColumn<String> studentId = GeneratedColumn<String>(
    'student_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES students (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _illnessesMeta = const VerificationMeta(
    'illnesses',
  );
  @override
  late final GeneratedColumn<String> illnesses = GeneratedColumn<String>(
    'illnesses',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _medicationsMeta = const VerificationMeta(
    'medications',
  );
  @override
  late final GeneratedColumn<String> medications = GeneratedColumn<String>(
    'medications',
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
  static const VerificationMeta _conditionsMeta = const VerificationMeta(
    'conditions',
  );
  @override
  late final GeneratedColumn<String> conditions = GeneratedColumn<String>(
    'conditions',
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
    studentId,
    illnesses,
    medications,
    allergies,
    conditions,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'medical_history';
  @override
  VerificationContext validateIntegrity(
    Insertable<MedicalHistoryTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('student_id')) {
      context.handle(
        _studentIdMeta,
        studentId.isAcceptableOrUnknown(data['student_id']!, _studentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_studentIdMeta);
    }
    if (data.containsKey('illnesses')) {
      context.handle(
        _illnessesMeta,
        illnesses.isAcceptableOrUnknown(data['illnesses']!, _illnessesMeta),
      );
    }
    if (data.containsKey('medications')) {
      context.handle(
        _medicationsMeta,
        medications.isAcceptableOrUnknown(
          data['medications']!,
          _medicationsMeta,
        ),
      );
    }
    if (data.containsKey('allergies')) {
      context.handle(
        _allergiesMeta,
        allergies.isAcceptableOrUnknown(data['allergies']!, _allergiesMeta),
      );
    }
    if (data.containsKey('conditions')) {
      context.handle(
        _conditionsMeta,
        conditions.isAcceptableOrUnknown(data['conditions']!, _conditionsMeta),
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
  MedicalHistoryTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MedicalHistoryTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      studentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}student_id'],
      )!,
      illnesses: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}illnesses'],
      ),
      medications: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medications'],
      ),
      allergies: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}allergies'],
      ),
      conditions: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}conditions'],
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
  $MedicalHistoryTableTable createAlias(String alias) {
    return $MedicalHistoryTableTable(attachedDatabase, alias);
  }
}

class MedicalHistoryTableData extends DataClass
    implements Insertable<MedicalHistoryTableData> {
  final String id;
  final String studentId;
  final String? illnesses;
  final String? medications;
  final String? allergies;
  final String? conditions;
  final DateTime createdAt;
  final DateTime updatedAt;
  const MedicalHistoryTableData({
    required this.id,
    required this.studentId,
    this.illnesses,
    this.medications,
    this.allergies,
    this.conditions,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['student_id'] = Variable<String>(studentId);
    if (!nullToAbsent || illnesses != null) {
      map['illnesses'] = Variable<String>(illnesses);
    }
    if (!nullToAbsent || medications != null) {
      map['medications'] = Variable<String>(medications);
    }
    if (!nullToAbsent || allergies != null) {
      map['allergies'] = Variable<String>(allergies);
    }
    if (!nullToAbsent || conditions != null) {
      map['conditions'] = Variable<String>(conditions);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  MedicalHistoryTableCompanion toCompanion(bool nullToAbsent) {
    return MedicalHistoryTableCompanion(
      id: Value(id),
      studentId: Value(studentId),
      illnesses: illnesses == null && nullToAbsent
          ? const Value.absent()
          : Value(illnesses),
      medications: medications == null && nullToAbsent
          ? const Value.absent()
          : Value(medications),
      allergies: allergies == null && nullToAbsent
          ? const Value.absent()
          : Value(allergies),
      conditions: conditions == null && nullToAbsent
          ? const Value.absent()
          : Value(conditions),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory MedicalHistoryTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MedicalHistoryTableData(
      id: serializer.fromJson<String>(json['id']),
      studentId: serializer.fromJson<String>(json['studentId']),
      illnesses: serializer.fromJson<String?>(json['illnesses']),
      medications: serializer.fromJson<String?>(json['medications']),
      allergies: serializer.fromJson<String?>(json['allergies']),
      conditions: serializer.fromJson<String?>(json['conditions']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'studentId': serializer.toJson<String>(studentId),
      'illnesses': serializer.toJson<String?>(illnesses),
      'medications': serializer.toJson<String?>(medications),
      'allergies': serializer.toJson<String?>(allergies),
      'conditions': serializer.toJson<String?>(conditions),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  MedicalHistoryTableData copyWith({
    String? id,
    String? studentId,
    Value<String?> illnesses = const Value.absent(),
    Value<String?> medications = const Value.absent(),
    Value<String?> allergies = const Value.absent(),
    Value<String?> conditions = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => MedicalHistoryTableData(
    id: id ?? this.id,
    studentId: studentId ?? this.studentId,
    illnesses: illnesses.present ? illnesses.value : this.illnesses,
    medications: medications.present ? medications.value : this.medications,
    allergies: allergies.present ? allergies.value : this.allergies,
    conditions: conditions.present ? conditions.value : this.conditions,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  MedicalHistoryTableData copyWithCompanion(MedicalHistoryTableCompanion data) {
    return MedicalHistoryTableData(
      id: data.id.present ? data.id.value : this.id,
      studentId: data.studentId.present ? data.studentId.value : this.studentId,
      illnesses: data.illnesses.present ? data.illnesses.value : this.illnesses,
      medications: data.medications.present
          ? data.medications.value
          : this.medications,
      allergies: data.allergies.present ? data.allergies.value : this.allergies,
      conditions: data.conditions.present
          ? data.conditions.value
          : this.conditions,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MedicalHistoryTableData(')
          ..write('id: $id, ')
          ..write('studentId: $studentId, ')
          ..write('illnesses: $illnesses, ')
          ..write('medications: $medications, ')
          ..write('allergies: $allergies, ')
          ..write('conditions: $conditions, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    studentId,
    illnesses,
    medications,
    allergies,
    conditions,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MedicalHistoryTableData &&
          other.id == this.id &&
          other.studentId == this.studentId &&
          other.illnesses == this.illnesses &&
          other.medications == this.medications &&
          other.allergies == this.allergies &&
          other.conditions == this.conditions &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class MedicalHistoryTableCompanion
    extends UpdateCompanion<MedicalHistoryTableData> {
  final Value<String> id;
  final Value<String> studentId;
  final Value<String?> illnesses;
  final Value<String?> medications;
  final Value<String?> allergies;
  final Value<String?> conditions;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const MedicalHistoryTableCompanion({
    this.id = const Value.absent(),
    this.studentId = const Value.absent(),
    this.illnesses = const Value.absent(),
    this.medications = const Value.absent(),
    this.allergies = const Value.absent(),
    this.conditions = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MedicalHistoryTableCompanion.insert({
    required String id,
    required String studentId,
    this.illnesses = const Value.absent(),
    this.medications = const Value.absent(),
    this.allergies = const Value.absent(),
    this.conditions = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       studentId = Value(studentId);
  static Insertable<MedicalHistoryTableData> custom({
    Expression<String>? id,
    Expression<String>? studentId,
    Expression<String>? illnesses,
    Expression<String>? medications,
    Expression<String>? allergies,
    Expression<String>? conditions,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (studentId != null) 'student_id': studentId,
      if (illnesses != null) 'illnesses': illnesses,
      if (medications != null) 'medications': medications,
      if (allergies != null) 'allergies': allergies,
      if (conditions != null) 'conditions': conditions,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MedicalHistoryTableCompanion copyWith({
    Value<String>? id,
    Value<String>? studentId,
    Value<String?>? illnesses,
    Value<String?>? medications,
    Value<String?>? allergies,
    Value<String?>? conditions,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return MedicalHistoryTableCompanion(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      illnesses: illnesses ?? this.illnesses,
      medications: medications ?? this.medications,
      allergies: allergies ?? this.allergies,
      conditions: conditions ?? this.conditions,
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
    if (studentId.present) {
      map['student_id'] = Variable<String>(studentId.value);
    }
    if (illnesses.present) {
      map['illnesses'] = Variable<String>(illnesses.value);
    }
    if (medications.present) {
      map['medications'] = Variable<String>(medications.value);
    }
    if (allergies.present) {
      map['allergies'] = Variable<String>(allergies.value);
    }
    if (conditions.present) {
      map['conditions'] = Variable<String>(conditions.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MedicalHistoryTableCompanion(')
          ..write('id: $id, ')
          ..write('studentId: $studentId, ')
          ..write('illnesses: $illnesses, ')
          ..write('medications: $medications, ')
          ..write('allergies: $allergies, ')
          ..write('conditions: $conditions, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UsersTableTable usersTable = $UsersTableTable(this);
  late final $StudentsTableTable studentsTable = $StudentsTableTable(this);
  late final $PsychologicalTestsTableTable psychologicalTestsTable =
      $PsychologicalTestsTableTable(this);
  late final $CounselingSessionsTableTable counselingSessionsTable =
      $CounselingSessionsTableTable(this);
  late final $CumulativeRecordsTableTable cumulativeRecordsTable =
      $CumulativeRecordsTableTable(this);
  late final $AcademicRecordsTableTable academicRecordsTable =
      $AcademicRecordsTableTable(this);
  late final $BackupSettingsTableTable backupSettingsTable =
      $BackupSettingsTableTable(this);
  late final $AuditLogsTableTable auditLogsTable = $AuditLogsTableTable(this);
  late final $MedicalHistoryTableTable medicalHistoryTable =
      $MedicalHistoryTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    usersTable,
    studentsTable,
    psychologicalTestsTable,
    counselingSessionsTable,
    cumulativeRecordsTable,
    academicRecordsTable,
    backupSettingsTable,
    auditLogsTable,
    medicalHistoryTable,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'students',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('psychological_tests', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'students',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('counseling_sessions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'students',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('cumulative_records', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'students',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('academic_records', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'students',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('medical_history', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$UsersTableTableCreateCompanionBuilder =
    UsersTableCompanion Function({
      required String id,
      required String username,
      required String passwordHash,
      Value<String> salt,
      required String role,
      required String fullName,
      Value<String?> email,
      Value<String?> college,
      Value<bool> isActive,
      Value<DateTime?> lastLogin,
      Value<int> loginAttempts,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$UsersTableTableUpdateCompanionBuilder =
    UsersTableCompanion Function({
      Value<String> id,
      Value<String> username,
      Value<String> passwordHash,
      Value<String> salt,
      Value<String> role,
      Value<String> fullName,
      Value<String?> email,
      Value<String?> college,
      Value<bool> isActive,
      Value<DateTime?> lastLogin,
      Value<int> loginAttempts,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$UsersTableTableFilterComposer
    extends Composer<_$AppDatabase, $UsersTableTable> {
  $$UsersTableTableFilterComposer({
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

  ColumnFilters<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get passwordHash => $composableBuilder(
    column: $table.passwordHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get salt => $composableBuilder(
    column: $table.salt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get college => $composableBuilder(
    column: $table.college,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastLogin => $composableBuilder(
    column: $table.lastLogin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get loginAttempts => $composableBuilder(
    column: $table.loginAttempts,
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
}

class $$UsersTableTableOrderingComposer
    extends Composer<_$AppDatabase, $UsersTableTable> {
  $$UsersTableTableOrderingComposer({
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

  ColumnOrderings<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get passwordHash => $composableBuilder(
    column: $table.passwordHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get salt => $composableBuilder(
    column: $table.salt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get college => $composableBuilder(
    column: $table.college,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastLogin => $composableBuilder(
    column: $table.lastLogin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get loginAttempts => $composableBuilder(
    column: $table.loginAttempts,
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

class $$UsersTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $UsersTableTable> {
  $$UsersTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<String> get passwordHash => $composableBuilder(
    column: $table.passwordHash,
    builder: (column) => column,
  );

  GeneratedColumn<String> get salt =>
      $composableBuilder(column: $table.salt, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get fullName =>
      $composableBuilder(column: $table.fullName, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get college =>
      $composableBuilder(column: $table.college, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get lastLogin =>
      $composableBuilder(column: $table.lastLogin, builder: (column) => column);

  GeneratedColumn<int> get loginAttempts => $composableBuilder(
    column: $table.loginAttempts,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$UsersTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UsersTableTable,
          UsersTableData,
          $$UsersTableTableFilterComposer,
          $$UsersTableTableOrderingComposer,
          $$UsersTableTableAnnotationComposer,
          $$UsersTableTableCreateCompanionBuilder,
          $$UsersTableTableUpdateCompanionBuilder,
          (
            UsersTableData,
            BaseReferences<_$AppDatabase, $UsersTableTable, UsersTableData>,
          ),
          UsersTableData,
          PrefetchHooks Function()
        > {
  $$UsersTableTableTableManager(_$AppDatabase db, $UsersTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UsersTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UsersTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UsersTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> username = const Value.absent(),
                Value<String> passwordHash = const Value.absent(),
                Value<String> salt = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<String> fullName = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> college = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime?> lastLogin = const Value.absent(),
                Value<int> loginAttempts = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UsersTableCompanion(
                id: id,
                username: username,
                passwordHash: passwordHash,
                salt: salt,
                role: role,
                fullName: fullName,
                email: email,
                college: college,
                isActive: isActive,
                lastLogin: lastLogin,
                loginAttempts: loginAttempts,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String username,
                required String passwordHash,
                Value<String> salt = const Value.absent(),
                required String role,
                required String fullName,
                Value<String?> email = const Value.absent(),
                Value<String?> college = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime?> lastLogin = const Value.absent(),
                Value<int> loginAttempts = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UsersTableCompanion.insert(
                id: id,
                username: username,
                passwordHash: passwordHash,
                salt: salt,
                role: role,
                fullName: fullName,
                email: email,
                college: college,
                isActive: isActive,
                lastLogin: lastLogin,
                loginAttempts: loginAttempts,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UsersTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UsersTableTable,
      UsersTableData,
      $$UsersTableTableFilterComposer,
      $$UsersTableTableOrderingComposer,
      $$UsersTableTableAnnotationComposer,
      $$UsersTableTableCreateCompanionBuilder,
      $$UsersTableTableUpdateCompanionBuilder,
      (
        UsersTableData,
        BaseReferences<_$AppDatabase, $UsersTableTable, UsersTableData>,
      ),
      UsersTableData,
      PrefetchHooks Function()
    >;
typedef $$StudentsTableTableCreateCompanionBuilder =
    StudentsTableCompanion Function({
      required String id,
      required String studentId,
      required String firstName,
      Value<String?> middleName,
      required String lastName,
      Value<String?> suffix,
      required String gender,
      Value<DateTime?> birthDate,
      Value<String?> birthPlace,
      Value<String?> address,
      Value<String?> phone,
      Value<String?> email,
      Value<String?> religion,
      Value<String> nationality,
      required String college,
      required String course,
      required String yearLevel,
      required String studentType,
      Value<String> status,
      Value<String?> fatherName,
      Value<String?> fatherOccupation,
      Value<String?> motherName,
      Value<String?> motherOccupation,
      Value<String?> parentAddress,
      Value<String?> parentPhone,
      Value<String?> emergencyContact,
      Value<String?> emergencyRelation,
      Value<String?> emergencyPhone,
      Value<String?> profileImageUrl,
      Value<bool> hasCumulativeRecord,
      Value<bool> hasPsychTest,
      Value<String?> counselorId,
      Value<String?> remarks,
      Value<DateTime?> enrolledAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$StudentsTableTableUpdateCompanionBuilder =
    StudentsTableCompanion Function({
      Value<String> id,
      Value<String> studentId,
      Value<String> firstName,
      Value<String?> middleName,
      Value<String> lastName,
      Value<String?> suffix,
      Value<String> gender,
      Value<DateTime?> birthDate,
      Value<String?> birthPlace,
      Value<String?> address,
      Value<String?> phone,
      Value<String?> email,
      Value<String?> religion,
      Value<String> nationality,
      Value<String> college,
      Value<String> course,
      Value<String> yearLevel,
      Value<String> studentType,
      Value<String> status,
      Value<String?> fatherName,
      Value<String?> fatherOccupation,
      Value<String?> motherName,
      Value<String?> motherOccupation,
      Value<String?> parentAddress,
      Value<String?> parentPhone,
      Value<String?> emergencyContact,
      Value<String?> emergencyRelation,
      Value<String?> emergencyPhone,
      Value<String?> profileImageUrl,
      Value<bool> hasCumulativeRecord,
      Value<bool> hasPsychTest,
      Value<String?> counselorId,
      Value<String?> remarks,
      Value<DateTime?> enrolledAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$StudentsTableTableReferences
    extends
        BaseReferences<_$AppDatabase, $StudentsTableTable, StudentsTableData> {
  $$StudentsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $PsychologicalTestsTableTable,
    List<PsychologicalTestsTableData>
  >
  _psychologicalTestsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.psychologicalTestsTable,
        aliasName: $_aliasNameGenerator(
          db.studentsTable.id,
          db.psychologicalTestsTable.studentId,
        ),
      );

  $$PsychologicalTestsTableTableProcessedTableManager
  get psychologicalTestsTableRefs {
    final manager = $$PsychologicalTestsTableTableTableManager(
      $_db,
      $_db.psychologicalTestsTable,
    ).filter((f) => f.studentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _psychologicalTestsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $CounselingSessionsTableTable,
    List<CounselingSessionsTableData>
  >
  _counselingSessionsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.counselingSessionsTable,
        aliasName: $_aliasNameGenerator(
          db.studentsTable.id,
          db.counselingSessionsTable.studentId,
        ),
      );

  $$CounselingSessionsTableTableProcessedTableManager
  get counselingSessionsTableRefs {
    final manager = $$CounselingSessionsTableTableTableManager(
      $_db,
      $_db.counselingSessionsTable,
    ).filter((f) => f.studentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _counselingSessionsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $CumulativeRecordsTableTable,
    List<CumulativeRecordsTableData>
  >
  _cumulativeRecordsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.cumulativeRecordsTable,
        aliasName: $_aliasNameGenerator(
          db.studentsTable.id,
          db.cumulativeRecordsTable.studentId,
        ),
      );

  $$CumulativeRecordsTableTableProcessedTableManager
  get cumulativeRecordsTableRefs {
    final manager = $$CumulativeRecordsTableTableTableManager(
      $_db,
      $_db.cumulativeRecordsTable,
    ).filter((f) => f.studentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _cumulativeRecordsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $AcademicRecordsTableTable,
    List<AcademicRecordsTableData>
  >
  _academicRecordsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.academicRecordsTable,
        aliasName: $_aliasNameGenerator(
          db.studentsTable.id,
          db.academicRecordsTable.studentId,
        ),
      );

  $$AcademicRecordsTableTableProcessedTableManager
  get academicRecordsTableRefs {
    final manager = $$AcademicRecordsTableTableTableManager(
      $_db,
      $_db.academicRecordsTable,
    ).filter((f) => f.studentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _academicRecordsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $MedicalHistoryTableTable,
    List<MedicalHistoryTableData>
  >
  _medicalHistoryTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.medicalHistoryTable,
        aliasName: $_aliasNameGenerator(
          db.studentsTable.id,
          db.medicalHistoryTable.studentId,
        ),
      );

  $$MedicalHistoryTableTableProcessedTableManager get medicalHistoryTableRefs {
    final manager = $$MedicalHistoryTableTableTableManager(
      $_db,
      $_db.medicalHistoryTable,
    ).filter((f) => f.studentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _medicalHistoryTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$StudentsTableTableFilterComposer
    extends Composer<_$AppDatabase, $StudentsTableTable> {
  $$StudentsTableTableFilterComposer({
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

  ColumnFilters<String> get studentId => $composableBuilder(
    column: $table.studentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get firstName => $composableBuilder(
    column: $table.firstName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get middleName => $composableBuilder(
    column: $table.middleName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastName => $composableBuilder(
    column: $table.lastName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get suffix => $composableBuilder(
    column: $table.suffix,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get birthPlace => $composableBuilder(
    column: $table.birthPlace,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get religion => $composableBuilder(
    column: $table.religion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nationality => $composableBuilder(
    column: $table.nationality,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get college => $composableBuilder(
    column: $table.college,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get course => $composableBuilder(
    column: $table.course,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get yearLevel => $composableBuilder(
    column: $table.yearLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get studentType => $composableBuilder(
    column: $table.studentType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fatherName => $composableBuilder(
    column: $table.fatherName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fatherOccupation => $composableBuilder(
    column: $table.fatherOccupation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get motherName => $composableBuilder(
    column: $table.motherName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get motherOccupation => $composableBuilder(
    column: $table.motherOccupation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parentAddress => $composableBuilder(
    column: $table.parentAddress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parentPhone => $composableBuilder(
    column: $table.parentPhone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get emergencyContact => $composableBuilder(
    column: $table.emergencyContact,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get emergencyRelation => $composableBuilder(
    column: $table.emergencyRelation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get emergencyPhone => $composableBuilder(
    column: $table.emergencyPhone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get profileImageUrl => $composableBuilder(
    column: $table.profileImageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasCumulativeRecord => $composableBuilder(
    column: $table.hasCumulativeRecord,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasPsychTest => $composableBuilder(
    column: $table.hasPsychTest,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get counselorId => $composableBuilder(
    column: $table.counselorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remarks => $composableBuilder(
    column: $table.remarks,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get enrolledAt => $composableBuilder(
    column: $table.enrolledAt,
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

  Expression<bool> psychologicalTestsTableRefs(
    Expression<bool> Function($$PsychologicalTestsTableTableFilterComposer f) f,
  ) {
    final $$PsychologicalTestsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.psychologicalTestsTable,
          getReferencedColumn: (t) => t.studentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PsychologicalTestsTableTableFilterComposer(
                $db: $db,
                $table: $db.psychologicalTestsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> counselingSessionsTableRefs(
    Expression<bool> Function($$CounselingSessionsTableTableFilterComposer f) f,
  ) {
    final $$CounselingSessionsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.counselingSessionsTable,
          getReferencedColumn: (t) => t.studentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CounselingSessionsTableTableFilterComposer(
                $db: $db,
                $table: $db.counselingSessionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> cumulativeRecordsTableRefs(
    Expression<bool> Function($$CumulativeRecordsTableTableFilterComposer f) f,
  ) {
    final $$CumulativeRecordsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.cumulativeRecordsTable,
          getReferencedColumn: (t) => t.studentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CumulativeRecordsTableTableFilterComposer(
                $db: $db,
                $table: $db.cumulativeRecordsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> academicRecordsTableRefs(
    Expression<bool> Function($$AcademicRecordsTableTableFilterComposer f) f,
  ) {
    final $$AcademicRecordsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.academicRecordsTable,
      getReferencedColumn: (t) => t.studentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AcademicRecordsTableTableFilterComposer(
            $db: $db,
            $table: $db.academicRecordsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> medicalHistoryTableRefs(
    Expression<bool> Function($$MedicalHistoryTableTableFilterComposer f) f,
  ) {
    final $$MedicalHistoryTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.medicalHistoryTable,
      getReferencedColumn: (t) => t.studentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MedicalHistoryTableTableFilterComposer(
            $db: $db,
            $table: $db.medicalHistoryTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$StudentsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $StudentsTableTable> {
  $$StudentsTableTableOrderingComposer({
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

  ColumnOrderings<String> get studentId => $composableBuilder(
    column: $table.studentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get firstName => $composableBuilder(
    column: $table.firstName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get middleName => $composableBuilder(
    column: $table.middleName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastName => $composableBuilder(
    column: $table.lastName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get suffix => $composableBuilder(
    column: $table.suffix,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get birthPlace => $composableBuilder(
    column: $table.birthPlace,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get religion => $composableBuilder(
    column: $table.religion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nationality => $composableBuilder(
    column: $table.nationality,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get college => $composableBuilder(
    column: $table.college,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get course => $composableBuilder(
    column: $table.course,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get yearLevel => $composableBuilder(
    column: $table.yearLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get studentType => $composableBuilder(
    column: $table.studentType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fatherName => $composableBuilder(
    column: $table.fatherName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fatherOccupation => $composableBuilder(
    column: $table.fatherOccupation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get motherName => $composableBuilder(
    column: $table.motherName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get motherOccupation => $composableBuilder(
    column: $table.motherOccupation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parentAddress => $composableBuilder(
    column: $table.parentAddress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parentPhone => $composableBuilder(
    column: $table.parentPhone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emergencyContact => $composableBuilder(
    column: $table.emergencyContact,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emergencyRelation => $composableBuilder(
    column: $table.emergencyRelation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emergencyPhone => $composableBuilder(
    column: $table.emergencyPhone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get profileImageUrl => $composableBuilder(
    column: $table.profileImageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasCumulativeRecord => $composableBuilder(
    column: $table.hasCumulativeRecord,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasPsychTest => $composableBuilder(
    column: $table.hasPsychTest,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get counselorId => $composableBuilder(
    column: $table.counselorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remarks => $composableBuilder(
    column: $table.remarks,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get enrolledAt => $composableBuilder(
    column: $table.enrolledAt,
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

class $$StudentsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $StudentsTableTable> {
  $$StudentsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get studentId =>
      $composableBuilder(column: $table.studentId, builder: (column) => column);

  GeneratedColumn<String> get firstName =>
      $composableBuilder(column: $table.firstName, builder: (column) => column);

  GeneratedColumn<String> get middleName => $composableBuilder(
    column: $table.middleName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastName =>
      $composableBuilder(column: $table.lastName, builder: (column) => column);

  GeneratedColumn<String> get suffix =>
      $composableBuilder(column: $table.suffix, builder: (column) => column);

  GeneratedColumn<String> get gender =>
      $composableBuilder(column: $table.gender, builder: (column) => column);

  GeneratedColumn<DateTime> get birthDate =>
      $composableBuilder(column: $table.birthDate, builder: (column) => column);

  GeneratedColumn<String> get birthPlace => $composableBuilder(
    column: $table.birthPlace,
    builder: (column) => column,
  );

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get religion =>
      $composableBuilder(column: $table.religion, builder: (column) => column);

  GeneratedColumn<String> get nationality => $composableBuilder(
    column: $table.nationality,
    builder: (column) => column,
  );

  GeneratedColumn<String> get college =>
      $composableBuilder(column: $table.college, builder: (column) => column);

  GeneratedColumn<String> get course =>
      $composableBuilder(column: $table.course, builder: (column) => column);

  GeneratedColumn<String> get yearLevel =>
      $composableBuilder(column: $table.yearLevel, builder: (column) => column);

  GeneratedColumn<String> get studentType => $composableBuilder(
    column: $table.studentType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get fatherName => $composableBuilder(
    column: $table.fatherName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fatherOccupation => $composableBuilder(
    column: $table.fatherOccupation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get motherName => $composableBuilder(
    column: $table.motherName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get motherOccupation => $composableBuilder(
    column: $table.motherOccupation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get parentAddress => $composableBuilder(
    column: $table.parentAddress,
    builder: (column) => column,
  );

  GeneratedColumn<String> get parentPhone => $composableBuilder(
    column: $table.parentPhone,
    builder: (column) => column,
  );

  GeneratedColumn<String> get emergencyContact => $composableBuilder(
    column: $table.emergencyContact,
    builder: (column) => column,
  );

  GeneratedColumn<String> get emergencyRelation => $composableBuilder(
    column: $table.emergencyRelation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get emergencyPhone => $composableBuilder(
    column: $table.emergencyPhone,
    builder: (column) => column,
  );

  GeneratedColumn<String> get profileImageUrl => $composableBuilder(
    column: $table.profileImageUrl,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasCumulativeRecord => $composableBuilder(
    column: $table.hasCumulativeRecord,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasPsychTest => $composableBuilder(
    column: $table.hasPsychTest,
    builder: (column) => column,
  );

  GeneratedColumn<String> get counselorId => $composableBuilder(
    column: $table.counselorId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get remarks =>
      $composableBuilder(column: $table.remarks, builder: (column) => column);

  GeneratedColumn<DateTime> get enrolledAt => $composableBuilder(
    column: $table.enrolledAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> psychologicalTestsTableRefs<T extends Object>(
    Expression<T> Function($$PsychologicalTestsTableTableAnnotationComposer a)
    f,
  ) {
    final $$PsychologicalTestsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.psychologicalTestsTable,
          getReferencedColumn: (t) => t.studentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PsychologicalTestsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.psychologicalTestsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> counselingSessionsTableRefs<T extends Object>(
    Expression<T> Function($$CounselingSessionsTableTableAnnotationComposer a)
    f,
  ) {
    final $$CounselingSessionsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.counselingSessionsTable,
          getReferencedColumn: (t) => t.studentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CounselingSessionsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.counselingSessionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> cumulativeRecordsTableRefs<T extends Object>(
    Expression<T> Function($$CumulativeRecordsTableTableAnnotationComposer a) f,
  ) {
    final $$CumulativeRecordsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.cumulativeRecordsTable,
          getReferencedColumn: (t) => t.studentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CumulativeRecordsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.cumulativeRecordsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> academicRecordsTableRefs<T extends Object>(
    Expression<T> Function($$AcademicRecordsTableTableAnnotationComposer a) f,
  ) {
    final $$AcademicRecordsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.academicRecordsTable,
          getReferencedColumn: (t) => t.studentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AcademicRecordsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.academicRecordsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> medicalHistoryTableRefs<T extends Object>(
    Expression<T> Function($$MedicalHistoryTableTableAnnotationComposer a) f,
  ) {
    final $$MedicalHistoryTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.medicalHistoryTable,
          getReferencedColumn: (t) => t.studentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MedicalHistoryTableTableAnnotationComposer(
                $db: $db,
                $table: $db.medicalHistoryTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$StudentsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StudentsTableTable,
          StudentsTableData,
          $$StudentsTableTableFilterComposer,
          $$StudentsTableTableOrderingComposer,
          $$StudentsTableTableAnnotationComposer,
          $$StudentsTableTableCreateCompanionBuilder,
          $$StudentsTableTableUpdateCompanionBuilder,
          (StudentsTableData, $$StudentsTableTableReferences),
          StudentsTableData,
          PrefetchHooks Function({
            bool psychologicalTestsTableRefs,
            bool counselingSessionsTableRefs,
            bool cumulativeRecordsTableRefs,
            bool academicRecordsTableRefs,
            bool medicalHistoryTableRefs,
          })
        > {
  $$StudentsTableTableTableManager(_$AppDatabase db, $StudentsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StudentsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StudentsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StudentsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> studentId = const Value.absent(),
                Value<String> firstName = const Value.absent(),
                Value<String?> middleName = const Value.absent(),
                Value<String> lastName = const Value.absent(),
                Value<String?> suffix = const Value.absent(),
                Value<String> gender = const Value.absent(),
                Value<DateTime?> birthDate = const Value.absent(),
                Value<String?> birthPlace = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> religion = const Value.absent(),
                Value<String> nationality = const Value.absent(),
                Value<String> college = const Value.absent(),
                Value<String> course = const Value.absent(),
                Value<String> yearLevel = const Value.absent(),
                Value<String> studentType = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> fatherName = const Value.absent(),
                Value<String?> fatherOccupation = const Value.absent(),
                Value<String?> motherName = const Value.absent(),
                Value<String?> motherOccupation = const Value.absent(),
                Value<String?> parentAddress = const Value.absent(),
                Value<String?> parentPhone = const Value.absent(),
                Value<String?> emergencyContact = const Value.absent(),
                Value<String?> emergencyRelation = const Value.absent(),
                Value<String?> emergencyPhone = const Value.absent(),
                Value<String?> profileImageUrl = const Value.absent(),
                Value<bool> hasCumulativeRecord = const Value.absent(),
                Value<bool> hasPsychTest = const Value.absent(),
                Value<String?> counselorId = const Value.absent(),
                Value<String?> remarks = const Value.absent(),
                Value<DateTime?> enrolledAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StudentsTableCompanion(
                id: id,
                studentId: studentId,
                firstName: firstName,
                middleName: middleName,
                lastName: lastName,
                suffix: suffix,
                gender: gender,
                birthDate: birthDate,
                birthPlace: birthPlace,
                address: address,
                phone: phone,
                email: email,
                religion: religion,
                nationality: nationality,
                college: college,
                course: course,
                yearLevel: yearLevel,
                studentType: studentType,
                status: status,
                fatherName: fatherName,
                fatherOccupation: fatherOccupation,
                motherName: motherName,
                motherOccupation: motherOccupation,
                parentAddress: parentAddress,
                parentPhone: parentPhone,
                emergencyContact: emergencyContact,
                emergencyRelation: emergencyRelation,
                emergencyPhone: emergencyPhone,
                profileImageUrl: profileImageUrl,
                hasCumulativeRecord: hasCumulativeRecord,
                hasPsychTest: hasPsychTest,
                counselorId: counselorId,
                remarks: remarks,
                enrolledAt: enrolledAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String studentId,
                required String firstName,
                Value<String?> middleName = const Value.absent(),
                required String lastName,
                Value<String?> suffix = const Value.absent(),
                required String gender,
                Value<DateTime?> birthDate = const Value.absent(),
                Value<String?> birthPlace = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> religion = const Value.absent(),
                Value<String> nationality = const Value.absent(),
                required String college,
                required String course,
                required String yearLevel,
                required String studentType,
                Value<String> status = const Value.absent(),
                Value<String?> fatherName = const Value.absent(),
                Value<String?> fatherOccupation = const Value.absent(),
                Value<String?> motherName = const Value.absent(),
                Value<String?> motherOccupation = const Value.absent(),
                Value<String?> parentAddress = const Value.absent(),
                Value<String?> parentPhone = const Value.absent(),
                Value<String?> emergencyContact = const Value.absent(),
                Value<String?> emergencyRelation = const Value.absent(),
                Value<String?> emergencyPhone = const Value.absent(),
                Value<String?> profileImageUrl = const Value.absent(),
                Value<bool> hasCumulativeRecord = const Value.absent(),
                Value<bool> hasPsychTest = const Value.absent(),
                Value<String?> counselorId = const Value.absent(),
                Value<String?> remarks = const Value.absent(),
                Value<DateTime?> enrolledAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StudentsTableCompanion.insert(
                id: id,
                studentId: studentId,
                firstName: firstName,
                middleName: middleName,
                lastName: lastName,
                suffix: suffix,
                gender: gender,
                birthDate: birthDate,
                birthPlace: birthPlace,
                address: address,
                phone: phone,
                email: email,
                religion: religion,
                nationality: nationality,
                college: college,
                course: course,
                yearLevel: yearLevel,
                studentType: studentType,
                status: status,
                fatherName: fatherName,
                fatherOccupation: fatherOccupation,
                motherName: motherName,
                motherOccupation: motherOccupation,
                parentAddress: parentAddress,
                parentPhone: parentPhone,
                emergencyContact: emergencyContact,
                emergencyRelation: emergencyRelation,
                emergencyPhone: emergencyPhone,
                profileImageUrl: profileImageUrl,
                hasCumulativeRecord: hasCumulativeRecord,
                hasPsychTest: hasPsychTest,
                counselorId: counselorId,
                remarks: remarks,
                enrolledAt: enrolledAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$StudentsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                psychologicalTestsTableRefs = false,
                counselingSessionsTableRefs = false,
                cumulativeRecordsTableRefs = false,
                academicRecordsTableRefs = false,
                medicalHistoryTableRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (psychologicalTestsTableRefs) db.psychologicalTestsTable,
                    if (counselingSessionsTableRefs) db.counselingSessionsTable,
                    if (cumulativeRecordsTableRefs) db.cumulativeRecordsTable,
                    if (academicRecordsTableRefs) db.academicRecordsTable,
                    if (medicalHistoryTableRefs) db.medicalHistoryTable,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (psychologicalTestsTableRefs)
                        await $_getPrefetchedData<
                          StudentsTableData,
                          $StudentsTableTable,
                          PsychologicalTestsTableData
                        >(
                          currentTable: table,
                          referencedTable: $$StudentsTableTableReferences
                              ._psychologicalTestsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$StudentsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).psychologicalTestsTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.studentId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (counselingSessionsTableRefs)
                        await $_getPrefetchedData<
                          StudentsTableData,
                          $StudentsTableTable,
                          CounselingSessionsTableData
                        >(
                          currentTable: table,
                          referencedTable: $$StudentsTableTableReferences
                              ._counselingSessionsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$StudentsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).counselingSessionsTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.studentId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (cumulativeRecordsTableRefs)
                        await $_getPrefetchedData<
                          StudentsTableData,
                          $StudentsTableTable,
                          CumulativeRecordsTableData
                        >(
                          currentTable: table,
                          referencedTable: $$StudentsTableTableReferences
                              ._cumulativeRecordsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$StudentsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).cumulativeRecordsTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.studentId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (academicRecordsTableRefs)
                        await $_getPrefetchedData<
                          StudentsTableData,
                          $StudentsTableTable,
                          AcademicRecordsTableData
                        >(
                          currentTable: table,
                          referencedTable: $$StudentsTableTableReferences
                              ._academicRecordsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$StudentsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).academicRecordsTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.studentId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (medicalHistoryTableRefs)
                        await $_getPrefetchedData<
                          StudentsTableData,
                          $StudentsTableTable,
                          MedicalHistoryTableData
                        >(
                          currentTable: table,
                          referencedTable: $$StudentsTableTableReferences
                              ._medicalHistoryTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$StudentsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).medicalHistoryTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.studentId == item.id,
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

typedef $$StudentsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StudentsTableTable,
      StudentsTableData,
      $$StudentsTableTableFilterComposer,
      $$StudentsTableTableOrderingComposer,
      $$StudentsTableTableAnnotationComposer,
      $$StudentsTableTableCreateCompanionBuilder,
      $$StudentsTableTableUpdateCompanionBuilder,
      (StudentsTableData, $$StudentsTableTableReferences),
      StudentsTableData,
      PrefetchHooks Function({
        bool psychologicalTestsTableRefs,
        bool counselingSessionsTableRefs,
        bool cumulativeRecordsTableRefs,
        bool academicRecordsTableRefs,
        bool medicalHistoryTableRefs,
      })
    >;
typedef $$PsychologicalTestsTableTableCreateCompanionBuilder =
    PsychologicalTestsTableCompanion Function({
      required String id,
      required String studentId,
      required String testType,
      required String schoolYear,
      required String semester,
      Value<String> status,
      Value<DateTime?> testDate,
      Value<DateTime?> interpretedAt,
      Value<String?> rawScores,
      Value<String?> anxietyLevel,
      Value<String?> depressionLevel,
      Value<String?> stressLevel,
      Value<String?> selfEsteemLevel,
      Value<double?> totalScore,
      Value<String?> overallInterpretation,
      Value<String?> casScale,
      Value<bool> needsCounseling,
      Value<String?> administeredBy,
      Value<String?> interpretedBy,
      Value<String?> remarks,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$PsychologicalTestsTableTableUpdateCompanionBuilder =
    PsychologicalTestsTableCompanion Function({
      Value<String> id,
      Value<String> studentId,
      Value<String> testType,
      Value<String> schoolYear,
      Value<String> semester,
      Value<String> status,
      Value<DateTime?> testDate,
      Value<DateTime?> interpretedAt,
      Value<String?> rawScores,
      Value<String?> anxietyLevel,
      Value<String?> depressionLevel,
      Value<String?> stressLevel,
      Value<String?> selfEsteemLevel,
      Value<double?> totalScore,
      Value<String?> overallInterpretation,
      Value<String?> casScale,
      Value<bool> needsCounseling,
      Value<String?> administeredBy,
      Value<String?> interpretedBy,
      Value<String?> remarks,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$PsychologicalTestsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PsychologicalTestsTableTable,
          PsychologicalTestsTableData
        > {
  $$PsychologicalTestsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $StudentsTableTable _studentIdTable(_$AppDatabase db) =>
      db.studentsTable.createAlias(
        $_aliasNameGenerator(
          db.psychologicalTestsTable.studentId,
          db.studentsTable.id,
        ),
      );

  $$StudentsTableTableProcessedTableManager get studentId {
    final $_column = $_itemColumn<String>('student_id')!;

    final manager = $$StudentsTableTableTableManager(
      $_db,
      $_db.studentsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_studentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PsychologicalTestsTableTableFilterComposer
    extends Composer<_$AppDatabase, $PsychologicalTestsTableTable> {
  $$PsychologicalTestsTableTableFilterComposer({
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

  ColumnFilters<String> get testType => $composableBuilder(
    column: $table.testType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get schoolYear => $composableBuilder(
    column: $table.schoolYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get semester => $composableBuilder(
    column: $table.semester,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get testDate => $composableBuilder(
    column: $table.testDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get interpretedAt => $composableBuilder(
    column: $table.interpretedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rawScores => $composableBuilder(
    column: $table.rawScores,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get anxietyLevel => $composableBuilder(
    column: $table.anxietyLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get depressionLevel => $composableBuilder(
    column: $table.depressionLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stressLevel => $composableBuilder(
    column: $table.stressLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get selfEsteemLevel => $composableBuilder(
    column: $table.selfEsteemLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalScore => $composableBuilder(
    column: $table.totalScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get overallInterpretation => $composableBuilder(
    column: $table.overallInterpretation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get casScale => $composableBuilder(
    column: $table.casScale,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get needsCounseling => $composableBuilder(
    column: $table.needsCounseling,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get administeredBy => $composableBuilder(
    column: $table.administeredBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get interpretedBy => $composableBuilder(
    column: $table.interpretedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remarks => $composableBuilder(
    column: $table.remarks,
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

  $$StudentsTableTableFilterComposer get studentId {
    final $$StudentsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableFilterComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PsychologicalTestsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PsychologicalTestsTableTable> {
  $$PsychologicalTestsTableTableOrderingComposer({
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

  ColumnOrderings<String> get testType => $composableBuilder(
    column: $table.testType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get schoolYear => $composableBuilder(
    column: $table.schoolYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get semester => $composableBuilder(
    column: $table.semester,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get testDate => $composableBuilder(
    column: $table.testDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get interpretedAt => $composableBuilder(
    column: $table.interpretedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rawScores => $composableBuilder(
    column: $table.rawScores,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get anxietyLevel => $composableBuilder(
    column: $table.anxietyLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get depressionLevel => $composableBuilder(
    column: $table.depressionLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stressLevel => $composableBuilder(
    column: $table.stressLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get selfEsteemLevel => $composableBuilder(
    column: $table.selfEsteemLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalScore => $composableBuilder(
    column: $table.totalScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get overallInterpretation => $composableBuilder(
    column: $table.overallInterpretation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get casScale => $composableBuilder(
    column: $table.casScale,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get needsCounseling => $composableBuilder(
    column: $table.needsCounseling,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get administeredBy => $composableBuilder(
    column: $table.administeredBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get interpretedBy => $composableBuilder(
    column: $table.interpretedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remarks => $composableBuilder(
    column: $table.remarks,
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

  $$StudentsTableTableOrderingComposer get studentId {
    final $$StudentsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableOrderingComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PsychologicalTestsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PsychologicalTestsTableTable> {
  $$PsychologicalTestsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get testType =>
      $composableBuilder(column: $table.testType, builder: (column) => column);

  GeneratedColumn<String> get schoolYear => $composableBuilder(
    column: $table.schoolYear,
    builder: (column) => column,
  );

  GeneratedColumn<String> get semester =>
      $composableBuilder(column: $table.semester, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get testDate =>
      $composableBuilder(column: $table.testDate, builder: (column) => column);

  GeneratedColumn<DateTime> get interpretedAt => $composableBuilder(
    column: $table.interpretedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rawScores =>
      $composableBuilder(column: $table.rawScores, builder: (column) => column);

  GeneratedColumn<String> get anxietyLevel => $composableBuilder(
    column: $table.anxietyLevel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get depressionLevel => $composableBuilder(
    column: $table.depressionLevel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get stressLevel => $composableBuilder(
    column: $table.stressLevel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get selfEsteemLevel => $composableBuilder(
    column: $table.selfEsteemLevel,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totalScore => $composableBuilder(
    column: $table.totalScore,
    builder: (column) => column,
  );

  GeneratedColumn<String> get overallInterpretation => $composableBuilder(
    column: $table.overallInterpretation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get casScale =>
      $composableBuilder(column: $table.casScale, builder: (column) => column);

  GeneratedColumn<bool> get needsCounseling => $composableBuilder(
    column: $table.needsCounseling,
    builder: (column) => column,
  );

  GeneratedColumn<String> get administeredBy => $composableBuilder(
    column: $table.administeredBy,
    builder: (column) => column,
  );

  GeneratedColumn<String> get interpretedBy => $composableBuilder(
    column: $table.interpretedBy,
    builder: (column) => column,
  );

  GeneratedColumn<String> get remarks =>
      $composableBuilder(column: $table.remarks, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$StudentsTableTableAnnotationComposer get studentId {
    final $$StudentsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PsychologicalTestsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PsychologicalTestsTableTable,
          PsychologicalTestsTableData,
          $$PsychologicalTestsTableTableFilterComposer,
          $$PsychologicalTestsTableTableOrderingComposer,
          $$PsychologicalTestsTableTableAnnotationComposer,
          $$PsychologicalTestsTableTableCreateCompanionBuilder,
          $$PsychologicalTestsTableTableUpdateCompanionBuilder,
          (
            PsychologicalTestsTableData,
            $$PsychologicalTestsTableTableReferences,
          ),
          PsychologicalTestsTableData,
          PrefetchHooks Function({bool studentId})
        > {
  $$PsychologicalTestsTableTableTableManager(
    _$AppDatabase db,
    $PsychologicalTestsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PsychologicalTestsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$PsychologicalTestsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$PsychologicalTestsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> studentId = const Value.absent(),
                Value<String> testType = const Value.absent(),
                Value<String> schoolYear = const Value.absent(),
                Value<String> semester = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime?> testDate = const Value.absent(),
                Value<DateTime?> interpretedAt = const Value.absent(),
                Value<String?> rawScores = const Value.absent(),
                Value<String?> anxietyLevel = const Value.absent(),
                Value<String?> depressionLevel = const Value.absent(),
                Value<String?> stressLevel = const Value.absent(),
                Value<String?> selfEsteemLevel = const Value.absent(),
                Value<double?> totalScore = const Value.absent(),
                Value<String?> overallInterpretation = const Value.absent(),
                Value<String?> casScale = const Value.absent(),
                Value<bool> needsCounseling = const Value.absent(),
                Value<String?> administeredBy = const Value.absent(),
                Value<String?> interpretedBy = const Value.absent(),
                Value<String?> remarks = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PsychologicalTestsTableCompanion(
                id: id,
                studentId: studentId,
                testType: testType,
                schoolYear: schoolYear,
                semester: semester,
                status: status,
                testDate: testDate,
                interpretedAt: interpretedAt,
                rawScores: rawScores,
                anxietyLevel: anxietyLevel,
                depressionLevel: depressionLevel,
                stressLevel: stressLevel,
                selfEsteemLevel: selfEsteemLevel,
                totalScore: totalScore,
                overallInterpretation: overallInterpretation,
                casScale: casScale,
                needsCounseling: needsCounseling,
                administeredBy: administeredBy,
                interpretedBy: interpretedBy,
                remarks: remarks,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String studentId,
                required String testType,
                required String schoolYear,
                required String semester,
                Value<String> status = const Value.absent(),
                Value<DateTime?> testDate = const Value.absent(),
                Value<DateTime?> interpretedAt = const Value.absent(),
                Value<String?> rawScores = const Value.absent(),
                Value<String?> anxietyLevel = const Value.absent(),
                Value<String?> depressionLevel = const Value.absent(),
                Value<String?> stressLevel = const Value.absent(),
                Value<String?> selfEsteemLevel = const Value.absent(),
                Value<double?> totalScore = const Value.absent(),
                Value<String?> overallInterpretation = const Value.absent(),
                Value<String?> casScale = const Value.absent(),
                Value<bool> needsCounseling = const Value.absent(),
                Value<String?> administeredBy = const Value.absent(),
                Value<String?> interpretedBy = const Value.absent(),
                Value<String?> remarks = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PsychologicalTestsTableCompanion.insert(
                id: id,
                studentId: studentId,
                testType: testType,
                schoolYear: schoolYear,
                semester: semester,
                status: status,
                testDate: testDate,
                interpretedAt: interpretedAt,
                rawScores: rawScores,
                anxietyLevel: anxietyLevel,
                depressionLevel: depressionLevel,
                stressLevel: stressLevel,
                selfEsteemLevel: selfEsteemLevel,
                totalScore: totalScore,
                overallInterpretation: overallInterpretation,
                casScale: casScale,
                needsCounseling: needsCounseling,
                administeredBy: administeredBy,
                interpretedBy: interpretedBy,
                remarks: remarks,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PsychologicalTestsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({studentId = false}) {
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
                    if (studentId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.studentId,
                                referencedTable:
                                    $$PsychologicalTestsTableTableReferences
                                        ._studentIdTable(db),
                                referencedColumn:
                                    $$PsychologicalTestsTableTableReferences
                                        ._studentIdTable(db)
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

typedef $$PsychologicalTestsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PsychologicalTestsTableTable,
      PsychologicalTestsTableData,
      $$PsychologicalTestsTableTableFilterComposer,
      $$PsychologicalTestsTableTableOrderingComposer,
      $$PsychologicalTestsTableTableAnnotationComposer,
      $$PsychologicalTestsTableTableCreateCompanionBuilder,
      $$PsychologicalTestsTableTableUpdateCompanionBuilder,
      (PsychologicalTestsTableData, $$PsychologicalTestsTableTableReferences),
      PsychologicalTestsTableData,
      PrefetchHooks Function({bool studentId})
    >;
typedef $$CounselingSessionsTableTableCreateCompanionBuilder =
    CounselingSessionsTableCompanion Function({
      required String id,
      required String studentId,
      required String counselorId,
      required String sessionType,
      required String concern,
      required String sessionDate,
      Value<String?> startTime,
      Value<String?> endTime,
      Value<String> status,
      Value<String?> notes,
      Value<String?> interventions,
      Value<String?> recommendations,
      Value<bool> requiresFollowUp,
      Value<String?> followUpDate,
      Value<int> sessionNumber,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$CounselingSessionsTableTableUpdateCompanionBuilder =
    CounselingSessionsTableCompanion Function({
      Value<String> id,
      Value<String> studentId,
      Value<String> counselorId,
      Value<String> sessionType,
      Value<String> concern,
      Value<String> sessionDate,
      Value<String?> startTime,
      Value<String?> endTime,
      Value<String> status,
      Value<String?> notes,
      Value<String?> interventions,
      Value<String?> recommendations,
      Value<bool> requiresFollowUp,
      Value<String?> followUpDate,
      Value<int> sessionNumber,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$CounselingSessionsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $CounselingSessionsTableTable,
          CounselingSessionsTableData
        > {
  $$CounselingSessionsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $StudentsTableTable _studentIdTable(_$AppDatabase db) =>
      db.studentsTable.createAlias(
        $_aliasNameGenerator(
          db.counselingSessionsTable.studentId,
          db.studentsTable.id,
        ),
      );

  $$StudentsTableTableProcessedTableManager get studentId {
    final $_column = $_itemColumn<String>('student_id')!;

    final manager = $$StudentsTableTableTableManager(
      $_db,
      $_db.studentsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_studentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CounselingSessionsTableTableFilterComposer
    extends Composer<_$AppDatabase, $CounselingSessionsTableTable> {
  $$CounselingSessionsTableTableFilterComposer({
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

  ColumnFilters<String> get counselorId => $composableBuilder(
    column: $table.counselorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sessionType => $composableBuilder(
    column: $table.sessionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get concern => $composableBuilder(
    column: $table.concern,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sessionDate => $composableBuilder(
    column: $table.sessionDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startTime => $composableBuilder(
    column: $table.startTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endTime => $composableBuilder(
    column: $table.endTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get interventions => $composableBuilder(
    column: $table.interventions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recommendations => $composableBuilder(
    column: $table.recommendations,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get requiresFollowUp => $composableBuilder(
    column: $table.requiresFollowUp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get followUpDate => $composableBuilder(
    column: $table.followUpDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sessionNumber => $composableBuilder(
    column: $table.sessionNumber,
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

  $$StudentsTableTableFilterComposer get studentId {
    final $$StudentsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableFilterComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CounselingSessionsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $CounselingSessionsTableTable> {
  $$CounselingSessionsTableTableOrderingComposer({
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

  ColumnOrderings<String> get counselorId => $composableBuilder(
    column: $table.counselorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sessionType => $composableBuilder(
    column: $table.sessionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get concern => $composableBuilder(
    column: $table.concern,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sessionDate => $composableBuilder(
    column: $table.sessionDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startTime => $composableBuilder(
    column: $table.startTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endTime => $composableBuilder(
    column: $table.endTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get interventions => $composableBuilder(
    column: $table.interventions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recommendations => $composableBuilder(
    column: $table.recommendations,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get requiresFollowUp => $composableBuilder(
    column: $table.requiresFollowUp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get followUpDate => $composableBuilder(
    column: $table.followUpDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sessionNumber => $composableBuilder(
    column: $table.sessionNumber,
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

  $$StudentsTableTableOrderingComposer get studentId {
    final $$StudentsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableOrderingComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CounselingSessionsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $CounselingSessionsTableTable> {
  $$CounselingSessionsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get counselorId => $composableBuilder(
    column: $table.counselorId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sessionType => $composableBuilder(
    column: $table.sessionType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get concern =>
      $composableBuilder(column: $table.concern, builder: (column) => column);

  GeneratedColumn<String> get sessionDate => $composableBuilder(
    column: $table.sessionDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get startTime =>
      $composableBuilder(column: $table.startTime, builder: (column) => column);

  GeneratedColumn<String> get endTime =>
      $composableBuilder(column: $table.endTime, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get interventions => $composableBuilder(
    column: $table.interventions,
    builder: (column) => column,
  );

  GeneratedColumn<String> get recommendations => $composableBuilder(
    column: $table.recommendations,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get requiresFollowUp => $composableBuilder(
    column: $table.requiresFollowUp,
    builder: (column) => column,
  );

  GeneratedColumn<String> get followUpDate => $composableBuilder(
    column: $table.followUpDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sessionNumber => $composableBuilder(
    column: $table.sessionNumber,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$StudentsTableTableAnnotationComposer get studentId {
    final $$StudentsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CounselingSessionsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CounselingSessionsTableTable,
          CounselingSessionsTableData,
          $$CounselingSessionsTableTableFilterComposer,
          $$CounselingSessionsTableTableOrderingComposer,
          $$CounselingSessionsTableTableAnnotationComposer,
          $$CounselingSessionsTableTableCreateCompanionBuilder,
          $$CounselingSessionsTableTableUpdateCompanionBuilder,
          (
            CounselingSessionsTableData,
            $$CounselingSessionsTableTableReferences,
          ),
          CounselingSessionsTableData,
          PrefetchHooks Function({bool studentId})
        > {
  $$CounselingSessionsTableTableTableManager(
    _$AppDatabase db,
    $CounselingSessionsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CounselingSessionsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$CounselingSessionsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$CounselingSessionsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> studentId = const Value.absent(),
                Value<String> counselorId = const Value.absent(),
                Value<String> sessionType = const Value.absent(),
                Value<String> concern = const Value.absent(),
                Value<String> sessionDate = const Value.absent(),
                Value<String?> startTime = const Value.absent(),
                Value<String?> endTime = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> interventions = const Value.absent(),
                Value<String?> recommendations = const Value.absent(),
                Value<bool> requiresFollowUp = const Value.absent(),
                Value<String?> followUpDate = const Value.absent(),
                Value<int> sessionNumber = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CounselingSessionsTableCompanion(
                id: id,
                studentId: studentId,
                counselorId: counselorId,
                sessionType: sessionType,
                concern: concern,
                sessionDate: sessionDate,
                startTime: startTime,
                endTime: endTime,
                status: status,
                notes: notes,
                interventions: interventions,
                recommendations: recommendations,
                requiresFollowUp: requiresFollowUp,
                followUpDate: followUpDate,
                sessionNumber: sessionNumber,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String studentId,
                required String counselorId,
                required String sessionType,
                required String concern,
                required String sessionDate,
                Value<String?> startTime = const Value.absent(),
                Value<String?> endTime = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> interventions = const Value.absent(),
                Value<String?> recommendations = const Value.absent(),
                Value<bool> requiresFollowUp = const Value.absent(),
                Value<String?> followUpDate = const Value.absent(),
                Value<int> sessionNumber = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CounselingSessionsTableCompanion.insert(
                id: id,
                studentId: studentId,
                counselorId: counselorId,
                sessionType: sessionType,
                concern: concern,
                sessionDate: sessionDate,
                startTime: startTime,
                endTime: endTime,
                status: status,
                notes: notes,
                interventions: interventions,
                recommendations: recommendations,
                requiresFollowUp: requiresFollowUp,
                followUpDate: followUpDate,
                sessionNumber: sessionNumber,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CounselingSessionsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({studentId = false}) {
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
                    if (studentId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.studentId,
                                referencedTable:
                                    $$CounselingSessionsTableTableReferences
                                        ._studentIdTable(db),
                                referencedColumn:
                                    $$CounselingSessionsTableTableReferences
                                        ._studentIdTable(db)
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

typedef $$CounselingSessionsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CounselingSessionsTableTable,
      CounselingSessionsTableData,
      $$CounselingSessionsTableTableFilterComposer,
      $$CounselingSessionsTableTableOrderingComposer,
      $$CounselingSessionsTableTableAnnotationComposer,
      $$CounselingSessionsTableTableCreateCompanionBuilder,
      $$CounselingSessionsTableTableUpdateCompanionBuilder,
      (CounselingSessionsTableData, $$CounselingSessionsTableTableReferences),
      CounselingSessionsTableData,
      PrefetchHooks Function({bool studentId})
    >;
typedef $$CumulativeRecordsTableTableCreateCompanionBuilder =
    CumulativeRecordsTableCompanion Function({
      required String id,
      required String studentId,
      Value<DateTime?> submittedAt,
      Value<String?> submittedTo,
      Value<bool> isComplete,
      Value<String?> missingFields,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$CumulativeRecordsTableTableUpdateCompanionBuilder =
    CumulativeRecordsTableCompanion Function({
      Value<String> id,
      Value<String> studentId,
      Value<DateTime?> submittedAt,
      Value<String?> submittedTo,
      Value<bool> isComplete,
      Value<String?> missingFields,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$CumulativeRecordsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $CumulativeRecordsTableTable,
          CumulativeRecordsTableData
        > {
  $$CumulativeRecordsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $StudentsTableTable _studentIdTable(_$AppDatabase db) =>
      db.studentsTable.createAlias(
        $_aliasNameGenerator(
          db.cumulativeRecordsTable.studentId,
          db.studentsTable.id,
        ),
      );

  $$StudentsTableTableProcessedTableManager get studentId {
    final $_column = $_itemColumn<String>('student_id')!;

    final manager = $$StudentsTableTableTableManager(
      $_db,
      $_db.studentsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_studentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CumulativeRecordsTableTableFilterComposer
    extends Composer<_$AppDatabase, $CumulativeRecordsTableTable> {
  $$CumulativeRecordsTableTableFilterComposer({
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

  ColumnFilters<DateTime> get submittedAt => $composableBuilder(
    column: $table.submittedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get submittedTo => $composableBuilder(
    column: $table.submittedTo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isComplete => $composableBuilder(
    column: $table.isComplete,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get missingFields => $composableBuilder(
    column: $table.missingFields,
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

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$StudentsTableTableFilterComposer get studentId {
    final $$StudentsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableFilterComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CumulativeRecordsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $CumulativeRecordsTableTable> {
  $$CumulativeRecordsTableTableOrderingComposer({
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

  ColumnOrderings<DateTime> get submittedAt => $composableBuilder(
    column: $table.submittedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get submittedTo => $composableBuilder(
    column: $table.submittedTo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isComplete => $composableBuilder(
    column: $table.isComplete,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get missingFields => $composableBuilder(
    column: $table.missingFields,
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

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$StudentsTableTableOrderingComposer get studentId {
    final $$StudentsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableOrderingComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CumulativeRecordsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $CumulativeRecordsTableTable> {
  $$CumulativeRecordsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get submittedAt => $composableBuilder(
    column: $table.submittedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get submittedTo => $composableBuilder(
    column: $table.submittedTo,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isComplete => $composableBuilder(
    column: $table.isComplete,
    builder: (column) => column,
  );

  GeneratedColumn<String> get missingFields => $composableBuilder(
    column: $table.missingFields,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$StudentsTableTableAnnotationComposer get studentId {
    final $$StudentsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CumulativeRecordsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CumulativeRecordsTableTable,
          CumulativeRecordsTableData,
          $$CumulativeRecordsTableTableFilterComposer,
          $$CumulativeRecordsTableTableOrderingComposer,
          $$CumulativeRecordsTableTableAnnotationComposer,
          $$CumulativeRecordsTableTableCreateCompanionBuilder,
          $$CumulativeRecordsTableTableUpdateCompanionBuilder,
          (CumulativeRecordsTableData, $$CumulativeRecordsTableTableReferences),
          CumulativeRecordsTableData,
          PrefetchHooks Function({bool studentId})
        > {
  $$CumulativeRecordsTableTableTableManager(
    _$AppDatabase db,
    $CumulativeRecordsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CumulativeRecordsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$CumulativeRecordsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$CumulativeRecordsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> studentId = const Value.absent(),
                Value<DateTime?> submittedAt = const Value.absent(),
                Value<String?> submittedTo = const Value.absent(),
                Value<bool> isComplete = const Value.absent(),
                Value<String?> missingFields = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CumulativeRecordsTableCompanion(
                id: id,
                studentId: studentId,
                submittedAt: submittedAt,
                submittedTo: submittedTo,
                isComplete: isComplete,
                missingFields: missingFields,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String studentId,
                Value<DateTime?> submittedAt = const Value.absent(),
                Value<String?> submittedTo = const Value.absent(),
                Value<bool> isComplete = const Value.absent(),
                Value<String?> missingFields = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CumulativeRecordsTableCompanion.insert(
                id: id,
                studentId: studentId,
                submittedAt: submittedAt,
                submittedTo: submittedTo,
                isComplete: isComplete,
                missingFields: missingFields,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CumulativeRecordsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({studentId = false}) {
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
                    if (studentId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.studentId,
                                referencedTable:
                                    $$CumulativeRecordsTableTableReferences
                                        ._studentIdTable(db),
                                referencedColumn:
                                    $$CumulativeRecordsTableTableReferences
                                        ._studentIdTable(db)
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

typedef $$CumulativeRecordsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CumulativeRecordsTableTable,
      CumulativeRecordsTableData,
      $$CumulativeRecordsTableTableFilterComposer,
      $$CumulativeRecordsTableTableOrderingComposer,
      $$CumulativeRecordsTableTableAnnotationComposer,
      $$CumulativeRecordsTableTableCreateCompanionBuilder,
      $$CumulativeRecordsTableTableUpdateCompanionBuilder,
      (CumulativeRecordsTableData, $$CumulativeRecordsTableTableReferences),
      CumulativeRecordsTableData,
      PrefetchHooks Function({bool studentId})
    >;
typedef $$AcademicRecordsTableTableCreateCompanionBuilder =
    AcademicRecordsTableCompanion Function({
      required String id,
      required String studentId,
      required String schoolYear,
      required String semester,
      required String yearLevel,
      Value<double?> gwa,
      Value<String> status,
      Value<bool> isProbationary,
      Value<int> unitsEnrolled,
      Value<int> unitsPassed,
      Value<String?> remarks,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$AcademicRecordsTableTableUpdateCompanionBuilder =
    AcademicRecordsTableCompanion Function({
      Value<String> id,
      Value<String> studentId,
      Value<String> schoolYear,
      Value<String> semester,
      Value<String> yearLevel,
      Value<double?> gwa,
      Value<String> status,
      Value<bool> isProbationary,
      Value<int> unitsEnrolled,
      Value<int> unitsPassed,
      Value<String?> remarks,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$AcademicRecordsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $AcademicRecordsTableTable,
          AcademicRecordsTableData
        > {
  $$AcademicRecordsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $StudentsTableTable _studentIdTable(_$AppDatabase db) =>
      db.studentsTable.createAlias(
        $_aliasNameGenerator(
          db.academicRecordsTable.studentId,
          db.studentsTable.id,
        ),
      );

  $$StudentsTableTableProcessedTableManager get studentId {
    final $_column = $_itemColumn<String>('student_id')!;

    final manager = $$StudentsTableTableTableManager(
      $_db,
      $_db.studentsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_studentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AcademicRecordsTableTableFilterComposer
    extends Composer<_$AppDatabase, $AcademicRecordsTableTable> {
  $$AcademicRecordsTableTableFilterComposer({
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

  ColumnFilters<String> get schoolYear => $composableBuilder(
    column: $table.schoolYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get semester => $composableBuilder(
    column: $table.semester,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get yearLevel => $composableBuilder(
    column: $table.yearLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get gwa => $composableBuilder(
    column: $table.gwa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isProbationary => $composableBuilder(
    column: $table.isProbationary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get unitsEnrolled => $composableBuilder(
    column: $table.unitsEnrolled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get unitsPassed => $composableBuilder(
    column: $table.unitsPassed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remarks => $composableBuilder(
    column: $table.remarks,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$StudentsTableTableFilterComposer get studentId {
    final $$StudentsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableFilterComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AcademicRecordsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $AcademicRecordsTableTable> {
  $$AcademicRecordsTableTableOrderingComposer({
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

  ColumnOrderings<String> get schoolYear => $composableBuilder(
    column: $table.schoolYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get semester => $composableBuilder(
    column: $table.semester,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get yearLevel => $composableBuilder(
    column: $table.yearLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get gwa => $composableBuilder(
    column: $table.gwa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isProbationary => $composableBuilder(
    column: $table.isProbationary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get unitsEnrolled => $composableBuilder(
    column: $table.unitsEnrolled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get unitsPassed => $composableBuilder(
    column: $table.unitsPassed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remarks => $composableBuilder(
    column: $table.remarks,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$StudentsTableTableOrderingComposer get studentId {
    final $$StudentsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableOrderingComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AcademicRecordsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $AcademicRecordsTableTable> {
  $$AcademicRecordsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get schoolYear => $composableBuilder(
    column: $table.schoolYear,
    builder: (column) => column,
  );

  GeneratedColumn<String> get semester =>
      $composableBuilder(column: $table.semester, builder: (column) => column);

  GeneratedColumn<String> get yearLevel =>
      $composableBuilder(column: $table.yearLevel, builder: (column) => column);

  GeneratedColumn<double> get gwa =>
      $composableBuilder(column: $table.gwa, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<bool> get isProbationary => $composableBuilder(
    column: $table.isProbationary,
    builder: (column) => column,
  );

  GeneratedColumn<int> get unitsEnrolled => $composableBuilder(
    column: $table.unitsEnrolled,
    builder: (column) => column,
  );

  GeneratedColumn<int> get unitsPassed => $composableBuilder(
    column: $table.unitsPassed,
    builder: (column) => column,
  );

  GeneratedColumn<String> get remarks =>
      $composableBuilder(column: $table.remarks, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$StudentsTableTableAnnotationComposer get studentId {
    final $$StudentsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AcademicRecordsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AcademicRecordsTableTable,
          AcademicRecordsTableData,
          $$AcademicRecordsTableTableFilterComposer,
          $$AcademicRecordsTableTableOrderingComposer,
          $$AcademicRecordsTableTableAnnotationComposer,
          $$AcademicRecordsTableTableCreateCompanionBuilder,
          $$AcademicRecordsTableTableUpdateCompanionBuilder,
          (AcademicRecordsTableData, $$AcademicRecordsTableTableReferences),
          AcademicRecordsTableData,
          PrefetchHooks Function({bool studentId})
        > {
  $$AcademicRecordsTableTableTableManager(
    _$AppDatabase db,
    $AcademicRecordsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AcademicRecordsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AcademicRecordsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$AcademicRecordsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> studentId = const Value.absent(),
                Value<String> schoolYear = const Value.absent(),
                Value<String> semester = const Value.absent(),
                Value<String> yearLevel = const Value.absent(),
                Value<double?> gwa = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<bool> isProbationary = const Value.absent(),
                Value<int> unitsEnrolled = const Value.absent(),
                Value<int> unitsPassed = const Value.absent(),
                Value<String?> remarks = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcademicRecordsTableCompanion(
                id: id,
                studentId: studentId,
                schoolYear: schoolYear,
                semester: semester,
                yearLevel: yearLevel,
                gwa: gwa,
                status: status,
                isProbationary: isProbationary,
                unitsEnrolled: unitsEnrolled,
                unitsPassed: unitsPassed,
                remarks: remarks,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String studentId,
                required String schoolYear,
                required String semester,
                required String yearLevel,
                Value<double?> gwa = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<bool> isProbationary = const Value.absent(),
                Value<int> unitsEnrolled = const Value.absent(),
                Value<int> unitsPassed = const Value.absent(),
                Value<String?> remarks = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcademicRecordsTableCompanion.insert(
                id: id,
                studentId: studentId,
                schoolYear: schoolYear,
                semester: semester,
                yearLevel: yearLevel,
                gwa: gwa,
                status: status,
                isProbationary: isProbationary,
                unitsEnrolled: unitsEnrolled,
                unitsPassed: unitsPassed,
                remarks: remarks,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$AcademicRecordsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({studentId = false}) {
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
                    if (studentId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.studentId,
                                referencedTable:
                                    $$AcademicRecordsTableTableReferences
                                        ._studentIdTable(db),
                                referencedColumn:
                                    $$AcademicRecordsTableTableReferences
                                        ._studentIdTable(db)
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

typedef $$AcademicRecordsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AcademicRecordsTableTable,
      AcademicRecordsTableData,
      $$AcademicRecordsTableTableFilterComposer,
      $$AcademicRecordsTableTableOrderingComposer,
      $$AcademicRecordsTableTableAnnotationComposer,
      $$AcademicRecordsTableTableCreateCompanionBuilder,
      $$AcademicRecordsTableTableUpdateCompanionBuilder,
      (AcademicRecordsTableData, $$AcademicRecordsTableTableReferences),
      AcademicRecordsTableData,
      PrefetchHooks Function({bool studentId})
    >;
typedef $$BackupSettingsTableTableCreateCompanionBuilder =
    BackupSettingsTableCompanion Function({
      required String id,
      required String schedule,
      Value<String> backupTime,
      Value<int> retentionDays,
      Value<String?> backupPath,
      Value<DateTime?> lastBackupAt,
      Value<String?> lastBackupFile,
      Value<bool> lastBackupSuccess,
      Value<String?> lastBackupError,
      Value<int> rowid,
    });
typedef $$BackupSettingsTableTableUpdateCompanionBuilder =
    BackupSettingsTableCompanion Function({
      Value<String> id,
      Value<String> schedule,
      Value<String> backupTime,
      Value<int> retentionDays,
      Value<String?> backupPath,
      Value<DateTime?> lastBackupAt,
      Value<String?> lastBackupFile,
      Value<bool> lastBackupSuccess,
      Value<String?> lastBackupError,
      Value<int> rowid,
    });

class $$BackupSettingsTableTableFilterComposer
    extends Composer<_$AppDatabase, $BackupSettingsTableTable> {
  $$BackupSettingsTableTableFilterComposer({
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

  ColumnFilters<String> get schedule => $composableBuilder(
    column: $table.schedule,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get backupTime => $composableBuilder(
    column: $table.backupTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get retentionDays => $composableBuilder(
    column: $table.retentionDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get backupPath => $composableBuilder(
    column: $table.backupPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastBackupAt => $composableBuilder(
    column: $table.lastBackupAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastBackupFile => $composableBuilder(
    column: $table.lastBackupFile,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get lastBackupSuccess => $composableBuilder(
    column: $table.lastBackupSuccess,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastBackupError => $composableBuilder(
    column: $table.lastBackupError,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BackupSettingsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $BackupSettingsTableTable> {
  $$BackupSettingsTableTableOrderingComposer({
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

  ColumnOrderings<String> get schedule => $composableBuilder(
    column: $table.schedule,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get backupTime => $composableBuilder(
    column: $table.backupTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get retentionDays => $composableBuilder(
    column: $table.retentionDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get backupPath => $composableBuilder(
    column: $table.backupPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastBackupAt => $composableBuilder(
    column: $table.lastBackupAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastBackupFile => $composableBuilder(
    column: $table.lastBackupFile,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get lastBackupSuccess => $composableBuilder(
    column: $table.lastBackupSuccess,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastBackupError => $composableBuilder(
    column: $table.lastBackupError,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BackupSettingsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $BackupSettingsTableTable> {
  $$BackupSettingsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get schedule =>
      $composableBuilder(column: $table.schedule, builder: (column) => column);

  GeneratedColumn<String> get backupTime => $composableBuilder(
    column: $table.backupTime,
    builder: (column) => column,
  );

  GeneratedColumn<int> get retentionDays => $composableBuilder(
    column: $table.retentionDays,
    builder: (column) => column,
  );

  GeneratedColumn<String> get backupPath => $composableBuilder(
    column: $table.backupPath,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastBackupAt => $composableBuilder(
    column: $table.lastBackupAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastBackupFile => $composableBuilder(
    column: $table.lastBackupFile,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get lastBackupSuccess => $composableBuilder(
    column: $table.lastBackupSuccess,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastBackupError => $composableBuilder(
    column: $table.lastBackupError,
    builder: (column) => column,
  );
}

class $$BackupSettingsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BackupSettingsTableTable,
          BackupSettingsTableData,
          $$BackupSettingsTableTableFilterComposer,
          $$BackupSettingsTableTableOrderingComposer,
          $$BackupSettingsTableTableAnnotationComposer,
          $$BackupSettingsTableTableCreateCompanionBuilder,
          $$BackupSettingsTableTableUpdateCompanionBuilder,
          (
            BackupSettingsTableData,
            BaseReferences<
              _$AppDatabase,
              $BackupSettingsTableTable,
              BackupSettingsTableData
            >,
          ),
          BackupSettingsTableData,
          PrefetchHooks Function()
        > {
  $$BackupSettingsTableTableTableManager(
    _$AppDatabase db,
    $BackupSettingsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BackupSettingsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BackupSettingsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$BackupSettingsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> schedule = const Value.absent(),
                Value<String> backupTime = const Value.absent(),
                Value<int> retentionDays = const Value.absent(),
                Value<String?> backupPath = const Value.absent(),
                Value<DateTime?> lastBackupAt = const Value.absent(),
                Value<String?> lastBackupFile = const Value.absent(),
                Value<bool> lastBackupSuccess = const Value.absent(),
                Value<String?> lastBackupError = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BackupSettingsTableCompanion(
                id: id,
                schedule: schedule,
                backupTime: backupTime,
                retentionDays: retentionDays,
                backupPath: backupPath,
                lastBackupAt: lastBackupAt,
                lastBackupFile: lastBackupFile,
                lastBackupSuccess: lastBackupSuccess,
                lastBackupError: lastBackupError,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String schedule,
                Value<String> backupTime = const Value.absent(),
                Value<int> retentionDays = const Value.absent(),
                Value<String?> backupPath = const Value.absent(),
                Value<DateTime?> lastBackupAt = const Value.absent(),
                Value<String?> lastBackupFile = const Value.absent(),
                Value<bool> lastBackupSuccess = const Value.absent(),
                Value<String?> lastBackupError = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BackupSettingsTableCompanion.insert(
                id: id,
                schedule: schedule,
                backupTime: backupTime,
                retentionDays: retentionDays,
                backupPath: backupPath,
                lastBackupAt: lastBackupAt,
                lastBackupFile: lastBackupFile,
                lastBackupSuccess: lastBackupSuccess,
                lastBackupError: lastBackupError,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BackupSettingsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BackupSettingsTableTable,
      BackupSettingsTableData,
      $$BackupSettingsTableTableFilterComposer,
      $$BackupSettingsTableTableOrderingComposer,
      $$BackupSettingsTableTableAnnotationComposer,
      $$BackupSettingsTableTableCreateCompanionBuilder,
      $$BackupSettingsTableTableUpdateCompanionBuilder,
      (
        BackupSettingsTableData,
        BaseReferences<
          _$AppDatabase,
          $BackupSettingsTableTable,
          BackupSettingsTableData
        >,
      ),
      BackupSettingsTableData,
      PrefetchHooks Function()
    >;
typedef $$AuditLogsTableTableCreateCompanionBuilder =
    AuditLogsTableCompanion Function({
      required String id,
      required String userId,
      required String action,
      required String entity,
      Value<String?> entityId,
      required String description,
      Value<String?> ipAddress,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$AuditLogsTableTableUpdateCompanionBuilder =
    AuditLogsTableCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> action,
      Value<String> entity,
      Value<String?> entityId,
      Value<String> description,
      Value<String?> ipAddress,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$AuditLogsTableTableFilterComposer
    extends Composer<_$AppDatabase, $AuditLogsTableTable> {
  $$AuditLogsTableTableFilterComposer({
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

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get action => $composableBuilder(
    column: $table.action,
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

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ipAddress => $composableBuilder(
    column: $table.ipAddress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AuditLogsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $AuditLogsTableTable> {
  $$AuditLogsTableTableOrderingComposer({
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

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get action => $composableBuilder(
    column: $table.action,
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

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ipAddress => $composableBuilder(
    column: $table.ipAddress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AuditLogsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $AuditLogsTableTable> {
  $$AuditLogsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get action =>
      $composableBuilder(column: $table.action, builder: (column) => column);

  GeneratedColumn<String> get entity =>
      $composableBuilder(column: $table.entity, builder: (column) => column);

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ipAddress =>
      $composableBuilder(column: $table.ipAddress, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$AuditLogsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AuditLogsTableTable,
          AuditLogsTableData,
          $$AuditLogsTableTableFilterComposer,
          $$AuditLogsTableTableOrderingComposer,
          $$AuditLogsTableTableAnnotationComposer,
          $$AuditLogsTableTableCreateCompanionBuilder,
          $$AuditLogsTableTableUpdateCompanionBuilder,
          (
            AuditLogsTableData,
            BaseReferences<
              _$AppDatabase,
              $AuditLogsTableTable,
              AuditLogsTableData
            >,
          ),
          AuditLogsTableData,
          PrefetchHooks Function()
        > {
  $$AuditLogsTableTableTableManager(
    _$AppDatabase db,
    $AuditLogsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AuditLogsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AuditLogsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AuditLogsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> action = const Value.absent(),
                Value<String> entity = const Value.absent(),
                Value<String?> entityId = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String?> ipAddress = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AuditLogsTableCompanion(
                id: id,
                userId: userId,
                action: action,
                entity: entity,
                entityId: entityId,
                description: description,
                ipAddress: ipAddress,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String action,
                required String entity,
                Value<String?> entityId = const Value.absent(),
                required String description,
                Value<String?> ipAddress = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AuditLogsTableCompanion.insert(
                id: id,
                userId: userId,
                action: action,
                entity: entity,
                entityId: entityId,
                description: description,
                ipAddress: ipAddress,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AuditLogsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AuditLogsTableTable,
      AuditLogsTableData,
      $$AuditLogsTableTableFilterComposer,
      $$AuditLogsTableTableOrderingComposer,
      $$AuditLogsTableTableAnnotationComposer,
      $$AuditLogsTableTableCreateCompanionBuilder,
      $$AuditLogsTableTableUpdateCompanionBuilder,
      (
        AuditLogsTableData,
        BaseReferences<_$AppDatabase, $AuditLogsTableTable, AuditLogsTableData>,
      ),
      AuditLogsTableData,
      PrefetchHooks Function()
    >;
typedef $$MedicalHistoryTableTableCreateCompanionBuilder =
    MedicalHistoryTableCompanion Function({
      required String id,
      required String studentId,
      Value<String?> illnesses,
      Value<String?> medications,
      Value<String?> allergies,
      Value<String?> conditions,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$MedicalHistoryTableTableUpdateCompanionBuilder =
    MedicalHistoryTableCompanion Function({
      Value<String> id,
      Value<String> studentId,
      Value<String?> illnesses,
      Value<String?> medications,
      Value<String?> allergies,
      Value<String?> conditions,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$MedicalHistoryTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $MedicalHistoryTableTable,
          MedicalHistoryTableData
        > {
  $$MedicalHistoryTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $StudentsTableTable _studentIdTable(_$AppDatabase db) =>
      db.studentsTable.createAlias(
        $_aliasNameGenerator(
          db.medicalHistoryTable.studentId,
          db.studentsTable.id,
        ),
      );

  $$StudentsTableTableProcessedTableManager get studentId {
    final $_column = $_itemColumn<String>('student_id')!;

    final manager = $$StudentsTableTableTableManager(
      $_db,
      $_db.studentsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_studentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MedicalHistoryTableTableFilterComposer
    extends Composer<_$AppDatabase, $MedicalHistoryTableTable> {
  $$MedicalHistoryTableTableFilterComposer({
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

  ColumnFilters<String> get illnesses => $composableBuilder(
    column: $table.illnesses,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get medications => $composableBuilder(
    column: $table.medications,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get allergies => $composableBuilder(
    column: $table.allergies,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get conditions => $composableBuilder(
    column: $table.conditions,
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

  $$StudentsTableTableFilterComposer get studentId {
    final $$StudentsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableFilterComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MedicalHistoryTableTableOrderingComposer
    extends Composer<_$AppDatabase, $MedicalHistoryTableTable> {
  $$MedicalHistoryTableTableOrderingComposer({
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

  ColumnOrderings<String> get illnesses => $composableBuilder(
    column: $table.illnesses,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get medications => $composableBuilder(
    column: $table.medications,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get allergies => $composableBuilder(
    column: $table.allergies,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get conditions => $composableBuilder(
    column: $table.conditions,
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

  $$StudentsTableTableOrderingComposer get studentId {
    final $$StudentsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableOrderingComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MedicalHistoryTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $MedicalHistoryTableTable> {
  $$MedicalHistoryTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get illnesses =>
      $composableBuilder(column: $table.illnesses, builder: (column) => column);

  GeneratedColumn<String> get medications => $composableBuilder(
    column: $table.medications,
    builder: (column) => column,
  );

  GeneratedColumn<String> get allergies =>
      $composableBuilder(column: $table.allergies, builder: (column) => column);

  GeneratedColumn<String> get conditions => $composableBuilder(
    column: $table.conditions,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$StudentsTableTableAnnotationComposer get studentId {
    final $$StudentsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.studentsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.studentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MedicalHistoryTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MedicalHistoryTableTable,
          MedicalHistoryTableData,
          $$MedicalHistoryTableTableFilterComposer,
          $$MedicalHistoryTableTableOrderingComposer,
          $$MedicalHistoryTableTableAnnotationComposer,
          $$MedicalHistoryTableTableCreateCompanionBuilder,
          $$MedicalHistoryTableTableUpdateCompanionBuilder,
          (MedicalHistoryTableData, $$MedicalHistoryTableTableReferences),
          MedicalHistoryTableData,
          PrefetchHooks Function({bool studentId})
        > {
  $$MedicalHistoryTableTableTableManager(
    _$AppDatabase db,
    $MedicalHistoryTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MedicalHistoryTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MedicalHistoryTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MedicalHistoryTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> studentId = const Value.absent(),
                Value<String?> illnesses = const Value.absent(),
                Value<String?> medications = const Value.absent(),
                Value<String?> allergies = const Value.absent(),
                Value<String?> conditions = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MedicalHistoryTableCompanion(
                id: id,
                studentId: studentId,
                illnesses: illnesses,
                medications: medications,
                allergies: allergies,
                conditions: conditions,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String studentId,
                Value<String?> illnesses = const Value.absent(),
                Value<String?> medications = const Value.absent(),
                Value<String?> allergies = const Value.absent(),
                Value<String?> conditions = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MedicalHistoryTableCompanion.insert(
                id: id,
                studentId: studentId,
                illnesses: illnesses,
                medications: medications,
                allergies: allergies,
                conditions: conditions,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$MedicalHistoryTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({studentId = false}) {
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
                    if (studentId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.studentId,
                                referencedTable:
                                    $$MedicalHistoryTableTableReferences
                                        ._studentIdTable(db),
                                referencedColumn:
                                    $$MedicalHistoryTableTableReferences
                                        ._studentIdTable(db)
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

typedef $$MedicalHistoryTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MedicalHistoryTableTable,
      MedicalHistoryTableData,
      $$MedicalHistoryTableTableFilterComposer,
      $$MedicalHistoryTableTableOrderingComposer,
      $$MedicalHistoryTableTableAnnotationComposer,
      $$MedicalHistoryTableTableCreateCompanionBuilder,
      $$MedicalHistoryTableTableUpdateCompanionBuilder,
      (MedicalHistoryTableData, $$MedicalHistoryTableTableReferences),
      MedicalHistoryTableData,
      PrefetchHooks Function({bool studentId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UsersTableTableTableManager get usersTable =>
      $$UsersTableTableTableManager(_db, _db.usersTable);
  $$StudentsTableTableTableManager get studentsTable =>
      $$StudentsTableTableTableManager(_db, _db.studentsTable);
  $$PsychologicalTestsTableTableTableManager get psychologicalTestsTable =>
      $$PsychologicalTestsTableTableTableManager(
        _db,
        _db.psychologicalTestsTable,
      );
  $$CounselingSessionsTableTableTableManager get counselingSessionsTable =>
      $$CounselingSessionsTableTableTableManager(
        _db,
        _db.counselingSessionsTable,
      );
  $$CumulativeRecordsTableTableTableManager get cumulativeRecordsTable =>
      $$CumulativeRecordsTableTableTableManager(
        _db,
        _db.cumulativeRecordsTable,
      );
  $$AcademicRecordsTableTableTableManager get academicRecordsTable =>
      $$AcademicRecordsTableTableTableManager(_db, _db.academicRecordsTable);
  $$BackupSettingsTableTableTableManager get backupSettingsTable =>
      $$BackupSettingsTableTableTableManager(_db, _db.backupSettingsTable);
  $$AuditLogsTableTableTableManager get auditLogsTable =>
      $$AuditLogsTableTableTableManager(_db, _db.auditLogsTable);
  $$MedicalHistoryTableTableTableManager get medicalHistoryTable =>
      $$MedicalHistoryTableTableTableManager(_db, _db.medicalHistoryTable);
}
