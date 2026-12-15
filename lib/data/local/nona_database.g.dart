// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nona_database.dart';

// ignore_for_file: type=lint
class $LocalPlayerProfilesTable extends LocalPlayerProfiles
    with TableInfo<$LocalPlayerProfilesTable, LocalPlayerProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalPlayerProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountScopeMeta = const VerificationMeta(
    'accountScope',
  );
  @override
  late final GeneratedColumn<String> accountScope = GeneratedColumn<String>(
    'account_scope',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _avatarKeyMeta = const VerificationMeta(
    'avatarKey',
  );
  @override
  late final GeneratedColumn<String> avatarKey = GeneratedColumn<String>(
    'avatar_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _xpTotalMeta = const VerificationMeta(
    'xpTotal',
  );
  @override
  late final GeneratedColumn<int> xpTotal = GeneratedColumn<int>(
    'xp_total',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  @override
  late final GeneratedColumn<int> level = GeneratedColumn<int>(
    'level',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _loginStreakMeta = const VerificationMeta(
    'loginStreak',
  );
  @override
  late final GeneratedColumn<int> loginStreak = GeneratedColumn<int>(
    'login_streak',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastLoginDateMeta = const VerificationMeta(
    'lastLoginDate',
  );
  @override
  late final GeneratedColumn<String> lastLoginDate = GeneratedColumn<String>(
    'last_login_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _preferencesJsonMeta = const VerificationMeta(
    'preferencesJson',
  );
  @override
  late final GeneratedColumn<String> preferencesJson = GeneratedColumn<String>(
    'preferences_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _subscriptionTierMeta = const VerificationMeta(
    'subscriptionTier',
  );
  @override
  late final GeneratedColumn<String> subscriptionTier = GeneratedColumn<String>(
    'subscription_tier',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('free'),
  );
  static const VerificationMeta _subscriptionExpiresAtMeta =
      const VerificationMeta('subscriptionExpiresAt');
  @override
  late final GeneratedColumn<DateTime> subscriptionExpiresAt =
      GeneratedColumn<DateTime>(
        'subscription_expires_at',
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
    accountScope,
    displayName,
    avatarKey,
    xpTotal,
    level,
    loginStreak,
    lastLoginDate,
    preferencesJson,
    subscriptionTier,
    subscriptionExpiresAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_player_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalPlayerProfile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_scope')) {
      context.handle(
        _accountScopeMeta,
        accountScope.isAcceptableOrUnknown(
          data['account_scope']!,
          _accountScopeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_accountScopeMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    }
    if (data.containsKey('avatar_key')) {
      context.handle(
        _avatarKeyMeta,
        avatarKey.isAcceptableOrUnknown(data['avatar_key']!, _avatarKeyMeta),
      );
    }
    if (data.containsKey('xp_total')) {
      context.handle(
        _xpTotalMeta,
        xpTotal.isAcceptableOrUnknown(data['xp_total']!, _xpTotalMeta),
      );
    }
    if (data.containsKey('level')) {
      context.handle(
        _levelMeta,
        level.isAcceptableOrUnknown(data['level']!, _levelMeta),
      );
    }
    if (data.containsKey('login_streak')) {
      context.handle(
        _loginStreakMeta,
        loginStreak.isAcceptableOrUnknown(
          data['login_streak']!,
          _loginStreakMeta,
        ),
      );
    }
    if (data.containsKey('last_login_date')) {
      context.handle(
        _lastLoginDateMeta,
        lastLoginDate.isAcceptableOrUnknown(
          data['last_login_date']!,
          _lastLoginDateMeta,
        ),
      );
    }
    if (data.containsKey('preferences_json')) {
      context.handle(
        _preferencesJsonMeta,
        preferencesJson.isAcceptableOrUnknown(
          data['preferences_json']!,
          _preferencesJsonMeta,
        ),
      );
    }
    if (data.containsKey('subscription_tier')) {
      context.handle(
        _subscriptionTierMeta,
        subscriptionTier.isAcceptableOrUnknown(
          data['subscription_tier']!,
          _subscriptionTierMeta,
        ),
      );
    }
    if (data.containsKey('subscription_expires_at')) {
      context.handle(
        _subscriptionExpiresAtMeta,
        subscriptionExpiresAt.isAcceptableOrUnknown(
          data['subscription_expires_at']!,
          _subscriptionExpiresAtMeta,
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
  Set<GeneratedColumn> get $primaryKey => {accountScope};
  @override
  LocalPlayerProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalPlayerProfile(
      accountScope: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_scope'],
      )!,
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      ),
      avatarKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}avatar_key'],
      ),
      xpTotal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}xp_total'],
      )!,
      level: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}level'],
      )!,
      loginStreak: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}login_streak'],
      )!,
      lastLoginDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_login_date'],
      ),
      preferencesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}preferences_json'],
      )!,
      subscriptionTier: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subscription_tier'],
      )!,
      subscriptionExpiresAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}subscription_expires_at'],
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
  $LocalPlayerProfilesTable createAlias(String alias) {
    return $LocalPlayerProfilesTable(attachedDatabase, alias);
  }
}

class LocalPlayerProfile extends DataClass
    implements Insertable<LocalPlayerProfile> {
  final String accountScope;
  final String? displayName;
  final String? avatarKey;
  final int xpTotal;
  final int level;
  final int loginStreak;
  final String? lastLoginDate;
  final String preferencesJson;
  final String subscriptionTier;
  final DateTime? subscriptionExpiresAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  const LocalPlayerProfile({
    required this.accountScope,
    this.displayName,
    this.avatarKey,
    required this.xpTotal,
    required this.level,
    required this.loginStreak,
    this.lastLoginDate,
    required this.preferencesJson,
    required this.subscriptionTier,
    this.subscriptionExpiresAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_scope'] = Variable<String>(accountScope);
    if (!nullToAbsent || displayName != null) {
      map['display_name'] = Variable<String>(displayName);
    }
    if (!nullToAbsent || avatarKey != null) {
      map['avatar_key'] = Variable<String>(avatarKey);
    }
    map['xp_total'] = Variable<int>(xpTotal);
    map['level'] = Variable<int>(level);
    map['login_streak'] = Variable<int>(loginStreak);
    if (!nullToAbsent || lastLoginDate != null) {
      map['last_login_date'] = Variable<String>(lastLoginDate);
    }
    map['preferences_json'] = Variable<String>(preferencesJson);
    map['subscription_tier'] = Variable<String>(subscriptionTier);
    if (!nullToAbsent || subscriptionExpiresAt != null) {
      map['subscription_expires_at'] = Variable<DateTime>(
        subscriptionExpiresAt,
      );
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  LocalPlayerProfilesCompanion toCompanion(bool nullToAbsent) {
    return LocalPlayerProfilesCompanion(
      accountScope: Value(accountScope),
      displayName: displayName == null && nullToAbsent
          ? const Value.absent()
          : Value(displayName),
      avatarKey: avatarKey == null && nullToAbsent
          ? const Value.absent()
          : Value(avatarKey),
      xpTotal: Value(xpTotal),
      level: Value(level),
      loginStreak: Value(loginStreak),
      lastLoginDate: lastLoginDate == null && nullToAbsent
          ? const Value.absent()
          : Value(lastLoginDate),
      preferencesJson: Value(preferencesJson),
      subscriptionTier: Value(subscriptionTier),
      subscriptionExpiresAt: subscriptionExpiresAt == null && nullToAbsent
          ? const Value.absent()
          : Value(subscriptionExpiresAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory LocalPlayerProfile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalPlayerProfile(
      accountScope: serializer.fromJson<String>(json['accountScope']),
      displayName: serializer.fromJson<String?>(json['displayName']),
      avatarKey: serializer.fromJson<String?>(json['avatarKey']),
      xpTotal: serializer.fromJson<int>(json['xpTotal']),
      level: serializer.fromJson<int>(json['level']),
      loginStreak: serializer.fromJson<int>(json['loginStreak']),
      lastLoginDate: serializer.fromJson<String?>(json['lastLoginDate']),
      preferencesJson: serializer.fromJson<String>(json['preferencesJson']),
      subscriptionTier: serializer.fromJson<String>(json['subscriptionTier']),
      subscriptionExpiresAt: serializer.fromJson<DateTime?>(
        json['subscriptionExpiresAt'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountScope': serializer.toJson<String>(accountScope),
      'displayName': serializer.toJson<String?>(displayName),
      'avatarKey': serializer.toJson<String?>(avatarKey),
      'xpTotal': serializer.toJson<int>(xpTotal),
      'level': serializer.toJson<int>(level),
      'loginStreak': serializer.toJson<int>(loginStreak),
      'lastLoginDate': serializer.toJson<String?>(lastLoginDate),
      'preferencesJson': serializer.toJson<String>(preferencesJson),
      'subscriptionTier': serializer.toJson<String>(subscriptionTier),
      'subscriptionExpiresAt': serializer.toJson<DateTime?>(
        subscriptionExpiresAt,
      ),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  LocalPlayerProfile copyWith({
    String? accountScope,
    Value<String?> displayName = const Value.absent(),
    Value<String?> avatarKey = const Value.absent(),
    int? xpTotal,
    int? level,
    int? loginStreak,
    Value<String?> lastLoginDate = const Value.absent(),
    String? preferencesJson,
    String? subscriptionTier,
    Value<DateTime?> subscriptionExpiresAt = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => LocalPlayerProfile(
    accountScope: accountScope ?? this.accountScope,
    displayName: displayName.present ? displayName.value : this.displayName,
    avatarKey: avatarKey.present ? avatarKey.value : this.avatarKey,
    xpTotal: xpTotal ?? this.xpTotal,
    level: level ?? this.level,
    loginStreak: loginStreak ?? this.loginStreak,
    lastLoginDate: lastLoginDate.present
        ? lastLoginDate.value
        : this.lastLoginDate,
    preferencesJson: preferencesJson ?? this.preferencesJson,
    subscriptionTier: subscriptionTier ?? this.subscriptionTier,
    subscriptionExpiresAt: subscriptionExpiresAt.present
        ? subscriptionExpiresAt.value
        : this.subscriptionExpiresAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  LocalPlayerProfile copyWithCompanion(LocalPlayerProfilesCompanion data) {
    return LocalPlayerProfile(
      accountScope: data.accountScope.present
          ? data.accountScope.value
          : this.accountScope,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      avatarKey: data.avatarKey.present ? data.avatarKey.value : this.avatarKey,
      xpTotal: data.xpTotal.present ? data.xpTotal.value : this.xpTotal,
      level: data.level.present ? data.level.value : this.level,
      loginStreak: data.loginStreak.present
          ? data.loginStreak.value
          : this.loginStreak,
      lastLoginDate: data.lastLoginDate.present
          ? data.lastLoginDate.value
          : this.lastLoginDate,
      preferencesJson: data.preferencesJson.present
          ? data.preferencesJson.value
          : this.preferencesJson,
      subscriptionTier: data.subscriptionTier.present
          ? data.subscriptionTier.value
          : this.subscriptionTier,
      subscriptionExpiresAt: data.subscriptionExpiresAt.present
          ? data.subscriptionExpiresAt.value
          : this.subscriptionExpiresAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalPlayerProfile(')
          ..write('accountScope: $accountScope, ')
          ..write('displayName: $displayName, ')
          ..write('avatarKey: $avatarKey, ')
          ..write('xpTotal: $xpTotal, ')
          ..write('level: $level, ')
          ..write('loginStreak: $loginStreak, ')
          ..write('lastLoginDate: $lastLoginDate, ')
          ..write('preferencesJson: $preferencesJson, ')
          ..write('subscriptionTier: $subscriptionTier, ')
          ..write('subscriptionExpiresAt: $subscriptionExpiresAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    accountScope,
    displayName,
    avatarKey,
    xpTotal,
    level,
    loginStreak,
    lastLoginDate,
    preferencesJson,
    subscriptionTier,
    subscriptionExpiresAt,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalPlayerProfile &&
          other.accountScope == this.accountScope &&
          other.displayName == this.displayName &&
          other.avatarKey == this.avatarKey &&
          other.xpTotal == this.xpTotal &&
          other.level == this.level &&
          other.loginStreak == this.loginStreak &&
          other.lastLoginDate == this.lastLoginDate &&
          other.preferencesJson == this.preferencesJson &&
          other.subscriptionTier == this.subscriptionTier &&
          other.subscriptionExpiresAt == this.subscriptionExpiresAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class LocalPlayerProfilesCompanion extends UpdateCompanion<LocalPlayerProfile> {
  final Value<String> accountScope;
  final Value<String?> displayName;
  final Value<String?> avatarKey;
  final Value<int> xpTotal;
  final Value<int> level;
  final Value<int> loginStreak;
  final Value<String?> lastLoginDate;
  final Value<String> preferencesJson;
  final Value<String> subscriptionTier;
  final Value<DateTime?> subscriptionExpiresAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const LocalPlayerProfilesCompanion({
    this.accountScope = const Value.absent(),
    this.displayName = const Value.absent(),
    this.avatarKey = const Value.absent(),
    this.xpTotal = const Value.absent(),
    this.level = const Value.absent(),
    this.loginStreak = const Value.absent(),
    this.lastLoginDate = const Value.absent(),
    this.preferencesJson = const Value.absent(),
    this.subscriptionTier = const Value.absent(),
    this.subscriptionExpiresAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalPlayerProfilesCompanion.insert({
    required String accountScope,
    this.displayName = const Value.absent(),
    this.avatarKey = const Value.absent(),
    this.xpTotal = const Value.absent(),
    this.level = const Value.absent(),
    this.loginStreak = const Value.absent(),
    this.lastLoginDate = const Value.absent(),
    this.preferencesJson = const Value.absent(),
    this.subscriptionTier = const Value.absent(),
    this.subscriptionExpiresAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : accountScope = Value(accountScope);
  static Insertable<LocalPlayerProfile> custom({
    Expression<String>? accountScope,
    Expression<String>? displayName,
    Expression<String>? avatarKey,
    Expression<int>? xpTotal,
    Expression<int>? level,
    Expression<int>? loginStreak,
    Expression<String>? lastLoginDate,
    Expression<String>? preferencesJson,
    Expression<String>? subscriptionTier,
    Expression<DateTime>? subscriptionExpiresAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountScope != null) 'account_scope': accountScope,
      if (displayName != null) 'display_name': displayName,
      if (avatarKey != null) 'avatar_key': avatarKey,
      if (xpTotal != null) 'xp_total': xpTotal,
      if (level != null) 'level': level,
      if (loginStreak != null) 'login_streak': loginStreak,
      if (lastLoginDate != null) 'last_login_date': lastLoginDate,
      if (preferencesJson != null) 'preferences_json': preferencesJson,
      if (subscriptionTier != null) 'subscription_tier': subscriptionTier,
      if (subscriptionExpiresAt != null)
        'subscription_expires_at': subscriptionExpiresAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalPlayerProfilesCompanion copyWith({
    Value<String>? accountScope,
    Value<String?>? displayName,
    Value<String?>? avatarKey,
    Value<int>? xpTotal,
    Value<int>? level,
    Value<int>? loginStreak,
    Value<String?>? lastLoginDate,
    Value<String>? preferencesJson,
    Value<String>? subscriptionTier,
    Value<DateTime?>? subscriptionExpiresAt,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return LocalPlayerProfilesCompanion(
      accountScope: accountScope ?? this.accountScope,
      displayName: displayName ?? this.displayName,
      avatarKey: avatarKey ?? this.avatarKey,
      xpTotal: xpTotal ?? this.xpTotal,
      level: level ?? this.level,
      loginStreak: loginStreak ?? this.loginStreak,
      lastLoginDate: lastLoginDate ?? this.lastLoginDate,
      preferencesJson: preferencesJson ?? this.preferencesJson,
      subscriptionTier: subscriptionTier ?? this.subscriptionTier,
      subscriptionExpiresAt:
          subscriptionExpiresAt ?? this.subscriptionExpiresAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountScope.present) {
      map['account_scope'] = Variable<String>(accountScope.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (avatarKey.present) {
      map['avatar_key'] = Variable<String>(avatarKey.value);
    }
    if (xpTotal.present) {
      map['xp_total'] = Variable<int>(xpTotal.value);
    }
    if (level.present) {
      map['level'] = Variable<int>(level.value);
    }
    if (loginStreak.present) {
      map['login_streak'] = Variable<int>(loginStreak.value);
    }
    if (lastLoginDate.present) {
      map['last_login_date'] = Variable<String>(lastLoginDate.value);
    }
    if (preferencesJson.present) {
      map['preferences_json'] = Variable<String>(preferencesJson.value);
    }
    if (subscriptionTier.present) {
      map['subscription_tier'] = Variable<String>(subscriptionTier.value);
    }
    if (subscriptionExpiresAt.present) {
      map['subscription_expires_at'] = Variable<DateTime>(
        subscriptionExpiresAt.value,
      );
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
    return (StringBuffer('LocalPlayerProfilesCompanion(')
          ..write('accountScope: $accountScope, ')
          ..write('displayName: $displayName, ')
          ..write('avatarKey: $avatarKey, ')
          ..write('xpTotal: $xpTotal, ')
          ..write('level: $level, ')
          ..write('loginStreak: $loginStreak, ')
          ..write('lastLoginDate: $lastLoginDate, ')
          ..write('preferencesJson: $preferencesJson, ')
          ..write('subscriptionTier: $subscriptionTier, ')
          ..write('subscriptionExpiresAt: $subscriptionExpiresAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalPlayerStatsTable extends LocalPlayerStats
    with TableInfo<$LocalPlayerStatsTable, LocalPlayerStat> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalPlayerStatsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountScopeMeta = const VerificationMeta(
    'accountScope',
  );
  @override
  late final GeneratedColumn<String> accountScope = GeneratedColumn<String>(
    'account_scope',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _difficultyMeta = const VerificationMeta(
    'difficulty',
  );
  @override
  late final GeneratedColumn<String> difficulty = GeneratedColumn<String>(
    'difficulty',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gamesStartedMeta = const VerificationMeta(
    'gamesStarted',
  );
  @override
  late final GeneratedColumn<int> gamesStarted = GeneratedColumn<int>(
    'games_started',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _gamesWonMeta = const VerificationMeta(
    'gamesWon',
  );
  @override
  late final GeneratedColumn<int> gamesWon = GeneratedColumn<int>(
    'games_won',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _gamesLostMeta = const VerificationMeta(
    'gamesLost',
  );
  @override
  late final GeneratedColumn<int> gamesLost = GeneratedColumn<int>(
    'games_lost',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _bestTimeSecondsMeta = const VerificationMeta(
    'bestTimeSeconds',
  );
  @override
  late final GeneratedColumn<int> bestTimeSeconds = GeneratedColumn<int>(
    'best_time_seconds',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _averageTimeSecondsMeta =
      const VerificationMeta('averageTimeSeconds');
  @override
  late final GeneratedColumn<int> averageTimeSeconds = GeneratedColumn<int>(
    'average_time_seconds',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currentStreakMeta = const VerificationMeta(
    'currentStreak',
  );
  @override
  late final GeneratedColumn<int> currentStreak = GeneratedColumn<int>(
    'current_streak',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _bestStreakMeta = const VerificationMeta(
    'bestStreak',
  );
  @override
  late final GeneratedColumn<int> bestStreak = GeneratedColumn<int>(
    'best_streak',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _perfectGamesMeta = const VerificationMeta(
    'perfectGames',
  );
  @override
  late final GeneratedColumn<int> perfectGames = GeneratedColumn<int>(
    'perfect_games',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _noHintWinsMeta = const VerificationMeta(
    'noHintWins',
  );
  @override
  late final GeneratedColumn<int> noHintWins = GeneratedColumn<int>(
    'no_hint_wins',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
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
    accountScope,
    difficulty,
    gamesStarted,
    gamesWon,
    gamesLost,
    bestTimeSeconds,
    averageTimeSeconds,
    currentStreak,
    bestStreak,
    perfectGames,
    noHintWins,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_player_stats';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalPlayerStat> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_scope')) {
      context.handle(
        _accountScopeMeta,
        accountScope.isAcceptableOrUnknown(
          data['account_scope']!,
          _accountScopeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_accountScopeMeta);
    }
    if (data.containsKey('difficulty')) {
      context.handle(
        _difficultyMeta,
        difficulty.isAcceptableOrUnknown(data['difficulty']!, _difficultyMeta),
      );
    } else if (isInserting) {
      context.missing(_difficultyMeta);
    }
    if (data.containsKey('games_started')) {
      context.handle(
        _gamesStartedMeta,
        gamesStarted.isAcceptableOrUnknown(
          data['games_started']!,
          _gamesStartedMeta,
        ),
      );
    }
    if (data.containsKey('games_won')) {
      context.handle(
        _gamesWonMeta,
        gamesWon.isAcceptableOrUnknown(data['games_won']!, _gamesWonMeta),
      );
    }
    if (data.containsKey('games_lost')) {
      context.handle(
        _gamesLostMeta,
        gamesLost.isAcceptableOrUnknown(data['games_lost']!, _gamesLostMeta),
      );
    }
    if (data.containsKey('best_time_seconds')) {
      context.handle(
        _bestTimeSecondsMeta,
        bestTimeSeconds.isAcceptableOrUnknown(
          data['best_time_seconds']!,
          _bestTimeSecondsMeta,
        ),
      );
    }
    if (data.containsKey('average_time_seconds')) {
      context.handle(
        _averageTimeSecondsMeta,
        averageTimeSeconds.isAcceptableOrUnknown(
          data['average_time_seconds']!,
          _averageTimeSecondsMeta,
        ),
      );
    }
    if (data.containsKey('current_streak')) {
      context.handle(
        _currentStreakMeta,
        currentStreak.isAcceptableOrUnknown(
          data['current_streak']!,
          _currentStreakMeta,
        ),
      );
    }
    if (data.containsKey('best_streak')) {
      context.handle(
        _bestStreakMeta,
        bestStreak.isAcceptableOrUnknown(data['best_streak']!, _bestStreakMeta),
      );
    }
    if (data.containsKey('perfect_games')) {
      context.handle(
        _perfectGamesMeta,
        perfectGames.isAcceptableOrUnknown(
          data['perfect_games']!,
          _perfectGamesMeta,
        ),
      );
    }
    if (data.containsKey('no_hint_wins')) {
      context.handle(
        _noHintWinsMeta,
        noHintWins.isAcceptableOrUnknown(
          data['no_hint_wins']!,
          _noHintWinsMeta,
        ),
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
  Set<GeneratedColumn> get $primaryKey => {accountScope, difficulty};
  @override
  LocalPlayerStat map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalPlayerStat(
      accountScope: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_scope'],
      )!,
      difficulty: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}difficulty'],
      )!,
      gamesStarted: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}games_started'],
      )!,
      gamesWon: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}games_won'],
      )!,
      gamesLost: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}games_lost'],
      )!,
      bestTimeSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}best_time_seconds'],
      ),
      averageTimeSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}average_time_seconds'],
      ),
      currentStreak: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_streak'],
      )!,
      bestStreak: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}best_streak'],
      )!,
      perfectGames: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}perfect_games'],
      )!,
      noHintWins: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}no_hint_wins'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $LocalPlayerStatsTable createAlias(String alias) {
    return $LocalPlayerStatsTable(attachedDatabase, alias);
  }
}

class LocalPlayerStat extends DataClass implements Insertable<LocalPlayerStat> {
  final String accountScope;
  final String difficulty;
  final int gamesStarted;
  final int gamesWon;
  final int gamesLost;
  final int? bestTimeSeconds;
  final int? averageTimeSeconds;
  final int currentStreak;
  final int bestStreak;
  final int perfectGames;
  final int noHintWins;
  final DateTime updatedAt;
  const LocalPlayerStat({
    required this.accountScope,
    required this.difficulty,
    required this.gamesStarted,
    required this.gamesWon,
    required this.gamesLost,
    this.bestTimeSeconds,
    this.averageTimeSeconds,
    required this.currentStreak,
    required this.bestStreak,
    required this.perfectGames,
    required this.noHintWins,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_scope'] = Variable<String>(accountScope);
    map['difficulty'] = Variable<String>(difficulty);
    map['games_started'] = Variable<int>(gamesStarted);
    map['games_won'] = Variable<int>(gamesWon);
    map['games_lost'] = Variable<int>(gamesLost);
    if (!nullToAbsent || bestTimeSeconds != null) {
      map['best_time_seconds'] = Variable<int>(bestTimeSeconds);
    }
    if (!nullToAbsent || averageTimeSeconds != null) {
      map['average_time_seconds'] = Variable<int>(averageTimeSeconds);
    }
    map['current_streak'] = Variable<int>(currentStreak);
    map['best_streak'] = Variable<int>(bestStreak);
    map['perfect_games'] = Variable<int>(perfectGames);
    map['no_hint_wins'] = Variable<int>(noHintWins);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  LocalPlayerStatsCompanion toCompanion(bool nullToAbsent) {
    return LocalPlayerStatsCompanion(
      accountScope: Value(accountScope),
      difficulty: Value(difficulty),
      gamesStarted: Value(gamesStarted),
      gamesWon: Value(gamesWon),
      gamesLost: Value(gamesLost),
      bestTimeSeconds: bestTimeSeconds == null && nullToAbsent
          ? const Value.absent()
          : Value(bestTimeSeconds),
      averageTimeSeconds: averageTimeSeconds == null && nullToAbsent
          ? const Value.absent()
          : Value(averageTimeSeconds),
      currentStreak: Value(currentStreak),
      bestStreak: Value(bestStreak),
      perfectGames: Value(perfectGames),
      noHintWins: Value(noHintWins),
      updatedAt: Value(updatedAt),
    );
  }

  factory LocalPlayerStat.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalPlayerStat(
      accountScope: serializer.fromJson<String>(json['accountScope']),
      difficulty: serializer.fromJson<String>(json['difficulty']),
      gamesStarted: serializer.fromJson<int>(json['gamesStarted']),
      gamesWon: serializer.fromJson<int>(json['gamesWon']),
      gamesLost: serializer.fromJson<int>(json['gamesLost']),
      bestTimeSeconds: serializer.fromJson<int?>(json['bestTimeSeconds']),
      averageTimeSeconds: serializer.fromJson<int?>(json['averageTimeSeconds']),
      currentStreak: serializer.fromJson<int>(json['currentStreak']),
      bestStreak: serializer.fromJson<int>(json['bestStreak']),
      perfectGames: serializer.fromJson<int>(json['perfectGames']),
      noHintWins: serializer.fromJson<int>(json['noHintWins']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountScope': serializer.toJson<String>(accountScope),
      'difficulty': serializer.toJson<String>(difficulty),
      'gamesStarted': serializer.toJson<int>(gamesStarted),
      'gamesWon': serializer.toJson<int>(gamesWon),
      'gamesLost': serializer.toJson<int>(gamesLost),
      'bestTimeSeconds': serializer.toJson<int?>(bestTimeSeconds),
      'averageTimeSeconds': serializer.toJson<int?>(averageTimeSeconds),
      'currentStreak': serializer.toJson<int>(currentStreak),
      'bestStreak': serializer.toJson<int>(bestStreak),
      'perfectGames': serializer.toJson<int>(perfectGames),
      'noHintWins': serializer.toJson<int>(noHintWins),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  LocalPlayerStat copyWith({
    String? accountScope,
    String? difficulty,
    int? gamesStarted,
    int? gamesWon,
    int? gamesLost,
    Value<int?> bestTimeSeconds = const Value.absent(),
    Value<int?> averageTimeSeconds = const Value.absent(),
    int? currentStreak,
    int? bestStreak,
    int? perfectGames,
    int? noHintWins,
    DateTime? updatedAt,
  }) => LocalPlayerStat(
    accountScope: accountScope ?? this.accountScope,
    difficulty: difficulty ?? this.difficulty,
    gamesStarted: gamesStarted ?? this.gamesStarted,
    gamesWon: gamesWon ?? this.gamesWon,
    gamesLost: gamesLost ?? this.gamesLost,
    bestTimeSeconds: bestTimeSeconds.present
        ? bestTimeSeconds.value
        : this.bestTimeSeconds,
    averageTimeSeconds: averageTimeSeconds.present
        ? averageTimeSeconds.value
        : this.averageTimeSeconds,
    currentStreak: currentStreak ?? this.currentStreak,
    bestStreak: bestStreak ?? this.bestStreak,
    perfectGames: perfectGames ?? this.perfectGames,
    noHintWins: noHintWins ?? this.noHintWins,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  LocalPlayerStat copyWithCompanion(LocalPlayerStatsCompanion data) {
    return LocalPlayerStat(
      accountScope: data.accountScope.present
          ? data.accountScope.value
          : this.accountScope,
      difficulty: data.difficulty.present
          ? data.difficulty.value
          : this.difficulty,
      gamesStarted: data.gamesStarted.present
          ? data.gamesStarted.value
          : this.gamesStarted,
      gamesWon: data.gamesWon.present ? data.gamesWon.value : this.gamesWon,
      gamesLost: data.gamesLost.present ? data.gamesLost.value : this.gamesLost,
      bestTimeSeconds: data.bestTimeSeconds.present
          ? data.bestTimeSeconds.value
          : this.bestTimeSeconds,
      averageTimeSeconds: data.averageTimeSeconds.present
          ? data.averageTimeSeconds.value
          : this.averageTimeSeconds,
      currentStreak: data.currentStreak.present
          ? data.currentStreak.value
          : this.currentStreak,
      bestStreak: data.bestStreak.present
          ? data.bestStreak.value
          : this.bestStreak,
      perfectGames: data.perfectGames.present
          ? data.perfectGames.value
          : this.perfectGames,
      noHintWins: data.noHintWins.present
          ? data.noHintWins.value
          : this.noHintWins,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalPlayerStat(')
          ..write('accountScope: $accountScope, ')
          ..write('difficulty: $difficulty, ')
          ..write('gamesStarted: $gamesStarted, ')
          ..write('gamesWon: $gamesWon, ')
          ..write('gamesLost: $gamesLost, ')
          ..write('bestTimeSeconds: $bestTimeSeconds, ')
          ..write('averageTimeSeconds: $averageTimeSeconds, ')
          ..write('currentStreak: $currentStreak, ')
          ..write('bestStreak: $bestStreak, ')
          ..write('perfectGames: $perfectGames, ')
          ..write('noHintWins: $noHintWins, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    accountScope,
    difficulty,
    gamesStarted,
    gamesWon,
    gamesLost,
    bestTimeSeconds,
    averageTimeSeconds,
    currentStreak,
    bestStreak,
    perfectGames,
    noHintWins,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalPlayerStat &&
          other.accountScope == this.accountScope &&
          other.difficulty == this.difficulty &&
          other.gamesStarted == this.gamesStarted &&
          other.gamesWon == this.gamesWon &&
          other.gamesLost == this.gamesLost &&
          other.bestTimeSeconds == this.bestTimeSeconds &&
          other.averageTimeSeconds == this.averageTimeSeconds &&
          other.currentStreak == this.currentStreak &&
          other.bestStreak == this.bestStreak &&
          other.perfectGames == this.perfectGames &&
          other.noHintWins == this.noHintWins &&
          other.updatedAt == this.updatedAt);
}

class LocalPlayerStatsCompanion extends UpdateCompanion<LocalPlayerStat> {
  final Value<String> accountScope;
  final Value<String> difficulty;
  final Value<int> gamesStarted;
  final Value<int> gamesWon;
  final Value<int> gamesLost;
  final Value<int?> bestTimeSeconds;
  final Value<int?> averageTimeSeconds;
  final Value<int> currentStreak;
  final Value<int> bestStreak;
  final Value<int> perfectGames;
  final Value<int> noHintWins;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const LocalPlayerStatsCompanion({
    this.accountScope = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.gamesStarted = const Value.absent(),
    this.gamesWon = const Value.absent(),
    this.gamesLost = const Value.absent(),
    this.bestTimeSeconds = const Value.absent(),
    this.averageTimeSeconds = const Value.absent(),
    this.currentStreak = const Value.absent(),
    this.bestStreak = const Value.absent(),
    this.perfectGames = const Value.absent(),
    this.noHintWins = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalPlayerStatsCompanion.insert({
    required String accountScope,
    required String difficulty,
    this.gamesStarted = const Value.absent(),
    this.gamesWon = const Value.absent(),
    this.gamesLost = const Value.absent(),
    this.bestTimeSeconds = const Value.absent(),
    this.averageTimeSeconds = const Value.absent(),
    this.currentStreak = const Value.absent(),
    this.bestStreak = const Value.absent(),
    this.perfectGames = const Value.absent(),
    this.noHintWins = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : accountScope = Value(accountScope),
       difficulty = Value(difficulty);
  static Insertable<LocalPlayerStat> custom({
    Expression<String>? accountScope,
    Expression<String>? difficulty,
    Expression<int>? gamesStarted,
    Expression<int>? gamesWon,
    Expression<int>? gamesLost,
    Expression<int>? bestTimeSeconds,
    Expression<int>? averageTimeSeconds,
    Expression<int>? currentStreak,
    Expression<int>? bestStreak,
    Expression<int>? perfectGames,
    Expression<int>? noHintWins,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountScope != null) 'account_scope': accountScope,
      if (difficulty != null) 'difficulty': difficulty,
      if (gamesStarted != null) 'games_started': gamesStarted,
      if (gamesWon != null) 'games_won': gamesWon,
      if (gamesLost != null) 'games_lost': gamesLost,
      if (bestTimeSeconds != null) 'best_time_seconds': bestTimeSeconds,
      if (averageTimeSeconds != null)
        'average_time_seconds': averageTimeSeconds,
      if (currentStreak != null) 'current_streak': currentStreak,
      if (bestStreak != null) 'best_streak': bestStreak,
      if (perfectGames != null) 'perfect_games': perfectGames,
      if (noHintWins != null) 'no_hint_wins': noHintWins,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalPlayerStatsCompanion copyWith({
    Value<String>? accountScope,
    Value<String>? difficulty,
    Value<int>? gamesStarted,
    Value<int>? gamesWon,
    Value<int>? gamesLost,
    Value<int?>? bestTimeSeconds,
    Value<int?>? averageTimeSeconds,
    Value<int>? currentStreak,
    Value<int>? bestStreak,
    Value<int>? perfectGames,
    Value<int>? noHintWins,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return LocalPlayerStatsCompanion(
      accountScope: accountScope ?? this.accountScope,
      difficulty: difficulty ?? this.difficulty,
      gamesStarted: gamesStarted ?? this.gamesStarted,
      gamesWon: gamesWon ?? this.gamesWon,
      gamesLost: gamesLost ?? this.gamesLost,
      bestTimeSeconds: bestTimeSeconds ?? this.bestTimeSeconds,
      averageTimeSeconds: averageTimeSeconds ?? this.averageTimeSeconds,
      currentStreak: currentStreak ?? this.currentStreak,
      bestStreak: bestStreak ?? this.bestStreak,
      perfectGames: perfectGames ?? this.perfectGames,
      noHintWins: noHintWins ?? this.noHintWins,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountScope.present) {
      map['account_scope'] = Variable<String>(accountScope.value);
    }
    if (difficulty.present) {
      map['difficulty'] = Variable<String>(difficulty.value);
    }
    if (gamesStarted.present) {
      map['games_started'] = Variable<int>(gamesStarted.value);
    }
    if (gamesWon.present) {
      map['games_won'] = Variable<int>(gamesWon.value);
    }
    if (gamesLost.present) {
      map['games_lost'] = Variable<int>(gamesLost.value);
    }
    if (bestTimeSeconds.present) {
      map['best_time_seconds'] = Variable<int>(bestTimeSeconds.value);
    }
    if (averageTimeSeconds.present) {
      map['average_time_seconds'] = Variable<int>(averageTimeSeconds.value);
    }
    if (currentStreak.present) {
      map['current_streak'] = Variable<int>(currentStreak.value);
    }
    if (bestStreak.present) {
      map['best_streak'] = Variable<int>(bestStreak.value);
    }
    if (perfectGames.present) {
      map['perfect_games'] = Variable<int>(perfectGames.value);
    }
    if (noHintWins.present) {
      map['no_hint_wins'] = Variable<int>(noHintWins.value);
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
    return (StringBuffer('LocalPlayerStatsCompanion(')
          ..write('accountScope: $accountScope, ')
          ..write('difficulty: $difficulty, ')
          ..write('gamesStarted: $gamesStarted, ')
          ..write('gamesWon: $gamesWon, ')
          ..write('gamesLost: $gamesLost, ')
          ..write('bestTimeSeconds: $bestTimeSeconds, ')
          ..write('averageTimeSeconds: $averageTimeSeconds, ')
          ..write('currentStreak: $currentStreak, ')
          ..write('bestStreak: $bestStreak, ')
          ..write('perfectGames: $perfectGames, ')
          ..write('noHintWins: $noHintWins, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalPlayerBadgesTable extends LocalPlayerBadges
    with TableInfo<$LocalPlayerBadgesTable, LocalPlayerBadge> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalPlayerBadgesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountScopeMeta = const VerificationMeta(
    'accountScope',
  );
  @override
  late final GeneratedColumn<String> accountScope = GeneratedColumn<String>(
    'account_scope',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _badgeKeyMeta = const VerificationMeta(
    'badgeKey',
  );
  @override
  late final GeneratedColumn<String> badgeKey = GeneratedColumn<String>(
    'badge_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _progressMeta = const VerificationMeta(
    'progress',
  );
  @override
  late final GeneratedColumn<int> progress = GeneratedColumn<int>(
    'progress',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _unlockedAtMeta = const VerificationMeta(
    'unlockedAt',
  );
  @override
  late final GeneratedColumn<DateTime> unlockedAt = GeneratedColumn<DateTime>(
    'unlocked_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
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
    accountScope,
    badgeKey,
    progress,
    unlockedAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_player_badges';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalPlayerBadge> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_scope')) {
      context.handle(
        _accountScopeMeta,
        accountScope.isAcceptableOrUnknown(
          data['account_scope']!,
          _accountScopeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_accountScopeMeta);
    }
    if (data.containsKey('badge_key')) {
      context.handle(
        _badgeKeyMeta,
        badgeKey.isAcceptableOrUnknown(data['badge_key']!, _badgeKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_badgeKeyMeta);
    }
    if (data.containsKey('progress')) {
      context.handle(
        _progressMeta,
        progress.isAcceptableOrUnknown(data['progress']!, _progressMeta),
      );
    }
    if (data.containsKey('unlocked_at')) {
      context.handle(
        _unlockedAtMeta,
        unlockedAt.isAcceptableOrUnknown(data['unlocked_at']!, _unlockedAtMeta),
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
  Set<GeneratedColumn> get $primaryKey => {accountScope, badgeKey};
  @override
  LocalPlayerBadge map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalPlayerBadge(
      accountScope: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_scope'],
      )!,
      badgeKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}badge_key'],
      )!,
      progress: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}progress'],
      )!,
      unlockedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}unlocked_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $LocalPlayerBadgesTable createAlias(String alias) {
    return $LocalPlayerBadgesTable(attachedDatabase, alias);
  }
}

class LocalPlayerBadge extends DataClass
    implements Insertable<LocalPlayerBadge> {
  final String accountScope;
  final String badgeKey;
  final int progress;
  final DateTime? unlockedAt;
  final DateTime updatedAt;
  const LocalPlayerBadge({
    required this.accountScope,
    required this.badgeKey,
    required this.progress,
    this.unlockedAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_scope'] = Variable<String>(accountScope);
    map['badge_key'] = Variable<String>(badgeKey);
    map['progress'] = Variable<int>(progress);
    if (!nullToAbsent || unlockedAt != null) {
      map['unlocked_at'] = Variable<DateTime>(unlockedAt);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  LocalPlayerBadgesCompanion toCompanion(bool nullToAbsent) {
    return LocalPlayerBadgesCompanion(
      accountScope: Value(accountScope),
      badgeKey: Value(badgeKey),
      progress: Value(progress),
      unlockedAt: unlockedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(unlockedAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory LocalPlayerBadge.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalPlayerBadge(
      accountScope: serializer.fromJson<String>(json['accountScope']),
      badgeKey: serializer.fromJson<String>(json['badgeKey']),
      progress: serializer.fromJson<int>(json['progress']),
      unlockedAt: serializer.fromJson<DateTime?>(json['unlockedAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountScope': serializer.toJson<String>(accountScope),
      'badgeKey': serializer.toJson<String>(badgeKey),
      'progress': serializer.toJson<int>(progress),
      'unlockedAt': serializer.toJson<DateTime?>(unlockedAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  LocalPlayerBadge copyWith({
    String? accountScope,
    String? badgeKey,
    int? progress,
    Value<DateTime?> unlockedAt = const Value.absent(),
    DateTime? updatedAt,
  }) => LocalPlayerBadge(
    accountScope: accountScope ?? this.accountScope,
    badgeKey: badgeKey ?? this.badgeKey,
    progress: progress ?? this.progress,
    unlockedAt: unlockedAt.present ? unlockedAt.value : this.unlockedAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  LocalPlayerBadge copyWithCompanion(LocalPlayerBadgesCompanion data) {
    return LocalPlayerBadge(
      accountScope: data.accountScope.present
          ? data.accountScope.value
          : this.accountScope,
      badgeKey: data.badgeKey.present ? data.badgeKey.value : this.badgeKey,
      progress: data.progress.present ? data.progress.value : this.progress,
      unlockedAt: data.unlockedAt.present
          ? data.unlockedAt.value
          : this.unlockedAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalPlayerBadge(')
          ..write('accountScope: $accountScope, ')
          ..write('badgeKey: $badgeKey, ')
          ..write('progress: $progress, ')
          ..write('unlockedAt: $unlockedAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(accountScope, badgeKey, progress, unlockedAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalPlayerBadge &&
          other.accountScope == this.accountScope &&
          other.badgeKey == this.badgeKey &&
          other.progress == this.progress &&
          other.unlockedAt == this.unlockedAt &&
          other.updatedAt == this.updatedAt);
}

class LocalPlayerBadgesCompanion extends UpdateCompanion<LocalPlayerBadge> {
  final Value<String> accountScope;
  final Value<String> badgeKey;
  final Value<int> progress;
  final Value<DateTime?> unlockedAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const LocalPlayerBadgesCompanion({
    this.accountScope = const Value.absent(),
    this.badgeKey = const Value.absent(),
    this.progress = const Value.absent(),
    this.unlockedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalPlayerBadgesCompanion.insert({
    required String accountScope,
    required String badgeKey,
    this.progress = const Value.absent(),
    this.unlockedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : accountScope = Value(accountScope),
       badgeKey = Value(badgeKey);
  static Insertable<LocalPlayerBadge> custom({
    Expression<String>? accountScope,
    Expression<String>? badgeKey,
    Expression<int>? progress,
    Expression<DateTime>? unlockedAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountScope != null) 'account_scope': accountScope,
      if (badgeKey != null) 'badge_key': badgeKey,
      if (progress != null) 'progress': progress,
      if (unlockedAt != null) 'unlocked_at': unlockedAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalPlayerBadgesCompanion copyWith({
    Value<String>? accountScope,
    Value<String>? badgeKey,
    Value<int>? progress,
    Value<DateTime?>? unlockedAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return LocalPlayerBadgesCompanion(
      accountScope: accountScope ?? this.accountScope,
      badgeKey: badgeKey ?? this.badgeKey,
      progress: progress ?? this.progress,
      unlockedAt: unlockedAt ?? this.unlockedAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountScope.present) {
      map['account_scope'] = Variable<String>(accountScope.value);
    }
    if (badgeKey.present) {
      map['badge_key'] = Variable<String>(badgeKey.value);
    }
    if (progress.present) {
      map['progress'] = Variable<int>(progress.value);
    }
    if (unlockedAt.present) {
      map['unlocked_at'] = Variable<DateTime>(unlockedAt.value);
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
    return (StringBuffer('LocalPlayerBadgesCompanion(')
          ..write('accountScope: $accountScope, ')
          ..write('badgeKey: $badgeKey, ')
          ..write('progress: $progress, ')
          ..write('unlockedAt: $unlockedAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalSavedGamesTable extends LocalSavedGames
    with TableInfo<$LocalSavedGamesTable, LocalSavedGame> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalSavedGamesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountScopeMeta = const VerificationMeta(
    'accountScope',
  );
  @override
  late final GeneratedColumn<String> accountScope = GeneratedColumn<String>(
    'account_scope',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modeMeta = const VerificationMeta('mode');
  @override
  late final GeneratedColumn<String> mode = GeneratedColumn<String>(
    'mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _difficultyMeta = const VerificationMeta(
    'difficulty',
  );
  @override
  late final GeneratedColumn<String> difficulty = GeneratedColumn<String>(
    'difficulty',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _challengeDateMeta = const VerificationMeta(
    'challengeDate',
  );
  @override
  late final GeneratedColumn<String> challengeDate = GeneratedColumn<String>(
    'challenge_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _puzzleGridMeta = const VerificationMeta(
    'puzzleGrid',
  );
  @override
  late final GeneratedColumn<String> puzzleGrid = GeneratedColumn<String>(
    'puzzle_grid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _solutionGridMeta = const VerificationMeta(
    'solutionGrid',
  );
  @override
  late final GeneratedColumn<String> solutionGrid = GeneratedColumn<String>(
    'solution_grid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currentGridMeta = const VerificationMeta(
    'currentGrid',
  );
  @override
  late final GeneratedColumn<String> currentGrid = GeneratedColumn<String>(
    'current_grid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesJsonMeta = const VerificationMeta(
    'notesJson',
  );
  @override
  late final GeneratedColumn<String> notesJson = GeneratedColumn<String>(
    'notes_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _mistakesCountMeta = const VerificationMeta(
    'mistakesCount',
  );
  @override
  late final GeneratedColumn<int> mistakesCount = GeneratedColumn<int>(
    'mistakes_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hintsUsedMeta = const VerificationMeta(
    'hintsUsed',
  );
  @override
  late final GeneratedColumn<int> hintsUsed = GeneratedColumn<int>(
    'hints_used',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _freeHintsUsedMeta = const VerificationMeta(
    'freeHintsUsed',
  );
  @override
  late final GeneratedColumn<int> freeHintsUsed = GeneratedColumn<int>(
    'free_hints_used',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _rewardedHintsUsedMeta = const VerificationMeta(
    'rewardedHintsUsed',
  );
  @override
  late final GeneratedColumn<int> rewardedHintsUsed = GeneratedColumn<int>(
    'rewarded_hints_used',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _elapsedSecondsMeta = const VerificationMeta(
    'elapsedSeconds',
  );
  @override
  late final GeneratedColumn<int> elapsedSeconds = GeneratedColumn<int>(
    'elapsed_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('in_progress'),
  );
  static const VerificationMeta _clientUpdatedAtMeta = const VerificationMeta(
    'clientUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> clientUpdatedAt =
      GeneratedColumn<DateTime>(
        'client_updated_at',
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
    accountScope,
    id,
    mode,
    difficulty,
    challengeDate,
    puzzleGrid,
    solutionGrid,
    currentGrid,
    notesJson,
    mistakesCount,
    hintsUsed,
    freeHintsUsed,
    rewardedHintsUsed,
    elapsedSeconds,
    status,
    clientUpdatedAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_saved_games';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalSavedGame> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_scope')) {
      context.handle(
        _accountScopeMeta,
        accountScope.isAcceptableOrUnknown(
          data['account_scope']!,
          _accountScopeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_accountScopeMeta);
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('mode')) {
      context.handle(
        _modeMeta,
        mode.isAcceptableOrUnknown(data['mode']!, _modeMeta),
      );
    } else if (isInserting) {
      context.missing(_modeMeta);
    }
    if (data.containsKey('difficulty')) {
      context.handle(
        _difficultyMeta,
        difficulty.isAcceptableOrUnknown(data['difficulty']!, _difficultyMeta),
      );
    } else if (isInserting) {
      context.missing(_difficultyMeta);
    }
    if (data.containsKey('challenge_date')) {
      context.handle(
        _challengeDateMeta,
        challengeDate.isAcceptableOrUnknown(
          data['challenge_date']!,
          _challengeDateMeta,
        ),
      );
    }
    if (data.containsKey('puzzle_grid')) {
      context.handle(
        _puzzleGridMeta,
        puzzleGrid.isAcceptableOrUnknown(data['puzzle_grid']!, _puzzleGridMeta),
      );
    } else if (isInserting) {
      context.missing(_puzzleGridMeta);
    }
    if (data.containsKey('solution_grid')) {
      context.handle(
        _solutionGridMeta,
        solutionGrid.isAcceptableOrUnknown(
          data['solution_grid']!,
          _solutionGridMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_solutionGridMeta);
    }
    if (data.containsKey('current_grid')) {
      context.handle(
        _currentGridMeta,
        currentGrid.isAcceptableOrUnknown(
          data['current_grid']!,
          _currentGridMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currentGridMeta);
    }
    if (data.containsKey('notes_json')) {
      context.handle(
        _notesJsonMeta,
        notesJson.isAcceptableOrUnknown(data['notes_json']!, _notesJsonMeta),
      );
    }
    if (data.containsKey('mistakes_count')) {
      context.handle(
        _mistakesCountMeta,
        mistakesCount.isAcceptableOrUnknown(
          data['mistakes_count']!,
          _mistakesCountMeta,
        ),
      );
    }
    if (data.containsKey('hints_used')) {
      context.handle(
        _hintsUsedMeta,
        hintsUsed.isAcceptableOrUnknown(data['hints_used']!, _hintsUsedMeta),
      );
    }
    if (data.containsKey('free_hints_used')) {
      context.handle(
        _freeHintsUsedMeta,
        freeHintsUsed.isAcceptableOrUnknown(
          data['free_hints_used']!,
          _freeHintsUsedMeta,
        ),
      );
    }
    if (data.containsKey('rewarded_hints_used')) {
      context.handle(
        _rewardedHintsUsedMeta,
        rewardedHintsUsed.isAcceptableOrUnknown(
          data['rewarded_hints_used']!,
          _rewardedHintsUsedMeta,
        ),
      );
    }
    if (data.containsKey('elapsed_seconds')) {
      context.handle(
        _elapsedSecondsMeta,
        elapsedSeconds.isAcceptableOrUnknown(
          data['elapsed_seconds']!,
          _elapsedSecondsMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('client_updated_at')) {
      context.handle(
        _clientUpdatedAtMeta,
        clientUpdatedAt.isAcceptableOrUnknown(
          data['client_updated_at']!,
          _clientUpdatedAtMeta,
        ),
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
  Set<GeneratedColumn> get $primaryKey => {accountScope, id};
  @override
  LocalSavedGame map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalSavedGame(
      accountScope: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_scope'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      mode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mode'],
      )!,
      difficulty: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}difficulty'],
      )!,
      challengeDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}challenge_date'],
      ),
      puzzleGrid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}puzzle_grid'],
      )!,
      solutionGrid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}solution_grid'],
      )!,
      currentGrid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}current_grid'],
      )!,
      notesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes_json'],
      )!,
      mistakesCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mistakes_count'],
      )!,
      hintsUsed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hints_used'],
      )!,
      freeHintsUsed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}free_hints_used'],
      )!,
      rewardedHintsUsed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rewarded_hints_used'],
      )!,
      elapsedSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}elapsed_seconds'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      clientUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}client_updated_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $LocalSavedGamesTable createAlias(String alias) {
    return $LocalSavedGamesTable(attachedDatabase, alias);
  }
}

class LocalSavedGame extends DataClass implements Insertable<LocalSavedGame> {
  final String accountScope;
  final String id;
  final String mode;
  final String difficulty;
  final String? challengeDate;
  final String puzzleGrid;
  final String solutionGrid;
  final String currentGrid;
  final String notesJson;
  final int mistakesCount;
  final int hintsUsed;
  final int freeHintsUsed;
  final int rewardedHintsUsed;
  final int elapsedSeconds;
  final String status;
  final DateTime clientUpdatedAt;
  final DateTime updatedAt;
  const LocalSavedGame({
    required this.accountScope,
    required this.id,
    required this.mode,
    required this.difficulty,
    this.challengeDate,
    required this.puzzleGrid,
    required this.solutionGrid,
    required this.currentGrid,
    required this.notesJson,
    required this.mistakesCount,
    required this.hintsUsed,
    required this.freeHintsUsed,
    required this.rewardedHintsUsed,
    required this.elapsedSeconds,
    required this.status,
    required this.clientUpdatedAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_scope'] = Variable<String>(accountScope);
    map['id'] = Variable<String>(id);
    map['mode'] = Variable<String>(mode);
    map['difficulty'] = Variable<String>(difficulty);
    if (!nullToAbsent || challengeDate != null) {
      map['challenge_date'] = Variable<String>(challengeDate);
    }
    map['puzzle_grid'] = Variable<String>(puzzleGrid);
    map['solution_grid'] = Variable<String>(solutionGrid);
    map['current_grid'] = Variable<String>(currentGrid);
    map['notes_json'] = Variable<String>(notesJson);
    map['mistakes_count'] = Variable<int>(mistakesCount);
    map['hints_used'] = Variable<int>(hintsUsed);
    map['free_hints_used'] = Variable<int>(freeHintsUsed);
    map['rewarded_hints_used'] = Variable<int>(rewardedHintsUsed);
    map['elapsed_seconds'] = Variable<int>(elapsedSeconds);
    map['status'] = Variable<String>(status);
    map['client_updated_at'] = Variable<DateTime>(clientUpdatedAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  LocalSavedGamesCompanion toCompanion(bool nullToAbsent) {
    return LocalSavedGamesCompanion(
      accountScope: Value(accountScope),
      id: Value(id),
      mode: Value(mode),
      difficulty: Value(difficulty),
      challengeDate: challengeDate == null && nullToAbsent
          ? const Value.absent()
          : Value(challengeDate),
      puzzleGrid: Value(puzzleGrid),
      solutionGrid: Value(solutionGrid),
      currentGrid: Value(currentGrid),
      notesJson: Value(notesJson),
      mistakesCount: Value(mistakesCount),
      hintsUsed: Value(hintsUsed),
      freeHintsUsed: Value(freeHintsUsed),
      rewardedHintsUsed: Value(rewardedHintsUsed),
      elapsedSeconds: Value(elapsedSeconds),
      status: Value(status),
      clientUpdatedAt: Value(clientUpdatedAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory LocalSavedGame.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalSavedGame(
      accountScope: serializer.fromJson<String>(json['accountScope']),
      id: serializer.fromJson<String>(json['id']),
      mode: serializer.fromJson<String>(json['mode']),
      difficulty: serializer.fromJson<String>(json['difficulty']),
      challengeDate: serializer.fromJson<String?>(json['challengeDate']),
      puzzleGrid: serializer.fromJson<String>(json['puzzleGrid']),
      solutionGrid: serializer.fromJson<String>(json['solutionGrid']),
      currentGrid: serializer.fromJson<String>(json['currentGrid']),
      notesJson: serializer.fromJson<String>(json['notesJson']),
      mistakesCount: serializer.fromJson<int>(json['mistakesCount']),
      hintsUsed: serializer.fromJson<int>(json['hintsUsed']),
      freeHintsUsed: serializer.fromJson<int>(json['freeHintsUsed']),
      rewardedHintsUsed: serializer.fromJson<int>(json['rewardedHintsUsed']),
      elapsedSeconds: serializer.fromJson<int>(json['elapsedSeconds']),
      status: serializer.fromJson<String>(json['status']),
      clientUpdatedAt: serializer.fromJson<DateTime>(json['clientUpdatedAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountScope': serializer.toJson<String>(accountScope),
      'id': serializer.toJson<String>(id),
      'mode': serializer.toJson<String>(mode),
      'difficulty': serializer.toJson<String>(difficulty),
      'challengeDate': serializer.toJson<String?>(challengeDate),
      'puzzleGrid': serializer.toJson<String>(puzzleGrid),
      'solutionGrid': serializer.toJson<String>(solutionGrid),
      'currentGrid': serializer.toJson<String>(currentGrid),
      'notesJson': serializer.toJson<String>(notesJson),
      'mistakesCount': serializer.toJson<int>(mistakesCount),
      'hintsUsed': serializer.toJson<int>(hintsUsed),
      'freeHintsUsed': serializer.toJson<int>(freeHintsUsed),
      'rewardedHintsUsed': serializer.toJson<int>(rewardedHintsUsed),
      'elapsedSeconds': serializer.toJson<int>(elapsedSeconds),
      'status': serializer.toJson<String>(status),
      'clientUpdatedAt': serializer.toJson<DateTime>(clientUpdatedAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  LocalSavedGame copyWith({
    String? accountScope,
    String? id,
    String? mode,
    String? difficulty,
    Value<String?> challengeDate = const Value.absent(),
    String? puzzleGrid,
    String? solutionGrid,
    String? currentGrid,
    String? notesJson,
    int? mistakesCount,
    int? hintsUsed,
    int? freeHintsUsed,
    int? rewardedHintsUsed,
    int? elapsedSeconds,
    String? status,
    DateTime? clientUpdatedAt,
    DateTime? updatedAt,
  }) => LocalSavedGame(
    accountScope: accountScope ?? this.accountScope,
    id: id ?? this.id,
    mode: mode ?? this.mode,
    difficulty: difficulty ?? this.difficulty,
    challengeDate: challengeDate.present
        ? challengeDate.value
        : this.challengeDate,
    puzzleGrid: puzzleGrid ?? this.puzzleGrid,
    solutionGrid: solutionGrid ?? this.solutionGrid,
    currentGrid: currentGrid ?? this.currentGrid,
    notesJson: notesJson ?? this.notesJson,
    mistakesCount: mistakesCount ?? this.mistakesCount,
    hintsUsed: hintsUsed ?? this.hintsUsed,
    freeHintsUsed: freeHintsUsed ?? this.freeHintsUsed,
    rewardedHintsUsed: rewardedHintsUsed ?? this.rewardedHintsUsed,
    elapsedSeconds: elapsedSeconds ?? this.elapsedSeconds,
    status: status ?? this.status,
    clientUpdatedAt: clientUpdatedAt ?? this.clientUpdatedAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  LocalSavedGame copyWithCompanion(LocalSavedGamesCompanion data) {
    return LocalSavedGame(
      accountScope: data.accountScope.present
          ? data.accountScope.value
          : this.accountScope,
      id: data.id.present ? data.id.value : this.id,
      mode: data.mode.present ? data.mode.value : this.mode,
      difficulty: data.difficulty.present
          ? data.difficulty.value
          : this.difficulty,
      challengeDate: data.challengeDate.present
          ? data.challengeDate.value
          : this.challengeDate,
      puzzleGrid: data.puzzleGrid.present
          ? data.puzzleGrid.value
          : this.puzzleGrid,
      solutionGrid: data.solutionGrid.present
          ? data.solutionGrid.value
          : this.solutionGrid,
      currentGrid: data.currentGrid.present
          ? data.currentGrid.value
          : this.currentGrid,
      notesJson: data.notesJson.present ? data.notesJson.value : this.notesJson,
      mistakesCount: data.mistakesCount.present
          ? data.mistakesCount.value
          : this.mistakesCount,
      hintsUsed: data.hintsUsed.present ? data.hintsUsed.value : this.hintsUsed,
      freeHintsUsed: data.freeHintsUsed.present
          ? data.freeHintsUsed.value
          : this.freeHintsUsed,
      rewardedHintsUsed: data.rewardedHintsUsed.present
          ? data.rewardedHintsUsed.value
          : this.rewardedHintsUsed,
      elapsedSeconds: data.elapsedSeconds.present
          ? data.elapsedSeconds.value
          : this.elapsedSeconds,
      status: data.status.present ? data.status.value : this.status,
      clientUpdatedAt: data.clientUpdatedAt.present
          ? data.clientUpdatedAt.value
          : this.clientUpdatedAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalSavedGame(')
          ..write('accountScope: $accountScope, ')
          ..write('id: $id, ')
          ..write('mode: $mode, ')
          ..write('difficulty: $difficulty, ')
          ..write('challengeDate: $challengeDate, ')
          ..write('puzzleGrid: $puzzleGrid, ')
          ..write('solutionGrid: $solutionGrid, ')
          ..write('currentGrid: $currentGrid, ')
          ..write('notesJson: $notesJson, ')
          ..write('mistakesCount: $mistakesCount, ')
          ..write('hintsUsed: $hintsUsed, ')
          ..write('freeHintsUsed: $freeHintsUsed, ')
          ..write('rewardedHintsUsed: $rewardedHintsUsed, ')
          ..write('elapsedSeconds: $elapsedSeconds, ')
          ..write('status: $status, ')
          ..write('clientUpdatedAt: $clientUpdatedAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    accountScope,
    id,
    mode,
    difficulty,
    challengeDate,
    puzzleGrid,
    solutionGrid,
    currentGrid,
    notesJson,
    mistakesCount,
    hintsUsed,
    freeHintsUsed,
    rewardedHintsUsed,
    elapsedSeconds,
    status,
    clientUpdatedAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalSavedGame &&
          other.accountScope == this.accountScope &&
          other.id == this.id &&
          other.mode == this.mode &&
          other.difficulty == this.difficulty &&
          other.challengeDate == this.challengeDate &&
          other.puzzleGrid == this.puzzleGrid &&
          other.solutionGrid == this.solutionGrid &&
          other.currentGrid == this.currentGrid &&
          other.notesJson == this.notesJson &&
          other.mistakesCount == this.mistakesCount &&
          other.hintsUsed == this.hintsUsed &&
          other.freeHintsUsed == this.freeHintsUsed &&
          other.rewardedHintsUsed == this.rewardedHintsUsed &&
          other.elapsedSeconds == this.elapsedSeconds &&
          other.status == this.status &&
          other.clientUpdatedAt == this.clientUpdatedAt &&
          other.updatedAt == this.updatedAt);
}

class LocalSavedGamesCompanion extends UpdateCompanion<LocalSavedGame> {
  final Value<String> accountScope;
  final Value<String> id;
  final Value<String> mode;
  final Value<String> difficulty;
  final Value<String?> challengeDate;
  final Value<String> puzzleGrid;
  final Value<String> solutionGrid;
  final Value<String> currentGrid;
  final Value<String> notesJson;
  final Value<int> mistakesCount;
  final Value<int> hintsUsed;
  final Value<int> freeHintsUsed;
  final Value<int> rewardedHintsUsed;
  final Value<int> elapsedSeconds;
  final Value<String> status;
  final Value<DateTime> clientUpdatedAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const LocalSavedGamesCompanion({
    this.accountScope = const Value.absent(),
    this.id = const Value.absent(),
    this.mode = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.challengeDate = const Value.absent(),
    this.puzzleGrid = const Value.absent(),
    this.solutionGrid = const Value.absent(),
    this.currentGrid = const Value.absent(),
    this.notesJson = const Value.absent(),
    this.mistakesCount = const Value.absent(),
    this.hintsUsed = const Value.absent(),
    this.freeHintsUsed = const Value.absent(),
    this.rewardedHintsUsed = const Value.absent(),
    this.elapsedSeconds = const Value.absent(),
    this.status = const Value.absent(),
    this.clientUpdatedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalSavedGamesCompanion.insert({
    required String accountScope,
    required String id,
    required String mode,
    required String difficulty,
    this.challengeDate = const Value.absent(),
    required String puzzleGrid,
    required String solutionGrid,
    required String currentGrid,
    this.notesJson = const Value.absent(),
    this.mistakesCount = const Value.absent(),
    this.hintsUsed = const Value.absent(),
    this.freeHintsUsed = const Value.absent(),
    this.rewardedHintsUsed = const Value.absent(),
    this.elapsedSeconds = const Value.absent(),
    this.status = const Value.absent(),
    this.clientUpdatedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : accountScope = Value(accountScope),
       id = Value(id),
       mode = Value(mode),
       difficulty = Value(difficulty),
       puzzleGrid = Value(puzzleGrid),
       solutionGrid = Value(solutionGrid),
       currentGrid = Value(currentGrid);
  static Insertable<LocalSavedGame> custom({
    Expression<String>? accountScope,
    Expression<String>? id,
    Expression<String>? mode,
    Expression<String>? difficulty,
    Expression<String>? challengeDate,
    Expression<String>? puzzleGrid,
    Expression<String>? solutionGrid,
    Expression<String>? currentGrid,
    Expression<String>? notesJson,
    Expression<int>? mistakesCount,
    Expression<int>? hintsUsed,
    Expression<int>? freeHintsUsed,
    Expression<int>? rewardedHintsUsed,
    Expression<int>? elapsedSeconds,
    Expression<String>? status,
    Expression<DateTime>? clientUpdatedAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountScope != null) 'account_scope': accountScope,
      if (id != null) 'id': id,
      if (mode != null) 'mode': mode,
      if (difficulty != null) 'difficulty': difficulty,
      if (challengeDate != null) 'challenge_date': challengeDate,
      if (puzzleGrid != null) 'puzzle_grid': puzzleGrid,
      if (solutionGrid != null) 'solution_grid': solutionGrid,
      if (currentGrid != null) 'current_grid': currentGrid,
      if (notesJson != null) 'notes_json': notesJson,
      if (mistakesCount != null) 'mistakes_count': mistakesCount,
      if (hintsUsed != null) 'hints_used': hintsUsed,
      if (freeHintsUsed != null) 'free_hints_used': freeHintsUsed,
      if (rewardedHintsUsed != null) 'rewarded_hints_used': rewardedHintsUsed,
      if (elapsedSeconds != null) 'elapsed_seconds': elapsedSeconds,
      if (status != null) 'status': status,
      if (clientUpdatedAt != null) 'client_updated_at': clientUpdatedAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalSavedGamesCompanion copyWith({
    Value<String>? accountScope,
    Value<String>? id,
    Value<String>? mode,
    Value<String>? difficulty,
    Value<String?>? challengeDate,
    Value<String>? puzzleGrid,
    Value<String>? solutionGrid,
    Value<String>? currentGrid,
    Value<String>? notesJson,
    Value<int>? mistakesCount,
    Value<int>? hintsUsed,
    Value<int>? freeHintsUsed,
    Value<int>? rewardedHintsUsed,
    Value<int>? elapsedSeconds,
    Value<String>? status,
    Value<DateTime>? clientUpdatedAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return LocalSavedGamesCompanion(
      accountScope: accountScope ?? this.accountScope,
      id: id ?? this.id,
      mode: mode ?? this.mode,
      difficulty: difficulty ?? this.difficulty,
      challengeDate: challengeDate ?? this.challengeDate,
      puzzleGrid: puzzleGrid ?? this.puzzleGrid,
      solutionGrid: solutionGrid ?? this.solutionGrid,
      currentGrid: currentGrid ?? this.currentGrid,
      notesJson: notesJson ?? this.notesJson,
      mistakesCount: mistakesCount ?? this.mistakesCount,
      hintsUsed: hintsUsed ?? this.hintsUsed,
      freeHintsUsed: freeHintsUsed ?? this.freeHintsUsed,
      rewardedHintsUsed: rewardedHintsUsed ?? this.rewardedHintsUsed,
      elapsedSeconds: elapsedSeconds ?? this.elapsedSeconds,
      status: status ?? this.status,
      clientUpdatedAt: clientUpdatedAt ?? this.clientUpdatedAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountScope.present) {
      map['account_scope'] = Variable<String>(accountScope.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (mode.present) {
      map['mode'] = Variable<String>(mode.value);
    }
    if (difficulty.present) {
      map['difficulty'] = Variable<String>(difficulty.value);
    }
    if (challengeDate.present) {
      map['challenge_date'] = Variable<String>(challengeDate.value);
    }
    if (puzzleGrid.present) {
      map['puzzle_grid'] = Variable<String>(puzzleGrid.value);
    }
    if (solutionGrid.present) {
      map['solution_grid'] = Variable<String>(solutionGrid.value);
    }
    if (currentGrid.present) {
      map['current_grid'] = Variable<String>(currentGrid.value);
    }
    if (notesJson.present) {
      map['notes_json'] = Variable<String>(notesJson.value);
    }
    if (mistakesCount.present) {
      map['mistakes_count'] = Variable<int>(mistakesCount.value);
    }
    if (hintsUsed.present) {
      map['hints_used'] = Variable<int>(hintsUsed.value);
    }
    if (freeHintsUsed.present) {
      map['free_hints_used'] = Variable<int>(freeHintsUsed.value);
    }
    if (rewardedHintsUsed.present) {
      map['rewarded_hints_used'] = Variable<int>(rewardedHintsUsed.value);
    }
    if (elapsedSeconds.present) {
      map['elapsed_seconds'] = Variable<int>(elapsedSeconds.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (clientUpdatedAt.present) {
      map['client_updated_at'] = Variable<DateTime>(clientUpdatedAt.value);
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
    return (StringBuffer('LocalSavedGamesCompanion(')
          ..write('accountScope: $accountScope, ')
          ..write('id: $id, ')
          ..write('mode: $mode, ')
          ..write('difficulty: $difficulty, ')
          ..write('challengeDate: $challengeDate, ')
          ..write('puzzleGrid: $puzzleGrid, ')
          ..write('solutionGrid: $solutionGrid, ')
          ..write('currentGrid: $currentGrid, ')
          ..write('notesJson: $notesJson, ')
          ..write('mistakesCount: $mistakesCount, ')
          ..write('hintsUsed: $hintsUsed, ')
          ..write('freeHintsUsed: $freeHintsUsed, ')
          ..write('rewardedHintsUsed: $rewardedHintsUsed, ')
          ..write('elapsedSeconds: $elapsedSeconds, ')
          ..write('status: $status, ')
          ..write('clientUpdatedAt: $clientUpdatedAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalDailyCompletionsTable extends LocalDailyCompletions
    with TableInfo<$LocalDailyCompletionsTable, LocalDailyCompletion> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalDailyCompletionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accountScopeMeta = const VerificationMeta(
    'accountScope',
  );
  @override
  late final GeneratedColumn<String> accountScope = GeneratedColumn<String>(
    'account_scope',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _challengeDateMeta = const VerificationMeta(
    'challengeDate',
  );
  @override
  late final GeneratedColumn<String> challengeDate = GeneratedColumn<String>(
    'challenge_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _elapsedSecondsMeta = const VerificationMeta(
    'elapsedSeconds',
  );
  @override
  late final GeneratedColumn<int> elapsedSeconds = GeneratedColumn<int>(
    'elapsed_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mistakesCountMeta = const VerificationMeta(
    'mistakesCount',
  );
  @override
  late final GeneratedColumn<int> mistakesCount = GeneratedColumn<int>(
    'mistakes_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    accountScope,
    challengeDate,
    elapsedSeconds,
    mistakesCount,
    completedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_daily_completions';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalDailyCompletion> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('account_scope')) {
      context.handle(
        _accountScopeMeta,
        accountScope.isAcceptableOrUnknown(
          data['account_scope']!,
          _accountScopeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_accountScopeMeta);
    }
    if (data.containsKey('challenge_date')) {
      context.handle(
        _challengeDateMeta,
        challengeDate.isAcceptableOrUnknown(
          data['challenge_date']!,
          _challengeDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_challengeDateMeta);
    }
    if (data.containsKey('elapsed_seconds')) {
      context.handle(
        _elapsedSecondsMeta,
        elapsedSeconds.isAcceptableOrUnknown(
          data['elapsed_seconds']!,
          _elapsedSecondsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_elapsedSecondsMeta);
    }
    if (data.containsKey('mistakes_count')) {
      context.handle(
        _mistakesCountMeta,
        mistakesCount.isAcceptableOrUnknown(
          data['mistakes_count']!,
          _mistakesCountMeta,
        ),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {accountScope, challengeDate};
  @override
  LocalDailyCompletion map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalDailyCompletion(
      accountScope: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_scope'],
      )!,
      challengeDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}challenge_date'],
      )!,
      elapsedSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}elapsed_seconds'],
      )!,
      mistakesCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mistakes_count'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      )!,
    );
  }

  @override
  $LocalDailyCompletionsTable createAlias(String alias) {
    return $LocalDailyCompletionsTable(attachedDatabase, alias);
  }
}

class LocalDailyCompletion extends DataClass
    implements Insertable<LocalDailyCompletion> {
  final String accountScope;
  final String challengeDate;
  final int elapsedSeconds;
  final int mistakesCount;
  final DateTime completedAt;
  const LocalDailyCompletion({
    required this.accountScope,
    required this.challengeDate,
    required this.elapsedSeconds,
    required this.mistakesCount,
    required this.completedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['account_scope'] = Variable<String>(accountScope);
    map['challenge_date'] = Variable<String>(challengeDate);
    map['elapsed_seconds'] = Variable<int>(elapsedSeconds);
    map['mistakes_count'] = Variable<int>(mistakesCount);
    map['completed_at'] = Variable<DateTime>(completedAt);
    return map;
  }

  LocalDailyCompletionsCompanion toCompanion(bool nullToAbsent) {
    return LocalDailyCompletionsCompanion(
      accountScope: Value(accountScope),
      challengeDate: Value(challengeDate),
      elapsedSeconds: Value(elapsedSeconds),
      mistakesCount: Value(mistakesCount),
      completedAt: Value(completedAt),
    );
  }

  factory LocalDailyCompletion.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalDailyCompletion(
      accountScope: serializer.fromJson<String>(json['accountScope']),
      challengeDate: serializer.fromJson<String>(json['challengeDate']),
      elapsedSeconds: serializer.fromJson<int>(json['elapsedSeconds']),
      mistakesCount: serializer.fromJson<int>(json['mistakesCount']),
      completedAt: serializer.fromJson<DateTime>(json['completedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accountScope': serializer.toJson<String>(accountScope),
      'challengeDate': serializer.toJson<String>(challengeDate),
      'elapsedSeconds': serializer.toJson<int>(elapsedSeconds),
      'mistakesCount': serializer.toJson<int>(mistakesCount),
      'completedAt': serializer.toJson<DateTime>(completedAt),
    };
  }

  LocalDailyCompletion copyWith({
    String? accountScope,
    String? challengeDate,
    int? elapsedSeconds,
    int? mistakesCount,
    DateTime? completedAt,
  }) => LocalDailyCompletion(
    accountScope: accountScope ?? this.accountScope,
    challengeDate: challengeDate ?? this.challengeDate,
    elapsedSeconds: elapsedSeconds ?? this.elapsedSeconds,
    mistakesCount: mistakesCount ?? this.mistakesCount,
    completedAt: completedAt ?? this.completedAt,
  );
  LocalDailyCompletion copyWithCompanion(LocalDailyCompletionsCompanion data) {
    return LocalDailyCompletion(
      accountScope: data.accountScope.present
          ? data.accountScope.value
          : this.accountScope,
      challengeDate: data.challengeDate.present
          ? data.challengeDate.value
          : this.challengeDate,
      elapsedSeconds: data.elapsedSeconds.present
          ? data.elapsedSeconds.value
          : this.elapsedSeconds,
      mistakesCount: data.mistakesCount.present
          ? data.mistakesCount.value
          : this.mistakesCount,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalDailyCompletion(')
          ..write('accountScope: $accountScope, ')
          ..write('challengeDate: $challengeDate, ')
          ..write('elapsedSeconds: $elapsedSeconds, ')
          ..write('mistakesCount: $mistakesCount, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    accountScope,
    challengeDate,
    elapsedSeconds,
    mistakesCount,
    completedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalDailyCompletion &&
          other.accountScope == this.accountScope &&
          other.challengeDate == this.challengeDate &&
          other.elapsedSeconds == this.elapsedSeconds &&
          other.mistakesCount == this.mistakesCount &&
          other.completedAt == this.completedAt);
}

class LocalDailyCompletionsCompanion
    extends UpdateCompanion<LocalDailyCompletion> {
  final Value<String> accountScope;
  final Value<String> challengeDate;
  final Value<int> elapsedSeconds;
  final Value<int> mistakesCount;
  final Value<DateTime> completedAt;
  final Value<int> rowid;
  const LocalDailyCompletionsCompanion({
    this.accountScope = const Value.absent(),
    this.challengeDate = const Value.absent(),
    this.elapsedSeconds = const Value.absent(),
    this.mistakesCount = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalDailyCompletionsCompanion.insert({
    required String accountScope,
    required String challengeDate,
    required int elapsedSeconds,
    this.mistakesCount = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : accountScope = Value(accountScope),
       challengeDate = Value(challengeDate),
       elapsedSeconds = Value(elapsedSeconds);
  static Insertable<LocalDailyCompletion> custom({
    Expression<String>? accountScope,
    Expression<String>? challengeDate,
    Expression<int>? elapsedSeconds,
    Expression<int>? mistakesCount,
    Expression<DateTime>? completedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accountScope != null) 'account_scope': accountScope,
      if (challengeDate != null) 'challenge_date': challengeDate,
      if (elapsedSeconds != null) 'elapsed_seconds': elapsedSeconds,
      if (mistakesCount != null) 'mistakes_count': mistakesCount,
      if (completedAt != null) 'completed_at': completedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalDailyCompletionsCompanion copyWith({
    Value<String>? accountScope,
    Value<String>? challengeDate,
    Value<int>? elapsedSeconds,
    Value<int>? mistakesCount,
    Value<DateTime>? completedAt,
    Value<int>? rowid,
  }) {
    return LocalDailyCompletionsCompanion(
      accountScope: accountScope ?? this.accountScope,
      challengeDate: challengeDate ?? this.challengeDate,
      elapsedSeconds: elapsedSeconds ?? this.elapsedSeconds,
      mistakesCount: mistakesCount ?? this.mistakesCount,
      completedAt: completedAt ?? this.completedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accountScope.present) {
      map['account_scope'] = Variable<String>(accountScope.value);
    }
    if (challengeDate.present) {
      map['challenge_date'] = Variable<String>(challengeDate.value);
    }
    if (elapsedSeconds.present) {
      map['elapsed_seconds'] = Variable<int>(elapsedSeconds.value);
    }
    if (mistakesCount.present) {
      map['mistakes_count'] = Variable<int>(mistakesCount.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalDailyCompletionsCompanion(')
          ..write('accountScope: $accountScope, ')
          ..write('challengeDate: $challengeDate, ')
          ..write('elapsedSeconds: $elapsedSeconds, ')
          ..write('mistakesCount: $mistakesCount, ')
          ..write('completedAt: $completedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncQueueEntriesTable extends SyncQueueEntries
    with TableInfo<$SyncQueueEntriesTable, SyncQueueEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncQueueEntriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _accountScopeMeta = const VerificationMeta(
    'accountScope',
  );
  @override
  late final GeneratedColumn<String> accountScope = GeneratedColumn<String>(
    'account_scope',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityTypeMeta = const VerificationMeta(
    'entityType',
  );
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
    'entity_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityKeyMeta = const VerificationMeta(
    'entityKey',
  );
  @override
  late final GeneratedColumn<String> entityKey = GeneratedColumn<String>(
    'entity_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _operationMeta = const VerificationMeta(
    'operation',
  );
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
    'operation',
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
  static const VerificationMeta _clientUpdatedAtMeta = const VerificationMeta(
    'clientUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> clientUpdatedAt =
      GeneratedColumn<DateTime>(
        'client_updated_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _retryCountMeta = const VerificationMeta(
    'retryCount',
  );
  @override
  late final GeneratedColumn<int> retryCount = GeneratedColumn<int>(
    'retry_count',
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
    id,
    accountScope,
    entityType,
    entityKey,
    operation,
    payloadJson,
    clientUpdatedAt,
    retryCount,
    lastError,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_queue_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncQueueEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('account_scope')) {
      context.handle(
        _accountScopeMeta,
        accountScope.isAcceptableOrUnknown(
          data['account_scope']!,
          _accountScopeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_accountScopeMeta);
    }
    if (data.containsKey('entity_type')) {
      context.handle(
        _entityTypeMeta,
        entityType.isAcceptableOrUnknown(data['entity_type']!, _entityTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('entity_key')) {
      context.handle(
        _entityKeyMeta,
        entityKey.isAcceptableOrUnknown(data['entity_key']!, _entityKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_entityKeyMeta);
    }
    if (data.containsKey('operation')) {
      context.handle(
        _operationMeta,
        operation.isAcceptableOrUnknown(data['operation']!, _operationMeta),
      );
    } else if (isInserting) {
      context.missing(_operationMeta);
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
    if (data.containsKey('client_updated_at')) {
      context.handle(
        _clientUpdatedAtMeta,
        clientUpdatedAt.isAcceptableOrUnknown(
          data['client_updated_at']!,
          _clientUpdatedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_clientUpdatedAtMeta);
    }
    if (data.containsKey('retry_count')) {
      context.handle(
        _retryCountMeta,
        retryCount.isAcceptableOrUnknown(data['retry_count']!, _retryCountMeta),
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
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncQueueEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncQueueEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      accountScope: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_scope'],
      )!,
      entityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_type'],
      )!,
      entityKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_key'],
      )!,
      operation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      clientUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}client_updated_at'],
      )!,
      retryCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}retry_count'],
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
  $SyncQueueEntriesTable createAlias(String alias) {
    return $SyncQueueEntriesTable(attachedDatabase, alias);
  }
}

class SyncQueueEntry extends DataClass implements Insertable<SyncQueueEntry> {
  final int id;
  final String accountScope;
  final String entityType;
  final String entityKey;
  final String operation;
  final String payloadJson;
  final DateTime clientUpdatedAt;
  final int retryCount;
  final String? lastError;
  final DateTime createdAt;
  const SyncQueueEntry({
    required this.id,
    required this.accountScope,
    required this.entityType,
    required this.entityKey,
    required this.operation,
    required this.payloadJson,
    required this.clientUpdatedAt,
    required this.retryCount,
    this.lastError,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['account_scope'] = Variable<String>(accountScope);
    map['entity_type'] = Variable<String>(entityType);
    map['entity_key'] = Variable<String>(entityKey);
    map['operation'] = Variable<String>(operation);
    map['payload_json'] = Variable<String>(payloadJson);
    map['client_updated_at'] = Variable<DateTime>(clientUpdatedAt);
    map['retry_count'] = Variable<int>(retryCount);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  SyncQueueEntriesCompanion toCompanion(bool nullToAbsent) {
    return SyncQueueEntriesCompanion(
      id: Value(id),
      accountScope: Value(accountScope),
      entityType: Value(entityType),
      entityKey: Value(entityKey),
      operation: Value(operation),
      payloadJson: Value(payloadJson),
      clientUpdatedAt: Value(clientUpdatedAt),
      retryCount: Value(retryCount),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      createdAt: Value(createdAt),
    );
  }

  factory SyncQueueEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncQueueEntry(
      id: serializer.fromJson<int>(json['id']),
      accountScope: serializer.fromJson<String>(json['accountScope']),
      entityType: serializer.fromJson<String>(json['entityType']),
      entityKey: serializer.fromJson<String>(json['entityKey']),
      operation: serializer.fromJson<String>(json['operation']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      clientUpdatedAt: serializer.fromJson<DateTime>(json['clientUpdatedAt']),
      retryCount: serializer.fromJson<int>(json['retryCount']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'accountScope': serializer.toJson<String>(accountScope),
      'entityType': serializer.toJson<String>(entityType),
      'entityKey': serializer.toJson<String>(entityKey),
      'operation': serializer.toJson<String>(operation),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'clientUpdatedAt': serializer.toJson<DateTime>(clientUpdatedAt),
      'retryCount': serializer.toJson<int>(retryCount),
      'lastError': serializer.toJson<String?>(lastError),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  SyncQueueEntry copyWith({
    int? id,
    String? accountScope,
    String? entityType,
    String? entityKey,
    String? operation,
    String? payloadJson,
    DateTime? clientUpdatedAt,
    int? retryCount,
    Value<String?> lastError = const Value.absent(),
    DateTime? createdAt,
  }) => SyncQueueEntry(
    id: id ?? this.id,
    accountScope: accountScope ?? this.accountScope,
    entityType: entityType ?? this.entityType,
    entityKey: entityKey ?? this.entityKey,
    operation: operation ?? this.operation,
    payloadJson: payloadJson ?? this.payloadJson,
    clientUpdatedAt: clientUpdatedAt ?? this.clientUpdatedAt,
    retryCount: retryCount ?? this.retryCount,
    lastError: lastError.present ? lastError.value : this.lastError,
    createdAt: createdAt ?? this.createdAt,
  );
  SyncQueueEntry copyWithCompanion(SyncQueueEntriesCompanion data) {
    return SyncQueueEntry(
      id: data.id.present ? data.id.value : this.id,
      accountScope: data.accountScope.present
          ? data.accountScope.value
          : this.accountScope,
      entityType: data.entityType.present
          ? data.entityType.value
          : this.entityType,
      entityKey: data.entityKey.present ? data.entityKey.value : this.entityKey,
      operation: data.operation.present ? data.operation.value : this.operation,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      clientUpdatedAt: data.clientUpdatedAt.present
          ? data.clientUpdatedAt.value
          : this.clientUpdatedAt,
      retryCount: data.retryCount.present
          ? data.retryCount.value
          : this.retryCount,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueEntry(')
          ..write('id: $id, ')
          ..write('accountScope: $accountScope, ')
          ..write('entityType: $entityType, ')
          ..write('entityKey: $entityKey, ')
          ..write('operation: $operation, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('clientUpdatedAt: $clientUpdatedAt, ')
          ..write('retryCount: $retryCount, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    accountScope,
    entityType,
    entityKey,
    operation,
    payloadJson,
    clientUpdatedAt,
    retryCount,
    lastError,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncQueueEntry &&
          other.id == this.id &&
          other.accountScope == this.accountScope &&
          other.entityType == this.entityType &&
          other.entityKey == this.entityKey &&
          other.operation == this.operation &&
          other.payloadJson == this.payloadJson &&
          other.clientUpdatedAt == this.clientUpdatedAt &&
          other.retryCount == this.retryCount &&
          other.lastError == this.lastError &&
          other.createdAt == this.createdAt);
}

class SyncQueueEntriesCompanion extends UpdateCompanion<SyncQueueEntry> {
  final Value<int> id;
  final Value<String> accountScope;
  final Value<String> entityType;
  final Value<String> entityKey;
  final Value<String> operation;
  final Value<String> payloadJson;
  final Value<DateTime> clientUpdatedAt;
  final Value<int> retryCount;
  final Value<String?> lastError;
  final Value<DateTime> createdAt;
  const SyncQueueEntriesCompanion({
    this.id = const Value.absent(),
    this.accountScope = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityKey = const Value.absent(),
    this.operation = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.clientUpdatedAt = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.lastError = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  SyncQueueEntriesCompanion.insert({
    this.id = const Value.absent(),
    required String accountScope,
    required String entityType,
    required String entityKey,
    required String operation,
    required String payloadJson,
    required DateTime clientUpdatedAt,
    this.retryCount = const Value.absent(),
    this.lastError = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : accountScope = Value(accountScope),
       entityType = Value(entityType),
       entityKey = Value(entityKey),
       operation = Value(operation),
       payloadJson = Value(payloadJson),
       clientUpdatedAt = Value(clientUpdatedAt);
  static Insertable<SyncQueueEntry> custom({
    Expression<int>? id,
    Expression<String>? accountScope,
    Expression<String>? entityType,
    Expression<String>? entityKey,
    Expression<String>? operation,
    Expression<String>? payloadJson,
    Expression<DateTime>? clientUpdatedAt,
    Expression<int>? retryCount,
    Expression<String>? lastError,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (accountScope != null) 'account_scope': accountScope,
      if (entityType != null) 'entity_type': entityType,
      if (entityKey != null) 'entity_key': entityKey,
      if (operation != null) 'operation': operation,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (clientUpdatedAt != null) 'client_updated_at': clientUpdatedAt,
      if (retryCount != null) 'retry_count': retryCount,
      if (lastError != null) 'last_error': lastError,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  SyncQueueEntriesCompanion copyWith({
    Value<int>? id,
    Value<String>? accountScope,
    Value<String>? entityType,
    Value<String>? entityKey,
    Value<String>? operation,
    Value<String>? payloadJson,
    Value<DateTime>? clientUpdatedAt,
    Value<int>? retryCount,
    Value<String?>? lastError,
    Value<DateTime>? createdAt,
  }) {
    return SyncQueueEntriesCompanion(
      id: id ?? this.id,
      accountScope: accountScope ?? this.accountScope,
      entityType: entityType ?? this.entityType,
      entityKey: entityKey ?? this.entityKey,
      operation: operation ?? this.operation,
      payloadJson: payloadJson ?? this.payloadJson,
      clientUpdatedAt: clientUpdatedAt ?? this.clientUpdatedAt,
      retryCount: retryCount ?? this.retryCount,
      lastError: lastError ?? this.lastError,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (accountScope.present) {
      map['account_scope'] = Variable<String>(accountScope.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (entityKey.present) {
      map['entity_key'] = Variable<String>(entityKey.value);
    }
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (clientUpdatedAt.present) {
      map['client_updated_at'] = Variable<DateTime>(clientUpdatedAt.value);
    }
    if (retryCount.present) {
      map['retry_count'] = Variable<int>(retryCount.value);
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
    return (StringBuffer('SyncQueueEntriesCompanion(')
          ..write('id: $id, ')
          ..write('accountScope: $accountScope, ')
          ..write('entityType: $entityType, ')
          ..write('entityKey: $entityKey, ')
          ..write('operation: $operation, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('clientUpdatedAt: $clientUpdatedAt, ')
          ..write('retryCount: $retryCount, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$NonaDatabase extends GeneratedDatabase {
  _$NonaDatabase(QueryExecutor e) : super(e);
  $NonaDatabaseManager get managers => $NonaDatabaseManager(this);
  late final $LocalPlayerProfilesTable localPlayerProfiles =
      $LocalPlayerProfilesTable(this);
  late final $LocalPlayerStatsTable localPlayerStats = $LocalPlayerStatsTable(
    this,
  );
  late final $LocalPlayerBadgesTable localPlayerBadges =
      $LocalPlayerBadgesTable(this);
  late final $LocalSavedGamesTable localSavedGames = $LocalSavedGamesTable(
    this,
  );
  late final $LocalDailyCompletionsTable localDailyCompletions =
      $LocalDailyCompletionsTable(this);
  late final $SyncQueueEntriesTable syncQueueEntries = $SyncQueueEntriesTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    localPlayerProfiles,
    localPlayerStats,
    localPlayerBadges,
    localSavedGames,
    localDailyCompletions,
    syncQueueEntries,
  ];
}

typedef $$LocalPlayerProfilesTableCreateCompanionBuilder =
    LocalPlayerProfilesCompanion Function({
      required String accountScope,
      Value<String?> displayName,
      Value<String?> avatarKey,
      Value<int> xpTotal,
      Value<int> level,
      Value<int> loginStreak,
      Value<String?> lastLoginDate,
      Value<String> preferencesJson,
      Value<String> subscriptionTier,
      Value<DateTime?> subscriptionExpiresAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$LocalPlayerProfilesTableUpdateCompanionBuilder =
    LocalPlayerProfilesCompanion Function({
      Value<String> accountScope,
      Value<String?> displayName,
      Value<String?> avatarKey,
      Value<int> xpTotal,
      Value<int> level,
      Value<int> loginStreak,
      Value<String?> lastLoginDate,
      Value<String> preferencesJson,
      Value<String> subscriptionTier,
      Value<DateTime?> subscriptionExpiresAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$LocalPlayerProfilesTableFilterComposer
    extends Composer<_$NonaDatabase, $LocalPlayerProfilesTable> {
  $$LocalPlayerProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get accountScope => $composableBuilder(
    column: $table.accountScope,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get avatarKey => $composableBuilder(
    column: $table.avatarKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get xpTotal => $composableBuilder(
    column: $table.xpTotal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get loginStreak => $composableBuilder(
    column: $table.loginStreak,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastLoginDate => $composableBuilder(
    column: $table.lastLoginDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get preferencesJson => $composableBuilder(
    column: $table.preferencesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subscriptionTier => $composableBuilder(
    column: $table.subscriptionTier,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get subscriptionExpiresAt => $composableBuilder(
    column: $table.subscriptionExpiresAt,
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

class $$LocalPlayerProfilesTableOrderingComposer
    extends Composer<_$NonaDatabase, $LocalPlayerProfilesTable> {
  $$LocalPlayerProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get accountScope => $composableBuilder(
    column: $table.accountScope,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get avatarKey => $composableBuilder(
    column: $table.avatarKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get xpTotal => $composableBuilder(
    column: $table.xpTotal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get loginStreak => $composableBuilder(
    column: $table.loginStreak,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastLoginDate => $composableBuilder(
    column: $table.lastLoginDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get preferencesJson => $composableBuilder(
    column: $table.preferencesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subscriptionTier => $composableBuilder(
    column: $table.subscriptionTier,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get subscriptionExpiresAt => $composableBuilder(
    column: $table.subscriptionExpiresAt,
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

class $$LocalPlayerProfilesTableAnnotationComposer
    extends Composer<_$NonaDatabase, $LocalPlayerProfilesTable> {
  $$LocalPlayerProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get accountScope => $composableBuilder(
    column: $table.accountScope,
    builder: (column) => column,
  );

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get avatarKey =>
      $composableBuilder(column: $table.avatarKey, builder: (column) => column);

  GeneratedColumn<int> get xpTotal =>
      $composableBuilder(column: $table.xpTotal, builder: (column) => column);

  GeneratedColumn<int> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumn<int> get loginStreak => $composableBuilder(
    column: $table.loginStreak,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastLoginDate => $composableBuilder(
    column: $table.lastLoginDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get preferencesJson => $composableBuilder(
    column: $table.preferencesJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get subscriptionTier => $composableBuilder(
    column: $table.subscriptionTier,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get subscriptionExpiresAt => $composableBuilder(
    column: $table.subscriptionExpiresAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$LocalPlayerProfilesTableTableManager
    extends
        RootTableManager<
          _$NonaDatabase,
          $LocalPlayerProfilesTable,
          LocalPlayerProfile,
          $$LocalPlayerProfilesTableFilterComposer,
          $$LocalPlayerProfilesTableOrderingComposer,
          $$LocalPlayerProfilesTableAnnotationComposer,
          $$LocalPlayerProfilesTableCreateCompanionBuilder,
          $$LocalPlayerProfilesTableUpdateCompanionBuilder,
          (
            LocalPlayerProfile,
            BaseReferences<
              _$NonaDatabase,
              $LocalPlayerProfilesTable,
              LocalPlayerProfile
            >,
          ),
          LocalPlayerProfile,
          PrefetchHooks Function()
        > {
  $$LocalPlayerProfilesTableTableManager(
    _$NonaDatabase db,
    $LocalPlayerProfilesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalPlayerProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalPlayerProfilesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$LocalPlayerProfilesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> accountScope = const Value.absent(),
                Value<String?> displayName = const Value.absent(),
                Value<String?> avatarKey = const Value.absent(),
                Value<int> xpTotal = const Value.absent(),
                Value<int> level = const Value.absent(),
                Value<int> loginStreak = const Value.absent(),
                Value<String?> lastLoginDate = const Value.absent(),
                Value<String> preferencesJson = const Value.absent(),
                Value<String> subscriptionTier = const Value.absent(),
                Value<DateTime?> subscriptionExpiresAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalPlayerProfilesCompanion(
                accountScope: accountScope,
                displayName: displayName,
                avatarKey: avatarKey,
                xpTotal: xpTotal,
                level: level,
                loginStreak: loginStreak,
                lastLoginDate: lastLoginDate,
                preferencesJson: preferencesJson,
                subscriptionTier: subscriptionTier,
                subscriptionExpiresAt: subscriptionExpiresAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String accountScope,
                Value<String?> displayName = const Value.absent(),
                Value<String?> avatarKey = const Value.absent(),
                Value<int> xpTotal = const Value.absent(),
                Value<int> level = const Value.absent(),
                Value<int> loginStreak = const Value.absent(),
                Value<String?> lastLoginDate = const Value.absent(),
                Value<String> preferencesJson = const Value.absent(),
                Value<String> subscriptionTier = const Value.absent(),
                Value<DateTime?> subscriptionExpiresAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalPlayerProfilesCompanion.insert(
                accountScope: accountScope,
                displayName: displayName,
                avatarKey: avatarKey,
                xpTotal: xpTotal,
                level: level,
                loginStreak: loginStreak,
                lastLoginDate: lastLoginDate,
                preferencesJson: preferencesJson,
                subscriptionTier: subscriptionTier,
                subscriptionExpiresAt: subscriptionExpiresAt,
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

typedef $$LocalPlayerProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$NonaDatabase,
      $LocalPlayerProfilesTable,
      LocalPlayerProfile,
      $$LocalPlayerProfilesTableFilterComposer,
      $$LocalPlayerProfilesTableOrderingComposer,
      $$LocalPlayerProfilesTableAnnotationComposer,
      $$LocalPlayerProfilesTableCreateCompanionBuilder,
      $$LocalPlayerProfilesTableUpdateCompanionBuilder,
      (
        LocalPlayerProfile,
        BaseReferences<
          _$NonaDatabase,
          $LocalPlayerProfilesTable,
          LocalPlayerProfile
        >,
      ),
      LocalPlayerProfile,
      PrefetchHooks Function()
    >;
typedef $$LocalPlayerStatsTableCreateCompanionBuilder =
    LocalPlayerStatsCompanion Function({
      required String accountScope,
      required String difficulty,
      Value<int> gamesStarted,
      Value<int> gamesWon,
      Value<int> gamesLost,
      Value<int?> bestTimeSeconds,
      Value<int?> averageTimeSeconds,
      Value<int> currentStreak,
      Value<int> bestStreak,
      Value<int> perfectGames,
      Value<int> noHintWins,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$LocalPlayerStatsTableUpdateCompanionBuilder =
    LocalPlayerStatsCompanion Function({
      Value<String> accountScope,
      Value<String> difficulty,
      Value<int> gamesStarted,
      Value<int> gamesWon,
      Value<int> gamesLost,
      Value<int?> bestTimeSeconds,
      Value<int?> averageTimeSeconds,
      Value<int> currentStreak,
      Value<int> bestStreak,
      Value<int> perfectGames,
      Value<int> noHintWins,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$LocalPlayerStatsTableFilterComposer
    extends Composer<_$NonaDatabase, $LocalPlayerStatsTable> {
  $$LocalPlayerStatsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get accountScope => $composableBuilder(
    column: $table.accountScope,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get gamesStarted => $composableBuilder(
    column: $table.gamesStarted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get gamesWon => $composableBuilder(
    column: $table.gamesWon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get gamesLost => $composableBuilder(
    column: $table.gamesLost,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get bestTimeSeconds => $composableBuilder(
    column: $table.bestTimeSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get averageTimeSeconds => $composableBuilder(
    column: $table.averageTimeSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentStreak => $composableBuilder(
    column: $table.currentStreak,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get bestStreak => $composableBuilder(
    column: $table.bestStreak,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get perfectGames => $composableBuilder(
    column: $table.perfectGames,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get noHintWins => $composableBuilder(
    column: $table.noHintWins,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalPlayerStatsTableOrderingComposer
    extends Composer<_$NonaDatabase, $LocalPlayerStatsTable> {
  $$LocalPlayerStatsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get accountScope => $composableBuilder(
    column: $table.accountScope,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get gamesStarted => $composableBuilder(
    column: $table.gamesStarted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get gamesWon => $composableBuilder(
    column: $table.gamesWon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get gamesLost => $composableBuilder(
    column: $table.gamesLost,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bestTimeSeconds => $composableBuilder(
    column: $table.bestTimeSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get averageTimeSeconds => $composableBuilder(
    column: $table.averageTimeSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentStreak => $composableBuilder(
    column: $table.currentStreak,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bestStreak => $composableBuilder(
    column: $table.bestStreak,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get perfectGames => $composableBuilder(
    column: $table.perfectGames,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get noHintWins => $composableBuilder(
    column: $table.noHintWins,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalPlayerStatsTableAnnotationComposer
    extends Composer<_$NonaDatabase, $LocalPlayerStatsTable> {
  $$LocalPlayerStatsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get accountScope => $composableBuilder(
    column: $table.accountScope,
    builder: (column) => column,
  );

  GeneratedColumn<String> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => column,
  );

  GeneratedColumn<int> get gamesStarted => $composableBuilder(
    column: $table.gamesStarted,
    builder: (column) => column,
  );

  GeneratedColumn<int> get gamesWon =>
      $composableBuilder(column: $table.gamesWon, builder: (column) => column);

  GeneratedColumn<int> get gamesLost =>
      $composableBuilder(column: $table.gamesLost, builder: (column) => column);

  GeneratedColumn<int> get bestTimeSeconds => $composableBuilder(
    column: $table.bestTimeSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get averageTimeSeconds => $composableBuilder(
    column: $table.averageTimeSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get currentStreak => $composableBuilder(
    column: $table.currentStreak,
    builder: (column) => column,
  );

  GeneratedColumn<int> get bestStreak => $composableBuilder(
    column: $table.bestStreak,
    builder: (column) => column,
  );

  GeneratedColumn<int> get perfectGames => $composableBuilder(
    column: $table.perfectGames,
    builder: (column) => column,
  );

  GeneratedColumn<int> get noHintWins => $composableBuilder(
    column: $table.noHintWins,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$LocalPlayerStatsTableTableManager
    extends
        RootTableManager<
          _$NonaDatabase,
          $LocalPlayerStatsTable,
          LocalPlayerStat,
          $$LocalPlayerStatsTableFilterComposer,
          $$LocalPlayerStatsTableOrderingComposer,
          $$LocalPlayerStatsTableAnnotationComposer,
          $$LocalPlayerStatsTableCreateCompanionBuilder,
          $$LocalPlayerStatsTableUpdateCompanionBuilder,
          (
            LocalPlayerStat,
            BaseReferences<
              _$NonaDatabase,
              $LocalPlayerStatsTable,
              LocalPlayerStat
            >,
          ),
          LocalPlayerStat,
          PrefetchHooks Function()
        > {
  $$LocalPlayerStatsTableTableManager(
    _$NonaDatabase db,
    $LocalPlayerStatsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalPlayerStatsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalPlayerStatsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalPlayerStatsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> accountScope = const Value.absent(),
                Value<String> difficulty = const Value.absent(),
                Value<int> gamesStarted = const Value.absent(),
                Value<int> gamesWon = const Value.absent(),
                Value<int> gamesLost = const Value.absent(),
                Value<int?> bestTimeSeconds = const Value.absent(),
                Value<int?> averageTimeSeconds = const Value.absent(),
                Value<int> currentStreak = const Value.absent(),
                Value<int> bestStreak = const Value.absent(),
                Value<int> perfectGames = const Value.absent(),
                Value<int> noHintWins = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalPlayerStatsCompanion(
                accountScope: accountScope,
                difficulty: difficulty,
                gamesStarted: gamesStarted,
                gamesWon: gamesWon,
                gamesLost: gamesLost,
                bestTimeSeconds: bestTimeSeconds,
                averageTimeSeconds: averageTimeSeconds,
                currentStreak: currentStreak,
                bestStreak: bestStreak,
                perfectGames: perfectGames,
                noHintWins: noHintWins,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String accountScope,
                required String difficulty,
                Value<int> gamesStarted = const Value.absent(),
                Value<int> gamesWon = const Value.absent(),
                Value<int> gamesLost = const Value.absent(),
                Value<int?> bestTimeSeconds = const Value.absent(),
                Value<int?> averageTimeSeconds = const Value.absent(),
                Value<int> currentStreak = const Value.absent(),
                Value<int> bestStreak = const Value.absent(),
                Value<int> perfectGames = const Value.absent(),
                Value<int> noHintWins = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalPlayerStatsCompanion.insert(
                accountScope: accountScope,
                difficulty: difficulty,
                gamesStarted: gamesStarted,
                gamesWon: gamesWon,
                gamesLost: gamesLost,
                bestTimeSeconds: bestTimeSeconds,
                averageTimeSeconds: averageTimeSeconds,
                currentStreak: currentStreak,
                bestStreak: bestStreak,
                perfectGames: perfectGames,
                noHintWins: noHintWins,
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

typedef $$LocalPlayerStatsTableProcessedTableManager =
    ProcessedTableManager<
      _$NonaDatabase,
      $LocalPlayerStatsTable,
      LocalPlayerStat,
      $$LocalPlayerStatsTableFilterComposer,
      $$LocalPlayerStatsTableOrderingComposer,
      $$LocalPlayerStatsTableAnnotationComposer,
      $$LocalPlayerStatsTableCreateCompanionBuilder,
      $$LocalPlayerStatsTableUpdateCompanionBuilder,
      (
        LocalPlayerStat,
        BaseReferences<_$NonaDatabase, $LocalPlayerStatsTable, LocalPlayerStat>,
      ),
      LocalPlayerStat,
      PrefetchHooks Function()
    >;
typedef $$LocalPlayerBadgesTableCreateCompanionBuilder =
    LocalPlayerBadgesCompanion Function({
      required String accountScope,
      required String badgeKey,
      Value<int> progress,
      Value<DateTime?> unlockedAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$LocalPlayerBadgesTableUpdateCompanionBuilder =
    LocalPlayerBadgesCompanion Function({
      Value<String> accountScope,
      Value<String> badgeKey,
      Value<int> progress,
      Value<DateTime?> unlockedAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$LocalPlayerBadgesTableFilterComposer
    extends Composer<_$NonaDatabase, $LocalPlayerBadgesTable> {
  $$LocalPlayerBadgesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get accountScope => $composableBuilder(
    column: $table.accountScope,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get badgeKey => $composableBuilder(
    column: $table.badgeKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get progress => $composableBuilder(
    column: $table.progress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get unlockedAt => $composableBuilder(
    column: $table.unlockedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalPlayerBadgesTableOrderingComposer
    extends Composer<_$NonaDatabase, $LocalPlayerBadgesTable> {
  $$LocalPlayerBadgesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get accountScope => $composableBuilder(
    column: $table.accountScope,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get badgeKey => $composableBuilder(
    column: $table.badgeKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get progress => $composableBuilder(
    column: $table.progress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get unlockedAt => $composableBuilder(
    column: $table.unlockedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalPlayerBadgesTableAnnotationComposer
    extends Composer<_$NonaDatabase, $LocalPlayerBadgesTable> {
  $$LocalPlayerBadgesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get accountScope => $composableBuilder(
    column: $table.accountScope,
    builder: (column) => column,
  );

  GeneratedColumn<String> get badgeKey =>
      $composableBuilder(column: $table.badgeKey, builder: (column) => column);

  GeneratedColumn<int> get progress =>
      $composableBuilder(column: $table.progress, builder: (column) => column);

  GeneratedColumn<DateTime> get unlockedAt => $composableBuilder(
    column: $table.unlockedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$LocalPlayerBadgesTableTableManager
    extends
        RootTableManager<
          _$NonaDatabase,
          $LocalPlayerBadgesTable,
          LocalPlayerBadge,
          $$LocalPlayerBadgesTableFilterComposer,
          $$LocalPlayerBadgesTableOrderingComposer,
          $$LocalPlayerBadgesTableAnnotationComposer,
          $$LocalPlayerBadgesTableCreateCompanionBuilder,
          $$LocalPlayerBadgesTableUpdateCompanionBuilder,
          (
            LocalPlayerBadge,
            BaseReferences<
              _$NonaDatabase,
              $LocalPlayerBadgesTable,
              LocalPlayerBadge
            >,
          ),
          LocalPlayerBadge,
          PrefetchHooks Function()
        > {
  $$LocalPlayerBadgesTableTableManager(
    _$NonaDatabase db,
    $LocalPlayerBadgesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalPlayerBadgesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalPlayerBadgesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalPlayerBadgesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> accountScope = const Value.absent(),
                Value<String> badgeKey = const Value.absent(),
                Value<int> progress = const Value.absent(),
                Value<DateTime?> unlockedAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalPlayerBadgesCompanion(
                accountScope: accountScope,
                badgeKey: badgeKey,
                progress: progress,
                unlockedAt: unlockedAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String accountScope,
                required String badgeKey,
                Value<int> progress = const Value.absent(),
                Value<DateTime?> unlockedAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalPlayerBadgesCompanion.insert(
                accountScope: accountScope,
                badgeKey: badgeKey,
                progress: progress,
                unlockedAt: unlockedAt,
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

typedef $$LocalPlayerBadgesTableProcessedTableManager =
    ProcessedTableManager<
      _$NonaDatabase,
      $LocalPlayerBadgesTable,
      LocalPlayerBadge,
      $$LocalPlayerBadgesTableFilterComposer,
      $$LocalPlayerBadgesTableOrderingComposer,
      $$LocalPlayerBadgesTableAnnotationComposer,
      $$LocalPlayerBadgesTableCreateCompanionBuilder,
      $$LocalPlayerBadgesTableUpdateCompanionBuilder,
      (
        LocalPlayerBadge,
        BaseReferences<
          _$NonaDatabase,
          $LocalPlayerBadgesTable,
          LocalPlayerBadge
        >,
      ),
      LocalPlayerBadge,
      PrefetchHooks Function()
    >;
typedef $$LocalSavedGamesTableCreateCompanionBuilder =
    LocalSavedGamesCompanion Function({
      required String accountScope,
      required String id,
      required String mode,
      required String difficulty,
      Value<String?> challengeDate,
      required String puzzleGrid,
      required String solutionGrid,
      required String currentGrid,
      Value<String> notesJson,
      Value<int> mistakesCount,
      Value<int> hintsUsed,
      Value<int> freeHintsUsed,
      Value<int> rewardedHintsUsed,
      Value<int> elapsedSeconds,
      Value<String> status,
      Value<DateTime> clientUpdatedAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$LocalSavedGamesTableUpdateCompanionBuilder =
    LocalSavedGamesCompanion Function({
      Value<String> accountScope,
      Value<String> id,
      Value<String> mode,
      Value<String> difficulty,
      Value<String?> challengeDate,
      Value<String> puzzleGrid,
      Value<String> solutionGrid,
      Value<String> currentGrid,
      Value<String> notesJson,
      Value<int> mistakesCount,
      Value<int> hintsUsed,
      Value<int> freeHintsUsed,
      Value<int> rewardedHintsUsed,
      Value<int> elapsedSeconds,
      Value<String> status,
      Value<DateTime> clientUpdatedAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$LocalSavedGamesTableFilterComposer
    extends Composer<_$NonaDatabase, $LocalSavedGamesTable> {
  $$LocalSavedGamesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get accountScope => $composableBuilder(
    column: $table.accountScope,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get challengeDate => $composableBuilder(
    column: $table.challengeDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get puzzleGrid => $composableBuilder(
    column: $table.puzzleGrid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get solutionGrid => $composableBuilder(
    column: $table.solutionGrid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currentGrid => $composableBuilder(
    column: $table.currentGrid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notesJson => $composableBuilder(
    column: $table.notesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get mistakesCount => $composableBuilder(
    column: $table.mistakesCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hintsUsed => $composableBuilder(
    column: $table.hintsUsed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get freeHintsUsed => $composableBuilder(
    column: $table.freeHintsUsed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rewardedHintsUsed => $composableBuilder(
    column: $table.rewardedHintsUsed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get elapsedSeconds => $composableBuilder(
    column: $table.elapsedSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get clientUpdatedAt => $composableBuilder(
    column: $table.clientUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalSavedGamesTableOrderingComposer
    extends Composer<_$NonaDatabase, $LocalSavedGamesTable> {
  $$LocalSavedGamesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get accountScope => $composableBuilder(
    column: $table.accountScope,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get challengeDate => $composableBuilder(
    column: $table.challengeDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get puzzleGrid => $composableBuilder(
    column: $table.puzzleGrid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get solutionGrid => $composableBuilder(
    column: $table.solutionGrid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currentGrid => $composableBuilder(
    column: $table.currentGrid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notesJson => $composableBuilder(
    column: $table.notesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mistakesCount => $composableBuilder(
    column: $table.mistakesCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hintsUsed => $composableBuilder(
    column: $table.hintsUsed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get freeHintsUsed => $composableBuilder(
    column: $table.freeHintsUsed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rewardedHintsUsed => $composableBuilder(
    column: $table.rewardedHintsUsed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get elapsedSeconds => $composableBuilder(
    column: $table.elapsedSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get clientUpdatedAt => $composableBuilder(
    column: $table.clientUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalSavedGamesTableAnnotationComposer
    extends Composer<_$NonaDatabase, $LocalSavedGamesTable> {
  $$LocalSavedGamesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get accountScope => $composableBuilder(
    column: $table.accountScope,
    builder: (column) => column,
  );

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get mode =>
      $composableBuilder(column: $table.mode, builder: (column) => column);

  GeneratedColumn<String> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => column,
  );

  GeneratedColumn<String> get challengeDate => $composableBuilder(
    column: $table.challengeDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get puzzleGrid => $composableBuilder(
    column: $table.puzzleGrid,
    builder: (column) => column,
  );

  GeneratedColumn<String> get solutionGrid => $composableBuilder(
    column: $table.solutionGrid,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currentGrid => $composableBuilder(
    column: $table.currentGrid,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notesJson =>
      $composableBuilder(column: $table.notesJson, builder: (column) => column);

  GeneratedColumn<int> get mistakesCount => $composableBuilder(
    column: $table.mistakesCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get hintsUsed =>
      $composableBuilder(column: $table.hintsUsed, builder: (column) => column);

  GeneratedColumn<int> get freeHintsUsed => $composableBuilder(
    column: $table.freeHintsUsed,
    builder: (column) => column,
  );

  GeneratedColumn<int> get rewardedHintsUsed => $composableBuilder(
    column: $table.rewardedHintsUsed,
    builder: (column) => column,
  );

  GeneratedColumn<int> get elapsedSeconds => $composableBuilder(
    column: $table.elapsedSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get clientUpdatedAt => $composableBuilder(
    column: $table.clientUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$LocalSavedGamesTableTableManager
    extends
        RootTableManager<
          _$NonaDatabase,
          $LocalSavedGamesTable,
          LocalSavedGame,
          $$LocalSavedGamesTableFilterComposer,
          $$LocalSavedGamesTableOrderingComposer,
          $$LocalSavedGamesTableAnnotationComposer,
          $$LocalSavedGamesTableCreateCompanionBuilder,
          $$LocalSavedGamesTableUpdateCompanionBuilder,
          (
            LocalSavedGame,
            BaseReferences<
              _$NonaDatabase,
              $LocalSavedGamesTable,
              LocalSavedGame
            >,
          ),
          LocalSavedGame,
          PrefetchHooks Function()
        > {
  $$LocalSavedGamesTableTableManager(
    _$NonaDatabase db,
    $LocalSavedGamesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalSavedGamesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalSavedGamesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalSavedGamesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> accountScope = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> mode = const Value.absent(),
                Value<String> difficulty = const Value.absent(),
                Value<String?> challengeDate = const Value.absent(),
                Value<String> puzzleGrid = const Value.absent(),
                Value<String> solutionGrid = const Value.absent(),
                Value<String> currentGrid = const Value.absent(),
                Value<String> notesJson = const Value.absent(),
                Value<int> mistakesCount = const Value.absent(),
                Value<int> hintsUsed = const Value.absent(),
                Value<int> freeHintsUsed = const Value.absent(),
                Value<int> rewardedHintsUsed = const Value.absent(),
                Value<int> elapsedSeconds = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> clientUpdatedAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalSavedGamesCompanion(
                accountScope: accountScope,
                id: id,
                mode: mode,
                difficulty: difficulty,
                challengeDate: challengeDate,
                puzzleGrid: puzzleGrid,
                solutionGrid: solutionGrid,
                currentGrid: currentGrid,
                notesJson: notesJson,
                mistakesCount: mistakesCount,
                hintsUsed: hintsUsed,
                freeHintsUsed: freeHintsUsed,
                rewardedHintsUsed: rewardedHintsUsed,
                elapsedSeconds: elapsedSeconds,
                status: status,
                clientUpdatedAt: clientUpdatedAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String accountScope,
                required String id,
                required String mode,
                required String difficulty,
                Value<String?> challengeDate = const Value.absent(),
                required String puzzleGrid,
                required String solutionGrid,
                required String currentGrid,
                Value<String> notesJson = const Value.absent(),
                Value<int> mistakesCount = const Value.absent(),
                Value<int> hintsUsed = const Value.absent(),
                Value<int> freeHintsUsed = const Value.absent(),
                Value<int> rewardedHintsUsed = const Value.absent(),
                Value<int> elapsedSeconds = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> clientUpdatedAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalSavedGamesCompanion.insert(
                accountScope: accountScope,
                id: id,
                mode: mode,
                difficulty: difficulty,
                challengeDate: challengeDate,
                puzzleGrid: puzzleGrid,
                solutionGrid: solutionGrid,
                currentGrid: currentGrid,
                notesJson: notesJson,
                mistakesCount: mistakesCount,
                hintsUsed: hintsUsed,
                freeHintsUsed: freeHintsUsed,
                rewardedHintsUsed: rewardedHintsUsed,
                elapsedSeconds: elapsedSeconds,
                status: status,
                clientUpdatedAt: clientUpdatedAt,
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

typedef $$LocalSavedGamesTableProcessedTableManager =
    ProcessedTableManager<
      _$NonaDatabase,
      $LocalSavedGamesTable,
      LocalSavedGame,
      $$LocalSavedGamesTableFilterComposer,
      $$LocalSavedGamesTableOrderingComposer,
      $$LocalSavedGamesTableAnnotationComposer,
      $$LocalSavedGamesTableCreateCompanionBuilder,
      $$LocalSavedGamesTableUpdateCompanionBuilder,
      (
        LocalSavedGame,
        BaseReferences<_$NonaDatabase, $LocalSavedGamesTable, LocalSavedGame>,
      ),
      LocalSavedGame,
      PrefetchHooks Function()
    >;
typedef $$LocalDailyCompletionsTableCreateCompanionBuilder =
    LocalDailyCompletionsCompanion Function({
      required String accountScope,
      required String challengeDate,
      required int elapsedSeconds,
      Value<int> mistakesCount,
      Value<DateTime> completedAt,
      Value<int> rowid,
    });
typedef $$LocalDailyCompletionsTableUpdateCompanionBuilder =
    LocalDailyCompletionsCompanion Function({
      Value<String> accountScope,
      Value<String> challengeDate,
      Value<int> elapsedSeconds,
      Value<int> mistakesCount,
      Value<DateTime> completedAt,
      Value<int> rowid,
    });

class $$LocalDailyCompletionsTableFilterComposer
    extends Composer<_$NonaDatabase, $LocalDailyCompletionsTable> {
  $$LocalDailyCompletionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get accountScope => $composableBuilder(
    column: $table.accountScope,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get challengeDate => $composableBuilder(
    column: $table.challengeDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get elapsedSeconds => $composableBuilder(
    column: $table.elapsedSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get mistakesCount => $composableBuilder(
    column: $table.mistakesCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalDailyCompletionsTableOrderingComposer
    extends Composer<_$NonaDatabase, $LocalDailyCompletionsTable> {
  $$LocalDailyCompletionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get accountScope => $composableBuilder(
    column: $table.accountScope,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get challengeDate => $composableBuilder(
    column: $table.challengeDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get elapsedSeconds => $composableBuilder(
    column: $table.elapsedSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mistakesCount => $composableBuilder(
    column: $table.mistakesCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalDailyCompletionsTableAnnotationComposer
    extends Composer<_$NonaDatabase, $LocalDailyCompletionsTable> {
  $$LocalDailyCompletionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get accountScope => $composableBuilder(
    column: $table.accountScope,
    builder: (column) => column,
  );

  GeneratedColumn<String> get challengeDate => $composableBuilder(
    column: $table.challengeDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get elapsedSeconds => $composableBuilder(
    column: $table.elapsedSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get mistakesCount => $composableBuilder(
    column: $table.mistakesCount,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );
}

class $$LocalDailyCompletionsTableTableManager
    extends
        RootTableManager<
          _$NonaDatabase,
          $LocalDailyCompletionsTable,
          LocalDailyCompletion,
          $$LocalDailyCompletionsTableFilterComposer,
          $$LocalDailyCompletionsTableOrderingComposer,
          $$LocalDailyCompletionsTableAnnotationComposer,
          $$LocalDailyCompletionsTableCreateCompanionBuilder,
          $$LocalDailyCompletionsTableUpdateCompanionBuilder,
          (
            LocalDailyCompletion,
            BaseReferences<
              _$NonaDatabase,
              $LocalDailyCompletionsTable,
              LocalDailyCompletion
            >,
          ),
          LocalDailyCompletion,
          PrefetchHooks Function()
        > {
  $$LocalDailyCompletionsTableTableManager(
    _$NonaDatabase db,
    $LocalDailyCompletionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalDailyCompletionsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$LocalDailyCompletionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$LocalDailyCompletionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> accountScope = const Value.absent(),
                Value<String> challengeDate = const Value.absent(),
                Value<int> elapsedSeconds = const Value.absent(),
                Value<int> mistakesCount = const Value.absent(),
                Value<DateTime> completedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalDailyCompletionsCompanion(
                accountScope: accountScope,
                challengeDate: challengeDate,
                elapsedSeconds: elapsedSeconds,
                mistakesCount: mistakesCount,
                completedAt: completedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String accountScope,
                required String challengeDate,
                required int elapsedSeconds,
                Value<int> mistakesCount = const Value.absent(),
                Value<DateTime> completedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalDailyCompletionsCompanion.insert(
                accountScope: accountScope,
                challengeDate: challengeDate,
                elapsedSeconds: elapsedSeconds,
                mistakesCount: mistakesCount,
                completedAt: completedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalDailyCompletionsTableProcessedTableManager =
    ProcessedTableManager<
      _$NonaDatabase,
      $LocalDailyCompletionsTable,
      LocalDailyCompletion,
      $$LocalDailyCompletionsTableFilterComposer,
      $$LocalDailyCompletionsTableOrderingComposer,
      $$LocalDailyCompletionsTableAnnotationComposer,
      $$LocalDailyCompletionsTableCreateCompanionBuilder,
      $$LocalDailyCompletionsTableUpdateCompanionBuilder,
      (
        LocalDailyCompletion,
        BaseReferences<
          _$NonaDatabase,
          $LocalDailyCompletionsTable,
          LocalDailyCompletion
        >,
      ),
      LocalDailyCompletion,
      PrefetchHooks Function()
    >;
typedef $$SyncQueueEntriesTableCreateCompanionBuilder =
    SyncQueueEntriesCompanion Function({
      Value<int> id,
      required String accountScope,
      required String entityType,
      required String entityKey,
      required String operation,
      required String payloadJson,
      required DateTime clientUpdatedAt,
      Value<int> retryCount,
      Value<String?> lastError,
      Value<DateTime> createdAt,
    });
typedef $$SyncQueueEntriesTableUpdateCompanionBuilder =
    SyncQueueEntriesCompanion Function({
      Value<int> id,
      Value<String> accountScope,
      Value<String> entityType,
      Value<String> entityKey,
      Value<String> operation,
      Value<String> payloadJson,
      Value<DateTime> clientUpdatedAt,
      Value<int> retryCount,
      Value<String?> lastError,
      Value<DateTime> createdAt,
    });

class $$SyncQueueEntriesTableFilterComposer
    extends Composer<_$NonaDatabase, $SyncQueueEntriesTable> {
  $$SyncQueueEntriesTableFilterComposer({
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

  ColumnFilters<String> get accountScope => $composableBuilder(
    column: $table.accountScope,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityKey => $composableBuilder(
    column: $table.entityKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get clientUpdatedAt => $composableBuilder(
    column: $table.clientUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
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

class $$SyncQueueEntriesTableOrderingComposer
    extends Composer<_$NonaDatabase, $SyncQueueEntriesTable> {
  $$SyncQueueEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get accountScope => $composableBuilder(
    column: $table.accountScope,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityKey => $composableBuilder(
    column: $table.entityKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get clientUpdatedAt => $composableBuilder(
    column: $table.clientUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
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

class $$SyncQueueEntriesTableAnnotationComposer
    extends Composer<_$NonaDatabase, $SyncQueueEntriesTable> {
  $$SyncQueueEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get accountScope => $composableBuilder(
    column: $table.accountScope,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entityKey =>
      $composableBuilder(column: $table.entityKey, builder: (column) => column);

  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get clientUpdatedAt => $composableBuilder(
    column: $table.clientUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$SyncQueueEntriesTableTableManager
    extends
        RootTableManager<
          _$NonaDatabase,
          $SyncQueueEntriesTable,
          SyncQueueEntry,
          $$SyncQueueEntriesTableFilterComposer,
          $$SyncQueueEntriesTableOrderingComposer,
          $$SyncQueueEntriesTableAnnotationComposer,
          $$SyncQueueEntriesTableCreateCompanionBuilder,
          $$SyncQueueEntriesTableUpdateCompanionBuilder,
          (
            SyncQueueEntry,
            BaseReferences<
              _$NonaDatabase,
              $SyncQueueEntriesTable,
              SyncQueueEntry
            >,
          ),
          SyncQueueEntry,
          PrefetchHooks Function()
        > {
  $$SyncQueueEntriesTableTableManager(
    _$NonaDatabase db,
    $SyncQueueEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncQueueEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncQueueEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncQueueEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> accountScope = const Value.absent(),
                Value<String> entityType = const Value.absent(),
                Value<String> entityKey = const Value.absent(),
                Value<String> operation = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<DateTime> clientUpdatedAt = const Value.absent(),
                Value<int> retryCount = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => SyncQueueEntriesCompanion(
                id: id,
                accountScope: accountScope,
                entityType: entityType,
                entityKey: entityKey,
                operation: operation,
                payloadJson: payloadJson,
                clientUpdatedAt: clientUpdatedAt,
                retryCount: retryCount,
                lastError: lastError,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String accountScope,
                required String entityType,
                required String entityKey,
                required String operation,
                required String payloadJson,
                required DateTime clientUpdatedAt,
                Value<int> retryCount = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => SyncQueueEntriesCompanion.insert(
                id: id,
                accountScope: accountScope,
                entityType: entityType,
                entityKey: entityKey,
                operation: operation,
                payloadJson: payloadJson,
                clientUpdatedAt: clientUpdatedAt,
                retryCount: retryCount,
                lastError: lastError,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncQueueEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$NonaDatabase,
      $SyncQueueEntriesTable,
      SyncQueueEntry,
      $$SyncQueueEntriesTableFilterComposer,
      $$SyncQueueEntriesTableOrderingComposer,
      $$SyncQueueEntriesTableAnnotationComposer,
      $$SyncQueueEntriesTableCreateCompanionBuilder,
      $$SyncQueueEntriesTableUpdateCompanionBuilder,
      (
        SyncQueueEntry,
        BaseReferences<_$NonaDatabase, $SyncQueueEntriesTable, SyncQueueEntry>,
      ),
      SyncQueueEntry,
      PrefetchHooks Function()
    >;

class $NonaDatabaseManager {
  final _$NonaDatabase _db;
  $NonaDatabaseManager(this._db);
  $$LocalPlayerProfilesTableTableManager get localPlayerProfiles =>
      $$LocalPlayerProfilesTableTableManager(_db, _db.localPlayerProfiles);
  $$LocalPlayerStatsTableTableManager get localPlayerStats =>
      $$LocalPlayerStatsTableTableManager(_db, _db.localPlayerStats);
  $$LocalPlayerBadgesTableTableManager get localPlayerBadges =>
      $$LocalPlayerBadgesTableTableManager(_db, _db.localPlayerBadges);
  $$LocalSavedGamesTableTableManager get localSavedGames =>
      $$LocalSavedGamesTableTableManager(_db, _db.localSavedGames);
  $$LocalDailyCompletionsTableTableManager get localDailyCompletions =>
      $$LocalDailyCompletionsTableTableManager(_db, _db.localDailyCompletions);
  $$SyncQueueEntriesTableTableManager get syncQueueEntries =>
      $$SyncQueueEntriesTableTableManager(_db, _db.syncQueueEntries);
}
