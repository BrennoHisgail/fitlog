// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ExerciciosTable extends Exercicios
    with TableInfo<$ExerciciosTable, ExercicioData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExerciciosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<SyncStatus, String> syncStatus =
      GeneratedColumn<String>(
        'sync_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: Constant(SyncStatus.pendingCreate.name),
      ).withConverter<SyncStatus>($ExerciciosTable.$convertersyncStatus);
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _grupoMuscularMeta = const VerificationMeta(
    'grupoMuscular',
  );
  @override
  late final GeneratedColumn<String> grupoMuscular = GeneratedColumn<String>(
    'grupo_muscular',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _equipamentoMeta = const VerificationMeta(
    'equipamento',
  );
  @override
  late final GeneratedColumn<String> equipamento = GeneratedColumn<String>(
    'equipamento',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ajustesMeta = const VerificationMeta(
    'ajustes',
  );
  @override
  late final GeneratedColumn<String> ajustes = GeneratedColumn<String>(
    'ajustes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fotoLocalMeta = const VerificationMeta(
    'fotoLocal',
  );
  @override
  late final GeneratedColumn<String> fotoLocal = GeneratedColumn<String>(
    'foto_local',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fotoUrlMeta = const VerificationMeta(
    'fotoUrl',
  );
  @override
  late final GeneratedColumn<String> fotoUrl = GeneratedColumn<String>(
    'foto_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    deletedAt,
    syncStatus,
    nome,
    grupoMuscular,
    equipamento,
    ajustes,
    fotoLocal,
    fotoUrl,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exercicios';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExercicioData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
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
    if (data.containsKey('nome')) {
      context.handle(
        _nomeMeta,
        nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta),
      );
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('grupo_muscular')) {
      context.handle(
        _grupoMuscularMeta,
        grupoMuscular.isAcceptableOrUnknown(
          data['grupo_muscular']!,
          _grupoMuscularMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_grupoMuscularMeta);
    }
    if (data.containsKey('equipamento')) {
      context.handle(
        _equipamentoMeta,
        equipamento.isAcceptableOrUnknown(
          data['equipamento']!,
          _equipamentoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_equipamentoMeta);
    }
    if (data.containsKey('ajustes')) {
      context.handle(
        _ajustesMeta,
        ajustes.isAcceptableOrUnknown(data['ajustes']!, _ajustesMeta),
      );
    }
    if (data.containsKey('foto_local')) {
      context.handle(
        _fotoLocalMeta,
        fotoLocal.isAcceptableOrUnknown(data['foto_local']!, _fotoLocalMeta),
      );
    }
    if (data.containsKey('foto_url')) {
      context.handle(
        _fotoUrlMeta,
        fotoUrl.isAcceptableOrUnknown(data['foto_url']!, _fotoUrlMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExercicioData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExercicioData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: $ExerciciosTable.$convertersyncStatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}sync_status'],
        )!,
      ),
      nome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome'],
      )!,
      grupoMuscular: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}grupo_muscular'],
      )!,
      equipamento: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}equipamento'],
      )!,
      ajustes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ajustes'],
      ),
      fotoLocal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}foto_local'],
      ),
      fotoUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}foto_url'],
      ),
    );
  }

  @override
  $ExerciciosTable createAlias(String alias) {
    return $ExerciciosTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<SyncStatus, String, String> $convertersyncStatus =
      const EnumNameConverter<SyncStatus>(SyncStatus.values);
}

class ExercicioData extends DataClass implements Insertable<ExercicioData> {
  /// UUID gerado no próprio aparelho.
  final String id;

  /// Data da última alteração; vence a mais recente em caso de conflito.
  final DateTime updatedAt;

  /// Exclusão lógica: o registro some das listas, mas continua no banco.
  final DateTime? deletedAt;
  final SyncStatus syncStatus;
  final String nome;
  final String grupoMuscular;
  final String equipamento;

  /// Ajustes da máquina anotados pelo usuário (altura do banco, encosto...).
  final String? ajustes;

  /// Caminho da foto no aparelho.
  final String? fotoLocal;

  /// Caminho da foto no Supabase Storage (preenchido após o upload).
  final String? fotoUrl;
  const ExercicioData({
    required this.id,
    required this.updatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.nome,
    required this.grupoMuscular,
    required this.equipamento,
    this.ajustes,
    this.fotoLocal,
    this.fotoUrl,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    {
      map['sync_status'] = Variable<String>(
        $ExerciciosTable.$convertersyncStatus.toSql(syncStatus),
      );
    }
    map['nome'] = Variable<String>(nome);
    map['grupo_muscular'] = Variable<String>(grupoMuscular);
    map['equipamento'] = Variable<String>(equipamento);
    if (!nullToAbsent || ajustes != null) {
      map['ajustes'] = Variable<String>(ajustes);
    }
    if (!nullToAbsent || fotoLocal != null) {
      map['foto_local'] = Variable<String>(fotoLocal);
    }
    if (!nullToAbsent || fotoUrl != null) {
      map['foto_url'] = Variable<String>(fotoUrl);
    }
    return map;
  }

  ExerciciosCompanion toCompanion(bool nullToAbsent) {
    return ExerciciosCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      nome: Value(nome),
      grupoMuscular: Value(grupoMuscular),
      equipamento: Value(equipamento),
      ajustes: ajustes == null && nullToAbsent
          ? const Value.absent()
          : Value(ajustes),
      fotoLocal: fotoLocal == null && nullToAbsent
          ? const Value.absent()
          : Value(fotoLocal),
      fotoUrl: fotoUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(fotoUrl),
    );
  }

  factory ExercicioData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExercicioData(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: $ExerciciosTable.$convertersyncStatus.fromJson(
        serializer.fromJson<String>(json['syncStatus']),
      ),
      nome: serializer.fromJson<String>(json['nome']),
      grupoMuscular: serializer.fromJson<String>(json['grupoMuscular']),
      equipamento: serializer.fromJson<String>(json['equipamento']),
      ajustes: serializer.fromJson<String?>(json['ajustes']),
      fotoLocal: serializer.fromJson<String?>(json['fotoLocal']),
      fotoUrl: serializer.fromJson<String?>(json['fotoUrl']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(
        $ExerciciosTable.$convertersyncStatus.toJson(syncStatus),
      ),
      'nome': serializer.toJson<String>(nome),
      'grupoMuscular': serializer.toJson<String>(grupoMuscular),
      'equipamento': serializer.toJson<String>(equipamento),
      'ajustes': serializer.toJson<String?>(ajustes),
      'fotoLocal': serializer.toJson<String?>(fotoLocal),
      'fotoUrl': serializer.toJson<String?>(fotoUrl),
    };
  }

  ExercicioData copyWith({
    String? id,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    SyncStatus? syncStatus,
    String? nome,
    String? grupoMuscular,
    String? equipamento,
    Value<String?> ajustes = const Value.absent(),
    Value<String?> fotoLocal = const Value.absent(),
    Value<String?> fotoUrl = const Value.absent(),
  }) => ExercicioData(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    nome: nome ?? this.nome,
    grupoMuscular: grupoMuscular ?? this.grupoMuscular,
    equipamento: equipamento ?? this.equipamento,
    ajustes: ajustes.present ? ajustes.value : this.ajustes,
    fotoLocal: fotoLocal.present ? fotoLocal.value : this.fotoLocal,
    fotoUrl: fotoUrl.present ? fotoUrl.value : this.fotoUrl,
  );
  ExercicioData copyWithCompanion(ExerciciosCompanion data) {
    return ExercicioData(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      nome: data.nome.present ? data.nome.value : this.nome,
      grupoMuscular: data.grupoMuscular.present
          ? data.grupoMuscular.value
          : this.grupoMuscular,
      equipamento: data.equipamento.present
          ? data.equipamento.value
          : this.equipamento,
      ajustes: data.ajustes.present ? data.ajustes.value : this.ajustes,
      fotoLocal: data.fotoLocal.present ? data.fotoLocal.value : this.fotoLocal,
      fotoUrl: data.fotoUrl.present ? data.fotoUrl.value : this.fotoUrl,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExercicioData(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('nome: $nome, ')
          ..write('grupoMuscular: $grupoMuscular, ')
          ..write('equipamento: $equipamento, ')
          ..write('ajustes: $ajustes, ')
          ..write('fotoLocal: $fotoLocal, ')
          ..write('fotoUrl: $fotoUrl')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    deletedAt,
    syncStatus,
    nome,
    grupoMuscular,
    equipamento,
    ajustes,
    fotoLocal,
    fotoUrl,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExercicioData &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.nome == this.nome &&
          other.grupoMuscular == this.grupoMuscular &&
          other.equipamento == this.equipamento &&
          other.ajustes == this.ajustes &&
          other.fotoLocal == this.fotoLocal &&
          other.fotoUrl == this.fotoUrl);
}

class ExerciciosCompanion extends UpdateCompanion<ExercicioData> {
  final Value<String> id;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<SyncStatus> syncStatus;
  final Value<String> nome;
  final Value<String> grupoMuscular;
  final Value<String> equipamento;
  final Value<String?> ajustes;
  final Value<String?> fotoLocal;
  final Value<String?> fotoUrl;
  final Value<int> rowid;
  const ExerciciosCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.nome = const Value.absent(),
    this.grupoMuscular = const Value.absent(),
    this.equipamento = const Value.absent(),
    this.ajustes = const Value.absent(),
    this.fotoLocal = const Value.absent(),
    this.fotoUrl = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExerciciosCompanion.insert({
    required String id,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required String nome,
    required String grupoMuscular,
    required String equipamento,
    this.ajustes = const Value.absent(),
    this.fotoLocal = const Value.absent(),
    this.fotoUrl = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       nome = Value(nome),
       grupoMuscular = Value(grupoMuscular),
       equipamento = Value(equipamento);
  static Insertable<ExercicioData> custom({
    Expression<String>? id,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<String>? nome,
    Expression<String>? grupoMuscular,
    Expression<String>? equipamento,
    Expression<String>? ajustes,
    Expression<String>? fotoLocal,
    Expression<String>? fotoUrl,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (nome != null) 'nome': nome,
      if (grupoMuscular != null) 'grupo_muscular': grupoMuscular,
      if (equipamento != null) 'equipamento': equipamento,
      if (ajustes != null) 'ajustes': ajustes,
      if (fotoLocal != null) 'foto_local': fotoLocal,
      if (fotoUrl != null) 'foto_url': fotoUrl,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExerciciosCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<SyncStatus>? syncStatus,
    Value<String>? nome,
    Value<String>? grupoMuscular,
    Value<String>? equipamento,
    Value<String?>? ajustes,
    Value<String?>? fotoLocal,
    Value<String?>? fotoUrl,
    Value<int>? rowid,
  }) {
    return ExerciciosCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      nome: nome ?? this.nome,
      grupoMuscular: grupoMuscular ?? this.grupoMuscular,
      equipamento: equipamento ?? this.equipamento,
      ajustes: ajustes ?? this.ajustes,
      fotoLocal: fotoLocal ?? this.fotoLocal,
      fotoUrl: fotoUrl ?? this.fotoUrl,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(
        $ExerciciosTable.$convertersyncStatus.toSql(syncStatus.value),
      );
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (grupoMuscular.present) {
      map['grupo_muscular'] = Variable<String>(grupoMuscular.value);
    }
    if (equipamento.present) {
      map['equipamento'] = Variable<String>(equipamento.value);
    }
    if (ajustes.present) {
      map['ajustes'] = Variable<String>(ajustes.value);
    }
    if (fotoLocal.present) {
      map['foto_local'] = Variable<String>(fotoLocal.value);
    }
    if (fotoUrl.present) {
      map['foto_url'] = Variable<String>(fotoUrl.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExerciciosCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('nome: $nome, ')
          ..write('grupoMuscular: $grupoMuscular, ')
          ..write('equipamento: $equipamento, ')
          ..write('ajustes: $ajustes, ')
          ..write('fotoLocal: $fotoLocal, ')
          ..write('fotoUrl: $fotoUrl, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TreinosTable extends Treinos with TableInfo<$TreinosTable, TreinoData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TreinosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<SyncStatus, String> syncStatus =
      GeneratedColumn<String>(
        'sync_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: Constant(SyncStatus.pendingCreate.name),
      ).withConverter<SyncStatus>($TreinosTable.$convertersyncStatus);
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _objetivoMeta = const VerificationMeta(
    'objetivo',
  );
  @override
  late final GeneratedColumn<String> objetivo = GeneratedColumn<String>(
    'objetivo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _diaSemanaMeta = const VerificationMeta(
    'diaSemana',
  );
  @override
  late final GeneratedColumn<int> diaSemana = GeneratedColumn<int>(
    'dia_semana',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ativoMeta = const VerificationMeta('ativo');
  @override
  late final GeneratedColumn<bool> ativo = GeneratedColumn<bool>(
    'ativo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("ativo" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    deletedAt,
    syncStatus,
    nome,
    objetivo,
    diaSemana,
    ativo,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'treinos';
  @override
  VerificationContext validateIntegrity(
    Insertable<TreinoData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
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
    if (data.containsKey('nome')) {
      context.handle(
        _nomeMeta,
        nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta),
      );
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('objetivo')) {
      context.handle(
        _objetivoMeta,
        objetivo.isAcceptableOrUnknown(data['objetivo']!, _objetivoMeta),
      );
    }
    if (data.containsKey('dia_semana')) {
      context.handle(
        _diaSemanaMeta,
        diaSemana.isAcceptableOrUnknown(data['dia_semana']!, _diaSemanaMeta),
      );
    }
    if (data.containsKey('ativo')) {
      context.handle(
        _ativoMeta,
        ativo.isAcceptableOrUnknown(data['ativo']!, _ativoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TreinoData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TreinoData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: $TreinosTable.$convertersyncStatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}sync_status'],
        )!,
      ),
      nome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome'],
      )!,
      objetivo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}objetivo'],
      ),
      diaSemana: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dia_semana'],
      ),
      ativo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}ativo'],
      )!,
    );
  }

  @override
  $TreinosTable createAlias(String alias) {
    return $TreinosTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<SyncStatus, String, String> $convertersyncStatus =
      const EnumNameConverter<SyncStatus>(SyncStatus.values);
}

class TreinoData extends DataClass implements Insertable<TreinoData> {
  /// UUID gerado no próprio aparelho.
  final String id;

  /// Data da última alteração; vence a mais recente em caso de conflito.
  final DateTime updatedAt;

  /// Exclusão lógica: o registro some das listas, mas continua no banco.
  final DateTime? deletedAt;
  final SyncStatus syncStatus;
  final String nome;
  final String? objetivo;

  /// 1 = segunda ... 7 = domingo (igual a DateTime.weekday). Nulo = sem dia fixo.
  final int? diaSemana;
  final bool ativo;
  const TreinoData({
    required this.id,
    required this.updatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.nome,
    this.objetivo,
    this.diaSemana,
    required this.ativo,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    {
      map['sync_status'] = Variable<String>(
        $TreinosTable.$convertersyncStatus.toSql(syncStatus),
      );
    }
    map['nome'] = Variable<String>(nome);
    if (!nullToAbsent || objetivo != null) {
      map['objetivo'] = Variable<String>(objetivo);
    }
    if (!nullToAbsent || diaSemana != null) {
      map['dia_semana'] = Variable<int>(diaSemana);
    }
    map['ativo'] = Variable<bool>(ativo);
    return map;
  }

  TreinosCompanion toCompanion(bool nullToAbsent) {
    return TreinosCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      nome: Value(nome),
      objetivo: objetivo == null && nullToAbsent
          ? const Value.absent()
          : Value(objetivo),
      diaSemana: diaSemana == null && nullToAbsent
          ? const Value.absent()
          : Value(diaSemana),
      ativo: Value(ativo),
    );
  }

  factory TreinoData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TreinoData(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: $TreinosTable.$convertersyncStatus.fromJson(
        serializer.fromJson<String>(json['syncStatus']),
      ),
      nome: serializer.fromJson<String>(json['nome']),
      objetivo: serializer.fromJson<String?>(json['objetivo']),
      diaSemana: serializer.fromJson<int?>(json['diaSemana']),
      ativo: serializer.fromJson<bool>(json['ativo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(
        $TreinosTable.$convertersyncStatus.toJson(syncStatus),
      ),
      'nome': serializer.toJson<String>(nome),
      'objetivo': serializer.toJson<String?>(objetivo),
      'diaSemana': serializer.toJson<int?>(diaSemana),
      'ativo': serializer.toJson<bool>(ativo),
    };
  }

  TreinoData copyWith({
    String? id,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    SyncStatus? syncStatus,
    String? nome,
    Value<String?> objetivo = const Value.absent(),
    Value<int?> diaSemana = const Value.absent(),
    bool? ativo,
  }) => TreinoData(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    nome: nome ?? this.nome,
    objetivo: objetivo.present ? objetivo.value : this.objetivo,
    diaSemana: diaSemana.present ? diaSemana.value : this.diaSemana,
    ativo: ativo ?? this.ativo,
  );
  TreinoData copyWithCompanion(TreinosCompanion data) {
    return TreinoData(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      nome: data.nome.present ? data.nome.value : this.nome,
      objetivo: data.objetivo.present ? data.objetivo.value : this.objetivo,
      diaSemana: data.diaSemana.present ? data.diaSemana.value : this.diaSemana,
      ativo: data.ativo.present ? data.ativo.value : this.ativo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TreinoData(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('nome: $nome, ')
          ..write('objetivo: $objetivo, ')
          ..write('diaSemana: $diaSemana, ')
          ..write('ativo: $ativo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    deletedAt,
    syncStatus,
    nome,
    objetivo,
    diaSemana,
    ativo,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TreinoData &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.nome == this.nome &&
          other.objetivo == this.objetivo &&
          other.diaSemana == this.diaSemana &&
          other.ativo == this.ativo);
}

class TreinosCompanion extends UpdateCompanion<TreinoData> {
  final Value<String> id;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<SyncStatus> syncStatus;
  final Value<String> nome;
  final Value<String?> objetivo;
  final Value<int?> diaSemana;
  final Value<bool> ativo;
  final Value<int> rowid;
  const TreinosCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.nome = const Value.absent(),
    this.objetivo = const Value.absent(),
    this.diaSemana = const Value.absent(),
    this.ativo = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TreinosCompanion.insert({
    required String id,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required String nome,
    this.objetivo = const Value.absent(),
    this.diaSemana = const Value.absent(),
    this.ativo = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       nome = Value(nome);
  static Insertable<TreinoData> custom({
    Expression<String>? id,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<String>? nome,
    Expression<String>? objetivo,
    Expression<int>? diaSemana,
    Expression<bool>? ativo,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (nome != null) 'nome': nome,
      if (objetivo != null) 'objetivo': objetivo,
      if (diaSemana != null) 'dia_semana': diaSemana,
      if (ativo != null) 'ativo': ativo,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TreinosCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<SyncStatus>? syncStatus,
    Value<String>? nome,
    Value<String?>? objetivo,
    Value<int?>? diaSemana,
    Value<bool>? ativo,
    Value<int>? rowid,
  }) {
    return TreinosCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      nome: nome ?? this.nome,
      objetivo: objetivo ?? this.objetivo,
      diaSemana: diaSemana ?? this.diaSemana,
      ativo: ativo ?? this.ativo,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(
        $TreinosTable.$convertersyncStatus.toSql(syncStatus.value),
      );
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (objetivo.present) {
      map['objetivo'] = Variable<String>(objetivo.value);
    }
    if (diaSemana.present) {
      map['dia_semana'] = Variable<int>(diaSemana.value);
    }
    if (ativo.present) {
      map['ativo'] = Variable<bool>(ativo.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TreinosCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('nome: $nome, ')
          ..write('objetivo: $objetivo, ')
          ..write('diaSemana: $diaSemana, ')
          ..write('ativo: $ativo, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TreinoExerciciosTable extends TreinoExercicios
    with TableInfo<$TreinoExerciciosTable, TreinoExercicioData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TreinoExerciciosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<SyncStatus, String> syncStatus =
      GeneratedColumn<String>(
        'sync_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: Constant(SyncStatus.pendingCreate.name),
      ).withConverter<SyncStatus>($TreinoExerciciosTable.$convertersyncStatus);
  static const VerificationMeta _treinoIdMeta = const VerificationMeta(
    'treinoId',
  );
  @override
  late final GeneratedColumn<String> treinoId = GeneratedColumn<String>(
    'treino_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES treinos (id)',
    ),
  );
  static const VerificationMeta _exercicioIdMeta = const VerificationMeta(
    'exercicioId',
  );
  @override
  late final GeneratedColumn<String> exercicioId = GeneratedColumn<String>(
    'exercicio_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES exercicios (id)',
    ),
  );
  static const VerificationMeta _ordemMeta = const VerificationMeta('ordem');
  @override
  late final GeneratedColumn<int> ordem = GeneratedColumn<int>(
    'ordem',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seriesMeta = const VerificationMeta('series');
  @override
  late final GeneratedColumn<int> series = GeneratedColumn<int>(
    'series',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _repeticoesMeta = const VerificationMeta(
    'repeticoes',
  );
  @override
  late final GeneratedColumn<int> repeticoes = GeneratedColumn<int>(
    'repeticoes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    deletedAt,
    syncStatus,
    treinoId,
    exercicioId,
    ordem,
    series,
    repeticoes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'treino_exercicios';
  @override
  VerificationContext validateIntegrity(
    Insertable<TreinoExercicioData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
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
    if (data.containsKey('treino_id')) {
      context.handle(
        _treinoIdMeta,
        treinoId.isAcceptableOrUnknown(data['treino_id']!, _treinoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_treinoIdMeta);
    }
    if (data.containsKey('exercicio_id')) {
      context.handle(
        _exercicioIdMeta,
        exercicioId.isAcceptableOrUnknown(
          data['exercicio_id']!,
          _exercicioIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_exercicioIdMeta);
    }
    if (data.containsKey('ordem')) {
      context.handle(
        _ordemMeta,
        ordem.isAcceptableOrUnknown(data['ordem']!, _ordemMeta),
      );
    } else if (isInserting) {
      context.missing(_ordemMeta);
    }
    if (data.containsKey('series')) {
      context.handle(
        _seriesMeta,
        series.isAcceptableOrUnknown(data['series']!, _seriesMeta),
      );
    } else if (isInserting) {
      context.missing(_seriesMeta);
    }
    if (data.containsKey('repeticoes')) {
      context.handle(
        _repeticoesMeta,
        repeticoes.isAcceptableOrUnknown(data['repeticoes']!, _repeticoesMeta),
      );
    } else if (isInserting) {
      context.missing(_repeticoesMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TreinoExercicioData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TreinoExercicioData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: $TreinoExerciciosTable.$convertersyncStatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}sync_status'],
        )!,
      ),
      treinoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}treino_id'],
      )!,
      exercicioId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercicio_id'],
      )!,
      ordem: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ordem'],
      )!,
      series: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}series'],
      )!,
      repeticoes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}repeticoes'],
      )!,
    );
  }

  @override
  $TreinoExerciciosTable createAlias(String alias) {
    return $TreinoExerciciosTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<SyncStatus, String, String> $convertersyncStatus =
      const EnumNameConverter<SyncStatus>(SyncStatus.values);
}

class TreinoExercicioData extends DataClass
    implements Insertable<TreinoExercicioData> {
  /// UUID gerado no próprio aparelho.
  final String id;

  /// Data da última alteração; vence a mais recente em caso de conflito.
  final DateTime updatedAt;

  /// Exclusão lógica: o registro some das listas, mas continua no banco.
  final DateTime? deletedAt;
  final SyncStatus syncStatus;
  final String treinoId;
  final String exercicioId;
  final int ordem;
  final int series;
  final int repeticoes;
  const TreinoExercicioData({
    required this.id,
    required this.updatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.treinoId,
    required this.exercicioId,
    required this.ordem,
    required this.series,
    required this.repeticoes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    {
      map['sync_status'] = Variable<String>(
        $TreinoExerciciosTable.$convertersyncStatus.toSql(syncStatus),
      );
    }
    map['treino_id'] = Variable<String>(treinoId);
    map['exercicio_id'] = Variable<String>(exercicioId);
    map['ordem'] = Variable<int>(ordem);
    map['series'] = Variable<int>(series);
    map['repeticoes'] = Variable<int>(repeticoes);
    return map;
  }

  TreinoExerciciosCompanion toCompanion(bool nullToAbsent) {
    return TreinoExerciciosCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      treinoId: Value(treinoId),
      exercicioId: Value(exercicioId),
      ordem: Value(ordem),
      series: Value(series),
      repeticoes: Value(repeticoes),
    );
  }

  factory TreinoExercicioData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TreinoExercicioData(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: $TreinoExerciciosTable.$convertersyncStatus.fromJson(
        serializer.fromJson<String>(json['syncStatus']),
      ),
      treinoId: serializer.fromJson<String>(json['treinoId']),
      exercicioId: serializer.fromJson<String>(json['exercicioId']),
      ordem: serializer.fromJson<int>(json['ordem']),
      series: serializer.fromJson<int>(json['series']),
      repeticoes: serializer.fromJson<int>(json['repeticoes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(
        $TreinoExerciciosTable.$convertersyncStatus.toJson(syncStatus),
      ),
      'treinoId': serializer.toJson<String>(treinoId),
      'exercicioId': serializer.toJson<String>(exercicioId),
      'ordem': serializer.toJson<int>(ordem),
      'series': serializer.toJson<int>(series),
      'repeticoes': serializer.toJson<int>(repeticoes),
    };
  }

  TreinoExercicioData copyWith({
    String? id,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    SyncStatus? syncStatus,
    String? treinoId,
    String? exercicioId,
    int? ordem,
    int? series,
    int? repeticoes,
  }) => TreinoExercicioData(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    treinoId: treinoId ?? this.treinoId,
    exercicioId: exercicioId ?? this.exercicioId,
    ordem: ordem ?? this.ordem,
    series: series ?? this.series,
    repeticoes: repeticoes ?? this.repeticoes,
  );
  TreinoExercicioData copyWithCompanion(TreinoExerciciosCompanion data) {
    return TreinoExercicioData(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      treinoId: data.treinoId.present ? data.treinoId.value : this.treinoId,
      exercicioId: data.exercicioId.present
          ? data.exercicioId.value
          : this.exercicioId,
      ordem: data.ordem.present ? data.ordem.value : this.ordem,
      series: data.series.present ? data.series.value : this.series,
      repeticoes: data.repeticoes.present
          ? data.repeticoes.value
          : this.repeticoes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TreinoExercicioData(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('treinoId: $treinoId, ')
          ..write('exercicioId: $exercicioId, ')
          ..write('ordem: $ordem, ')
          ..write('series: $series, ')
          ..write('repeticoes: $repeticoes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    deletedAt,
    syncStatus,
    treinoId,
    exercicioId,
    ordem,
    series,
    repeticoes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TreinoExercicioData &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.treinoId == this.treinoId &&
          other.exercicioId == this.exercicioId &&
          other.ordem == this.ordem &&
          other.series == this.series &&
          other.repeticoes == this.repeticoes);
}

class TreinoExerciciosCompanion extends UpdateCompanion<TreinoExercicioData> {
  final Value<String> id;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<SyncStatus> syncStatus;
  final Value<String> treinoId;
  final Value<String> exercicioId;
  final Value<int> ordem;
  final Value<int> series;
  final Value<int> repeticoes;
  final Value<int> rowid;
  const TreinoExerciciosCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.treinoId = const Value.absent(),
    this.exercicioId = const Value.absent(),
    this.ordem = const Value.absent(),
    this.series = const Value.absent(),
    this.repeticoes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TreinoExerciciosCompanion.insert({
    required String id,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required String treinoId,
    required String exercicioId,
    required int ordem,
    required int series,
    required int repeticoes,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       treinoId = Value(treinoId),
       exercicioId = Value(exercicioId),
       ordem = Value(ordem),
       series = Value(series),
       repeticoes = Value(repeticoes);
  static Insertable<TreinoExercicioData> custom({
    Expression<String>? id,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<String>? treinoId,
    Expression<String>? exercicioId,
    Expression<int>? ordem,
    Expression<int>? series,
    Expression<int>? repeticoes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (treinoId != null) 'treino_id': treinoId,
      if (exercicioId != null) 'exercicio_id': exercicioId,
      if (ordem != null) 'ordem': ordem,
      if (series != null) 'series': series,
      if (repeticoes != null) 'repeticoes': repeticoes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TreinoExerciciosCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<SyncStatus>? syncStatus,
    Value<String>? treinoId,
    Value<String>? exercicioId,
    Value<int>? ordem,
    Value<int>? series,
    Value<int>? repeticoes,
    Value<int>? rowid,
  }) {
    return TreinoExerciciosCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      treinoId: treinoId ?? this.treinoId,
      exercicioId: exercicioId ?? this.exercicioId,
      ordem: ordem ?? this.ordem,
      series: series ?? this.series,
      repeticoes: repeticoes ?? this.repeticoes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(
        $TreinoExerciciosTable.$convertersyncStatus.toSql(syncStatus.value),
      );
    }
    if (treinoId.present) {
      map['treino_id'] = Variable<String>(treinoId.value);
    }
    if (exercicioId.present) {
      map['exercicio_id'] = Variable<String>(exercicioId.value);
    }
    if (ordem.present) {
      map['ordem'] = Variable<int>(ordem.value);
    }
    if (series.present) {
      map['series'] = Variable<int>(series.value);
    }
    if (repeticoes.present) {
      map['repeticoes'] = Variable<int>(repeticoes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TreinoExerciciosCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('treinoId: $treinoId, ')
          ..write('exercicioId: $exercicioId, ')
          ..write('ordem: $ordem, ')
          ..write('series: $series, ')
          ..write('repeticoes: $repeticoes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AcademiasTable extends Academias
    with TableInfo<$AcademiasTable, AcademiaData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcademiasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<SyncStatus, String> syncStatus =
      GeneratedColumn<String>(
        'sync_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: Constant(SyncStatus.pendingCreate.name),
      ).withConverter<SyncStatus>($AcademiasTable.$convertersyncStatus);
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _enderecoMeta = const VerificationMeta(
    'endereco',
  );
  @override
  late final GeneratedColumn<String> endereco = GeneratedColumn<String>(
    'endereco',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    deletedAt,
    syncStatus,
    nome,
    endereco,
    latitude,
    longitude,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'academias';
  @override
  VerificationContext validateIntegrity(
    Insertable<AcademiaData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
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
    if (data.containsKey('nome')) {
      context.handle(
        _nomeMeta,
        nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta),
      );
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('endereco')) {
      context.handle(
        _enderecoMeta,
        endereco.isAcceptableOrUnknown(data['endereco']!, _enderecoMeta),
      );
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AcademiaData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcademiaData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: $AcademiasTable.$convertersyncStatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}sync_status'],
        )!,
      ),
      nome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome'],
      )!,
      endereco: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}endereco'],
      ),
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      ),
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      ),
    );
  }

  @override
  $AcademiasTable createAlias(String alias) {
    return $AcademiasTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<SyncStatus, String, String> $convertersyncStatus =
      const EnumNameConverter<SyncStatus>(SyncStatus.values);
}

class AcademiaData extends DataClass implements Insertable<AcademiaData> {
  /// UUID gerado no próprio aparelho.
  final String id;

  /// Data da última alteração; vence a mais recente em caso de conflito.
  final DateTime updatedAt;

  /// Exclusão lógica: o registro some das listas, mas continua no banco.
  final DateTime? deletedAt;
  final SyncStatus syncStatus;
  final String nome;
  final String? endereco;
  final double? latitude;
  final double? longitude;
  const AcademiaData({
    required this.id,
    required this.updatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.nome,
    this.endereco,
    this.latitude,
    this.longitude,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    {
      map['sync_status'] = Variable<String>(
        $AcademiasTable.$convertersyncStatus.toSql(syncStatus),
      );
    }
    map['nome'] = Variable<String>(nome);
    if (!nullToAbsent || endereco != null) {
      map['endereco'] = Variable<String>(endereco);
    }
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<double>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<double>(longitude);
    }
    return map;
  }

  AcademiasCompanion toCompanion(bool nullToAbsent) {
    return AcademiasCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      nome: Value(nome),
      endereco: endereco == null && nullToAbsent
          ? const Value.absent()
          : Value(endereco),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
    );
  }

  factory AcademiaData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcademiaData(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: $AcademiasTable.$convertersyncStatus.fromJson(
        serializer.fromJson<String>(json['syncStatus']),
      ),
      nome: serializer.fromJson<String>(json['nome']),
      endereco: serializer.fromJson<String?>(json['endereco']),
      latitude: serializer.fromJson<double?>(json['latitude']),
      longitude: serializer.fromJson<double?>(json['longitude']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(
        $AcademiasTable.$convertersyncStatus.toJson(syncStatus),
      ),
      'nome': serializer.toJson<String>(nome),
      'endereco': serializer.toJson<String?>(endereco),
      'latitude': serializer.toJson<double?>(latitude),
      'longitude': serializer.toJson<double?>(longitude),
    };
  }

  AcademiaData copyWith({
    String? id,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    SyncStatus? syncStatus,
    String? nome,
    Value<String?> endereco = const Value.absent(),
    Value<double?> latitude = const Value.absent(),
    Value<double?> longitude = const Value.absent(),
  }) => AcademiaData(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    nome: nome ?? this.nome,
    endereco: endereco.present ? endereco.value : this.endereco,
    latitude: latitude.present ? latitude.value : this.latitude,
    longitude: longitude.present ? longitude.value : this.longitude,
  );
  AcademiaData copyWithCompanion(AcademiasCompanion data) {
    return AcademiaData(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      nome: data.nome.present ? data.nome.value : this.nome,
      endereco: data.endereco.present ? data.endereco.value : this.endereco,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AcademiaData(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('nome: $nome, ')
          ..write('endereco: $endereco, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    deletedAt,
    syncStatus,
    nome,
    endereco,
    latitude,
    longitude,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcademiaData &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.nome == this.nome &&
          other.endereco == this.endereco &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude);
}

class AcademiasCompanion extends UpdateCompanion<AcademiaData> {
  final Value<String> id;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<SyncStatus> syncStatus;
  final Value<String> nome;
  final Value<String?> endereco;
  final Value<double?> latitude;
  final Value<double?> longitude;
  final Value<int> rowid;
  const AcademiasCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.nome = const Value.absent(),
    this.endereco = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcademiasCompanion.insert({
    required String id,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required String nome,
    this.endereco = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       nome = Value(nome);
  static Insertable<AcademiaData> custom({
    Expression<String>? id,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<String>? nome,
    Expression<String>? endereco,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (nome != null) 'nome': nome,
      if (endereco != null) 'endereco': endereco,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcademiasCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<SyncStatus>? syncStatus,
    Value<String>? nome,
    Value<String?>? endereco,
    Value<double?>? latitude,
    Value<double?>? longitude,
    Value<int>? rowid,
  }) {
    return AcademiasCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      nome: nome ?? this.nome,
      endereco: endereco ?? this.endereco,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(
        $AcademiasTable.$convertersyncStatus.toSql(syncStatus.value),
      );
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (endereco.present) {
      map['endereco'] = Variable<String>(endereco.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcademiasCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('nome: $nome, ')
          ..write('endereco: $endereco, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SessoesTreinoTable extends SessoesTreino
    with TableInfo<$SessoesTreinoTable, SessaoTreinoData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SessoesTreinoTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<SyncStatus, String> syncStatus =
      GeneratedColumn<String>(
        'sync_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: Constant(SyncStatus.pendingCreate.name),
      ).withConverter<SyncStatus>($SessoesTreinoTable.$convertersyncStatus);
  static const VerificationMeta _treinoIdMeta = const VerificationMeta(
    'treinoId',
  );
  @override
  late final GeneratedColumn<String> treinoId = GeneratedColumn<String>(
    'treino_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES treinos (id)',
    ),
  );
  static const VerificationMeta _academiaIdMeta = const VerificationMeta(
    'academiaId',
  );
  @override
  late final GeneratedColumn<String> academiaId = GeneratedColumn<String>(
    'academia_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES academias (id)',
    ),
  );
  static const VerificationMeta _dataHoraMeta = const VerificationMeta(
    'dataHora',
  );
  @override
  late final GeneratedColumn<DateTime> dataHora = GeneratedColumn<DateTime>(
    'data_hora',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fimMeta = const VerificationMeta('fim');
  @override
  late final GeneratedColumn<DateTime> fim = GeneratedColumn<DateTime>(
    'fim',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _duracaoMinutosMeta = const VerificationMeta(
    'duracaoMinutos',
  );
  @override
  late final GeneratedColumn<int> duracaoMinutos = GeneratedColumn<int>(
    'duracao_minutos',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _observacoesMeta = const VerificationMeta(
    'observacoes',
  );
  @override
  late final GeneratedColumn<String> observacoes = GeneratedColumn<String>(
    'observacoes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    deletedAt,
    syncStatus,
    treinoId,
    academiaId,
    dataHora,
    fim,
    duracaoMinutos,
    observacoes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sessoes_treino';
  @override
  VerificationContext validateIntegrity(
    Insertable<SessaoTreinoData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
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
    if (data.containsKey('treino_id')) {
      context.handle(
        _treinoIdMeta,
        treinoId.isAcceptableOrUnknown(data['treino_id']!, _treinoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_treinoIdMeta);
    }
    if (data.containsKey('academia_id')) {
      context.handle(
        _academiaIdMeta,
        academiaId.isAcceptableOrUnknown(data['academia_id']!, _academiaIdMeta),
      );
    }
    if (data.containsKey('data_hora')) {
      context.handle(
        _dataHoraMeta,
        dataHora.isAcceptableOrUnknown(data['data_hora']!, _dataHoraMeta),
      );
    } else if (isInserting) {
      context.missing(_dataHoraMeta);
    }
    if (data.containsKey('fim')) {
      context.handle(
        _fimMeta,
        fim.isAcceptableOrUnknown(data['fim']!, _fimMeta),
      );
    }
    if (data.containsKey('duracao_minutos')) {
      context.handle(
        _duracaoMinutosMeta,
        duracaoMinutos.isAcceptableOrUnknown(
          data['duracao_minutos']!,
          _duracaoMinutosMeta,
        ),
      );
    }
    if (data.containsKey('observacoes')) {
      context.handle(
        _observacoesMeta,
        observacoes.isAcceptableOrUnknown(
          data['observacoes']!,
          _observacoesMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SessaoTreinoData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SessaoTreinoData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: $SessoesTreinoTable.$convertersyncStatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}sync_status'],
        )!,
      ),
      treinoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}treino_id'],
      )!,
      academiaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}academia_id'],
      ),
      dataHora: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}data_hora'],
      )!,
      fim: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fim'],
      ),
      duracaoMinutos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duracao_minutos'],
      ),
      observacoes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}observacoes'],
      ),
    );
  }

  @override
  $SessoesTreinoTable createAlias(String alias) {
    return $SessoesTreinoTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<SyncStatus, String, String> $convertersyncStatus =
      const EnumNameConverter<SyncStatus>(SyncStatus.values);
}

class SessaoTreinoData extends DataClass
    implements Insertable<SessaoTreinoData> {
  /// UUID gerado no próprio aparelho.
  final String id;

  /// Data da última alteração; vence a mais recente em caso de conflito.
  final DateTime updatedAt;

  /// Exclusão lógica: o registro some das listas, mas continua no banco.
  final DateTime? deletedAt;
  final SyncStatus syncStatus;
  final String treinoId;

  /// Opcional: o usuário pode treinar sem academia cadastrada.
  final String? academiaId;
  final DateTime dataHora;

  /// Nulo enquanto a sessão está em andamento.
  final DateTime? fim;

  /// Calculada ao finalizar; pode ser corrigida na edição.
  final int? duracaoMinutos;
  final String? observacoes;
  const SessaoTreinoData({
    required this.id,
    required this.updatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.treinoId,
    this.academiaId,
    required this.dataHora,
    this.fim,
    this.duracaoMinutos,
    this.observacoes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    {
      map['sync_status'] = Variable<String>(
        $SessoesTreinoTable.$convertersyncStatus.toSql(syncStatus),
      );
    }
    map['treino_id'] = Variable<String>(treinoId);
    if (!nullToAbsent || academiaId != null) {
      map['academia_id'] = Variable<String>(academiaId);
    }
    map['data_hora'] = Variable<DateTime>(dataHora);
    if (!nullToAbsent || fim != null) {
      map['fim'] = Variable<DateTime>(fim);
    }
    if (!nullToAbsent || duracaoMinutos != null) {
      map['duracao_minutos'] = Variable<int>(duracaoMinutos);
    }
    if (!nullToAbsent || observacoes != null) {
      map['observacoes'] = Variable<String>(observacoes);
    }
    return map;
  }

  SessoesTreinoCompanion toCompanion(bool nullToAbsent) {
    return SessoesTreinoCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      treinoId: Value(treinoId),
      academiaId: academiaId == null && nullToAbsent
          ? const Value.absent()
          : Value(academiaId),
      dataHora: Value(dataHora),
      fim: fim == null && nullToAbsent ? const Value.absent() : Value(fim),
      duracaoMinutos: duracaoMinutos == null && nullToAbsent
          ? const Value.absent()
          : Value(duracaoMinutos),
      observacoes: observacoes == null && nullToAbsent
          ? const Value.absent()
          : Value(observacoes),
    );
  }

  factory SessaoTreinoData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SessaoTreinoData(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: $SessoesTreinoTable.$convertersyncStatus.fromJson(
        serializer.fromJson<String>(json['syncStatus']),
      ),
      treinoId: serializer.fromJson<String>(json['treinoId']),
      academiaId: serializer.fromJson<String?>(json['academiaId']),
      dataHora: serializer.fromJson<DateTime>(json['dataHora']),
      fim: serializer.fromJson<DateTime?>(json['fim']),
      duracaoMinutos: serializer.fromJson<int?>(json['duracaoMinutos']),
      observacoes: serializer.fromJson<String?>(json['observacoes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(
        $SessoesTreinoTable.$convertersyncStatus.toJson(syncStatus),
      ),
      'treinoId': serializer.toJson<String>(treinoId),
      'academiaId': serializer.toJson<String?>(academiaId),
      'dataHora': serializer.toJson<DateTime>(dataHora),
      'fim': serializer.toJson<DateTime?>(fim),
      'duracaoMinutos': serializer.toJson<int?>(duracaoMinutos),
      'observacoes': serializer.toJson<String?>(observacoes),
    };
  }

  SessaoTreinoData copyWith({
    String? id,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    SyncStatus? syncStatus,
    String? treinoId,
    Value<String?> academiaId = const Value.absent(),
    DateTime? dataHora,
    Value<DateTime?> fim = const Value.absent(),
    Value<int?> duracaoMinutos = const Value.absent(),
    Value<String?> observacoes = const Value.absent(),
  }) => SessaoTreinoData(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    treinoId: treinoId ?? this.treinoId,
    academiaId: academiaId.present ? academiaId.value : this.academiaId,
    dataHora: dataHora ?? this.dataHora,
    fim: fim.present ? fim.value : this.fim,
    duracaoMinutos: duracaoMinutos.present
        ? duracaoMinutos.value
        : this.duracaoMinutos,
    observacoes: observacoes.present ? observacoes.value : this.observacoes,
  );
  SessaoTreinoData copyWithCompanion(SessoesTreinoCompanion data) {
    return SessaoTreinoData(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      treinoId: data.treinoId.present ? data.treinoId.value : this.treinoId,
      academiaId: data.academiaId.present
          ? data.academiaId.value
          : this.academiaId,
      dataHora: data.dataHora.present ? data.dataHora.value : this.dataHora,
      fim: data.fim.present ? data.fim.value : this.fim,
      duracaoMinutos: data.duracaoMinutos.present
          ? data.duracaoMinutos.value
          : this.duracaoMinutos,
      observacoes: data.observacoes.present
          ? data.observacoes.value
          : this.observacoes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SessaoTreinoData(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('treinoId: $treinoId, ')
          ..write('academiaId: $academiaId, ')
          ..write('dataHora: $dataHora, ')
          ..write('fim: $fim, ')
          ..write('duracaoMinutos: $duracaoMinutos, ')
          ..write('observacoes: $observacoes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    deletedAt,
    syncStatus,
    treinoId,
    academiaId,
    dataHora,
    fim,
    duracaoMinutos,
    observacoes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessaoTreinoData &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.treinoId == this.treinoId &&
          other.academiaId == this.academiaId &&
          other.dataHora == this.dataHora &&
          other.fim == this.fim &&
          other.duracaoMinutos == this.duracaoMinutos &&
          other.observacoes == this.observacoes);
}

class SessoesTreinoCompanion extends UpdateCompanion<SessaoTreinoData> {
  final Value<String> id;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<SyncStatus> syncStatus;
  final Value<String> treinoId;
  final Value<String?> academiaId;
  final Value<DateTime> dataHora;
  final Value<DateTime?> fim;
  final Value<int?> duracaoMinutos;
  final Value<String?> observacoes;
  final Value<int> rowid;
  const SessoesTreinoCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.treinoId = const Value.absent(),
    this.academiaId = const Value.absent(),
    this.dataHora = const Value.absent(),
    this.fim = const Value.absent(),
    this.duracaoMinutos = const Value.absent(),
    this.observacoes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SessoesTreinoCompanion.insert({
    required String id,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required String treinoId,
    this.academiaId = const Value.absent(),
    required DateTime dataHora,
    this.fim = const Value.absent(),
    this.duracaoMinutos = const Value.absent(),
    this.observacoes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       treinoId = Value(treinoId),
       dataHora = Value(dataHora);
  static Insertable<SessaoTreinoData> custom({
    Expression<String>? id,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<String>? treinoId,
    Expression<String>? academiaId,
    Expression<DateTime>? dataHora,
    Expression<DateTime>? fim,
    Expression<int>? duracaoMinutos,
    Expression<String>? observacoes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (treinoId != null) 'treino_id': treinoId,
      if (academiaId != null) 'academia_id': academiaId,
      if (dataHora != null) 'data_hora': dataHora,
      if (fim != null) 'fim': fim,
      if (duracaoMinutos != null) 'duracao_minutos': duracaoMinutos,
      if (observacoes != null) 'observacoes': observacoes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SessoesTreinoCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<SyncStatus>? syncStatus,
    Value<String>? treinoId,
    Value<String?>? academiaId,
    Value<DateTime>? dataHora,
    Value<DateTime?>? fim,
    Value<int?>? duracaoMinutos,
    Value<String?>? observacoes,
    Value<int>? rowid,
  }) {
    return SessoesTreinoCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      treinoId: treinoId ?? this.treinoId,
      academiaId: academiaId ?? this.academiaId,
      dataHora: dataHora ?? this.dataHora,
      fim: fim ?? this.fim,
      duracaoMinutos: duracaoMinutos ?? this.duracaoMinutos,
      observacoes: observacoes ?? this.observacoes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(
        $SessoesTreinoTable.$convertersyncStatus.toSql(syncStatus.value),
      );
    }
    if (treinoId.present) {
      map['treino_id'] = Variable<String>(treinoId.value);
    }
    if (academiaId.present) {
      map['academia_id'] = Variable<String>(academiaId.value);
    }
    if (dataHora.present) {
      map['data_hora'] = Variable<DateTime>(dataHora.value);
    }
    if (fim.present) {
      map['fim'] = Variable<DateTime>(fim.value);
    }
    if (duracaoMinutos.present) {
      map['duracao_minutos'] = Variable<int>(duracaoMinutos.value);
    }
    if (observacoes.present) {
      map['observacoes'] = Variable<String>(observacoes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SessoesTreinoCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('treinoId: $treinoId, ')
          ..write('academiaId: $academiaId, ')
          ..write('dataHora: $dataHora, ')
          ..write('fim: $fim, ')
          ..write('duracaoMinutos: $duracaoMinutos, ')
          ..write('observacoes: $observacoes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SeriesRealizadasTable extends SeriesRealizadas
    with TableInfo<$SeriesRealizadasTable, SerieRealizadaData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SeriesRealizadasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<SyncStatus, String> syncStatus =
      GeneratedColumn<String>(
        'sync_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: Constant(SyncStatus.pendingCreate.name),
      ).withConverter<SyncStatus>($SeriesRealizadasTable.$convertersyncStatus);
  static const VerificationMeta _sessaoIdMeta = const VerificationMeta(
    'sessaoId',
  );
  @override
  late final GeneratedColumn<String> sessaoId = GeneratedColumn<String>(
    'sessao_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sessoes_treino (id)',
    ),
  );
  static const VerificationMeta _exercicioIdMeta = const VerificationMeta(
    'exercicioId',
  );
  @override
  late final GeneratedColumn<String> exercicioId = GeneratedColumn<String>(
    'exercicio_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES exercicios (id)',
    ),
  );
  static const VerificationMeta _numeroSerieMeta = const VerificationMeta(
    'numeroSerie',
  );
  @override
  late final GeneratedColumn<int> numeroSerie = GeneratedColumn<int>(
    'numero_serie',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _repeticoesMeta = const VerificationMeta(
    'repeticoes',
  );
  @override
  late final GeneratedColumn<int> repeticoes = GeneratedColumn<int>(
    'repeticoes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cargaKgMeta = const VerificationMeta(
    'cargaKg',
  );
  @override
  late final GeneratedColumn<double> cargaKg = GeneratedColumn<double>(
    'carga_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    deletedAt,
    syncStatus,
    sessaoId,
    exercicioId,
    numeroSerie,
    repeticoes,
    cargaKg,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'series_realizadas';
  @override
  VerificationContext validateIntegrity(
    Insertable<SerieRealizadaData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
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
    if (data.containsKey('sessao_id')) {
      context.handle(
        _sessaoIdMeta,
        sessaoId.isAcceptableOrUnknown(data['sessao_id']!, _sessaoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessaoIdMeta);
    }
    if (data.containsKey('exercicio_id')) {
      context.handle(
        _exercicioIdMeta,
        exercicioId.isAcceptableOrUnknown(
          data['exercicio_id']!,
          _exercicioIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_exercicioIdMeta);
    }
    if (data.containsKey('numero_serie')) {
      context.handle(
        _numeroSerieMeta,
        numeroSerie.isAcceptableOrUnknown(
          data['numero_serie']!,
          _numeroSerieMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_numeroSerieMeta);
    }
    if (data.containsKey('repeticoes')) {
      context.handle(
        _repeticoesMeta,
        repeticoes.isAcceptableOrUnknown(data['repeticoes']!, _repeticoesMeta),
      );
    }
    if (data.containsKey('carga_kg')) {
      context.handle(
        _cargaKgMeta,
        cargaKg.isAcceptableOrUnknown(data['carga_kg']!, _cargaKgMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SerieRealizadaData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SerieRealizadaData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: $SeriesRealizadasTable.$convertersyncStatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}sync_status'],
        )!,
      ),
      sessaoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sessao_id'],
      )!,
      exercicioId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercicio_id'],
      )!,
      numeroSerie: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}numero_serie'],
      )!,
      repeticoes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}repeticoes'],
      ),
      cargaKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}carga_kg'],
      ),
    );
  }

  @override
  $SeriesRealizadasTable createAlias(String alias) {
    return $SeriesRealizadasTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<SyncStatus, String, String> $convertersyncStatus =
      const EnumNameConverter<SyncStatus>(SyncStatus.values);
}

class SerieRealizadaData extends DataClass
    implements Insertable<SerieRealizadaData> {
  /// UUID gerado no próprio aparelho.
  final String id;

  /// Data da última alteração; vence a mais recente em caso de conflito.
  final DateTime updatedAt;

  /// Exclusão lógica: o registro some das listas, mas continua no banco.
  final DateTime? deletedAt;
  final SyncStatus syncStatus;
  final String sessaoId;
  final String exercicioId;
  final int numeroSerie;
  final int? repeticoes;
  final double? cargaKg;
  const SerieRealizadaData({
    required this.id,
    required this.updatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.sessaoId,
    required this.exercicioId,
    required this.numeroSerie,
    this.repeticoes,
    this.cargaKg,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    {
      map['sync_status'] = Variable<String>(
        $SeriesRealizadasTable.$convertersyncStatus.toSql(syncStatus),
      );
    }
    map['sessao_id'] = Variable<String>(sessaoId);
    map['exercicio_id'] = Variable<String>(exercicioId);
    map['numero_serie'] = Variable<int>(numeroSerie);
    if (!nullToAbsent || repeticoes != null) {
      map['repeticoes'] = Variable<int>(repeticoes);
    }
    if (!nullToAbsent || cargaKg != null) {
      map['carga_kg'] = Variable<double>(cargaKg);
    }
    return map;
  }

  SeriesRealizadasCompanion toCompanion(bool nullToAbsent) {
    return SeriesRealizadasCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      sessaoId: Value(sessaoId),
      exercicioId: Value(exercicioId),
      numeroSerie: Value(numeroSerie),
      repeticoes: repeticoes == null && nullToAbsent
          ? const Value.absent()
          : Value(repeticoes),
      cargaKg: cargaKg == null && nullToAbsent
          ? const Value.absent()
          : Value(cargaKg),
    );
  }

  factory SerieRealizadaData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SerieRealizadaData(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: $SeriesRealizadasTable.$convertersyncStatus.fromJson(
        serializer.fromJson<String>(json['syncStatus']),
      ),
      sessaoId: serializer.fromJson<String>(json['sessaoId']),
      exercicioId: serializer.fromJson<String>(json['exercicioId']),
      numeroSerie: serializer.fromJson<int>(json['numeroSerie']),
      repeticoes: serializer.fromJson<int?>(json['repeticoes']),
      cargaKg: serializer.fromJson<double?>(json['cargaKg']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(
        $SeriesRealizadasTable.$convertersyncStatus.toJson(syncStatus),
      ),
      'sessaoId': serializer.toJson<String>(sessaoId),
      'exercicioId': serializer.toJson<String>(exercicioId),
      'numeroSerie': serializer.toJson<int>(numeroSerie),
      'repeticoes': serializer.toJson<int?>(repeticoes),
      'cargaKg': serializer.toJson<double?>(cargaKg),
    };
  }

  SerieRealizadaData copyWith({
    String? id,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    SyncStatus? syncStatus,
    String? sessaoId,
    String? exercicioId,
    int? numeroSerie,
    Value<int?> repeticoes = const Value.absent(),
    Value<double?> cargaKg = const Value.absent(),
  }) => SerieRealizadaData(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    sessaoId: sessaoId ?? this.sessaoId,
    exercicioId: exercicioId ?? this.exercicioId,
    numeroSerie: numeroSerie ?? this.numeroSerie,
    repeticoes: repeticoes.present ? repeticoes.value : this.repeticoes,
    cargaKg: cargaKg.present ? cargaKg.value : this.cargaKg,
  );
  SerieRealizadaData copyWithCompanion(SeriesRealizadasCompanion data) {
    return SerieRealizadaData(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      sessaoId: data.sessaoId.present ? data.sessaoId.value : this.sessaoId,
      exercicioId: data.exercicioId.present
          ? data.exercicioId.value
          : this.exercicioId,
      numeroSerie: data.numeroSerie.present
          ? data.numeroSerie.value
          : this.numeroSerie,
      repeticoes: data.repeticoes.present
          ? data.repeticoes.value
          : this.repeticoes,
      cargaKg: data.cargaKg.present ? data.cargaKg.value : this.cargaKg,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SerieRealizadaData(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('sessaoId: $sessaoId, ')
          ..write('exercicioId: $exercicioId, ')
          ..write('numeroSerie: $numeroSerie, ')
          ..write('repeticoes: $repeticoes, ')
          ..write('cargaKg: $cargaKg')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    deletedAt,
    syncStatus,
    sessaoId,
    exercicioId,
    numeroSerie,
    repeticoes,
    cargaKg,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SerieRealizadaData &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.sessaoId == this.sessaoId &&
          other.exercicioId == this.exercicioId &&
          other.numeroSerie == this.numeroSerie &&
          other.repeticoes == this.repeticoes &&
          other.cargaKg == this.cargaKg);
}

class SeriesRealizadasCompanion extends UpdateCompanion<SerieRealizadaData> {
  final Value<String> id;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<SyncStatus> syncStatus;
  final Value<String> sessaoId;
  final Value<String> exercicioId;
  final Value<int> numeroSerie;
  final Value<int?> repeticoes;
  final Value<double?> cargaKg;
  final Value<int> rowid;
  const SeriesRealizadasCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.sessaoId = const Value.absent(),
    this.exercicioId = const Value.absent(),
    this.numeroSerie = const Value.absent(),
    this.repeticoes = const Value.absent(),
    this.cargaKg = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SeriesRealizadasCompanion.insert({
    required String id,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required String sessaoId,
    required String exercicioId,
    required int numeroSerie,
    this.repeticoes = const Value.absent(),
    this.cargaKg = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       sessaoId = Value(sessaoId),
       exercicioId = Value(exercicioId),
       numeroSerie = Value(numeroSerie);
  static Insertable<SerieRealizadaData> custom({
    Expression<String>? id,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<String>? sessaoId,
    Expression<String>? exercicioId,
    Expression<int>? numeroSerie,
    Expression<int>? repeticoes,
    Expression<double>? cargaKg,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (sessaoId != null) 'sessao_id': sessaoId,
      if (exercicioId != null) 'exercicio_id': exercicioId,
      if (numeroSerie != null) 'numero_serie': numeroSerie,
      if (repeticoes != null) 'repeticoes': repeticoes,
      if (cargaKg != null) 'carga_kg': cargaKg,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SeriesRealizadasCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<SyncStatus>? syncStatus,
    Value<String>? sessaoId,
    Value<String>? exercicioId,
    Value<int>? numeroSerie,
    Value<int?>? repeticoes,
    Value<double?>? cargaKg,
    Value<int>? rowid,
  }) {
    return SeriesRealizadasCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      sessaoId: sessaoId ?? this.sessaoId,
      exercicioId: exercicioId ?? this.exercicioId,
      numeroSerie: numeroSerie ?? this.numeroSerie,
      repeticoes: repeticoes ?? this.repeticoes,
      cargaKg: cargaKg ?? this.cargaKg,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(
        $SeriesRealizadasTable.$convertersyncStatus.toSql(syncStatus.value),
      );
    }
    if (sessaoId.present) {
      map['sessao_id'] = Variable<String>(sessaoId.value);
    }
    if (exercicioId.present) {
      map['exercicio_id'] = Variable<String>(exercicioId.value);
    }
    if (numeroSerie.present) {
      map['numero_serie'] = Variable<int>(numeroSerie.value);
    }
    if (repeticoes.present) {
      map['repeticoes'] = Variable<int>(repeticoes.value);
    }
    if (cargaKg.present) {
      map['carga_kg'] = Variable<double>(cargaKg.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SeriesRealizadasCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('sessaoId: $sessaoId, ')
          ..write('exercicioId: $exercicioId, ')
          ..write('numeroSerie: $numeroSerie, ')
          ..write('repeticoes: $repeticoes, ')
          ..write('cargaKg: $cargaKg, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ConfigsTable extends Configs with TableInfo<$ConfigsTable, ConfigData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ConfigsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _chaveMeta = const VerificationMeta('chave');
  @override
  late final GeneratedColumn<String> chave = GeneratedColumn<String>(
    'chave',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valorMeta = const VerificationMeta('valor');
  @override
  late final GeneratedColumn<String> valor = GeneratedColumn<String>(
    'valor',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [chave, valor];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'configs';
  @override
  VerificationContext validateIntegrity(
    Insertable<ConfigData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('chave')) {
      context.handle(
        _chaveMeta,
        chave.isAcceptableOrUnknown(data['chave']!, _chaveMeta),
      );
    } else if (isInserting) {
      context.missing(_chaveMeta);
    }
    if (data.containsKey('valor')) {
      context.handle(
        _valorMeta,
        valor.isAcceptableOrUnknown(data['valor']!, _valorMeta),
      );
    } else if (isInserting) {
      context.missing(_valorMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {chave};
  @override
  ConfigData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ConfigData(
      chave: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chave'],
      )!,
      valor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}valor'],
      )!,
    );
  }

  @override
  $ConfigsTable createAlias(String alias) {
    return $ConfigsTable(attachedDatabase, alias);
  }
}

class ConfigData extends DataClass implements Insertable<ConfigData> {
  final String chave;
  final String valor;
  const ConfigData({required this.chave, required this.valor});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['chave'] = Variable<String>(chave);
    map['valor'] = Variable<String>(valor);
    return map;
  }

  ConfigsCompanion toCompanion(bool nullToAbsent) {
    return ConfigsCompanion(chave: Value(chave), valor: Value(valor));
  }

  factory ConfigData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ConfigData(
      chave: serializer.fromJson<String>(json['chave']),
      valor: serializer.fromJson<String>(json['valor']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'chave': serializer.toJson<String>(chave),
      'valor': serializer.toJson<String>(valor),
    };
  }

  ConfigData copyWith({String? chave, String? valor}) =>
      ConfigData(chave: chave ?? this.chave, valor: valor ?? this.valor);
  ConfigData copyWithCompanion(ConfigsCompanion data) {
    return ConfigData(
      chave: data.chave.present ? data.chave.value : this.chave,
      valor: data.valor.present ? data.valor.value : this.valor,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ConfigData(')
          ..write('chave: $chave, ')
          ..write('valor: $valor')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(chave, valor);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ConfigData &&
          other.chave == this.chave &&
          other.valor == this.valor);
}

class ConfigsCompanion extends UpdateCompanion<ConfigData> {
  final Value<String> chave;
  final Value<String> valor;
  final Value<int> rowid;
  const ConfigsCompanion({
    this.chave = const Value.absent(),
    this.valor = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ConfigsCompanion.insert({
    required String chave,
    required String valor,
    this.rowid = const Value.absent(),
  }) : chave = Value(chave),
       valor = Value(valor);
  static Insertable<ConfigData> custom({
    Expression<String>? chave,
    Expression<String>? valor,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (chave != null) 'chave': chave,
      if (valor != null) 'valor': valor,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ConfigsCompanion copyWith({
    Value<String>? chave,
    Value<String>? valor,
    Value<int>? rowid,
  }) {
    return ConfigsCompanion(
      chave: chave ?? this.chave,
      valor: valor ?? this.valor,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (chave.present) {
      map['chave'] = Variable<String>(chave.value);
    }
    if (valor.present) {
      map['valor'] = Variable<String>(valor.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConfigsCompanion(')
          ..write('chave: $chave, ')
          ..write('valor: $valor, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ExerciciosTable exercicios = $ExerciciosTable(this);
  late final $TreinosTable treinos = $TreinosTable(this);
  late final $TreinoExerciciosTable treinoExercicios = $TreinoExerciciosTable(
    this,
  );
  late final $AcademiasTable academias = $AcademiasTable(this);
  late final $SessoesTreinoTable sessoesTreino = $SessoesTreinoTable(this);
  late final $SeriesRealizadasTable seriesRealizadas = $SeriesRealizadasTable(
    this,
  );
  late final $ConfigsTable configs = $ConfigsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    exercicios,
    treinos,
    treinoExercicios,
    academias,
    sessoesTreino,
    seriesRealizadas,
    configs,
  ];
  @override
  DriftDatabaseOptions get options =>
      const DriftDatabaseOptions(storeDateTimeAsText: true);
}

typedef $$ExerciciosTableCreateCompanionBuilder =
    ExerciciosCompanion Function({
      required String id,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<SyncStatus> syncStatus,
      required String nome,
      required String grupoMuscular,
      required String equipamento,
      Value<String?> ajustes,
      Value<String?> fotoLocal,
      Value<String?> fotoUrl,
      Value<int> rowid,
    });
typedef $$ExerciciosTableUpdateCompanionBuilder =
    ExerciciosCompanion Function({
      Value<String> id,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<SyncStatus> syncStatus,
      Value<String> nome,
      Value<String> grupoMuscular,
      Value<String> equipamento,
      Value<String?> ajustes,
      Value<String?> fotoLocal,
      Value<String?> fotoUrl,
      Value<int> rowid,
    });

final class $$ExerciciosTableReferences
    extends BaseReferences<_$AppDatabase, $ExerciciosTable, ExercicioData> {
  $$ExerciciosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$TreinoExerciciosTable, List<TreinoExercicioData>>
  _treinoExerciciosRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.treinoExercicios,
    aliasName: 'exercicios__id__treino_exercicios__exercicio_id',
  );

  $$TreinoExerciciosTableProcessedTableManager get treinoExerciciosRefs {
    final manager = $$TreinoExerciciosTableTableManager(
      $_db,
      $_db.treinoExercicios,
    ).filter((f) => f.exercicioId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _treinoExerciciosRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SeriesRealizadasTable, List<SerieRealizadaData>>
  _seriesRealizadasRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.seriesRealizadas,
    aliasName: 'exercicios__id__series_realizadas__exercicio_id',
  );

  $$SeriesRealizadasTableProcessedTableManager get seriesRealizadasRefs {
    final manager = $$SeriesRealizadasTableTableManager(
      $_db,
      $_db.seriesRealizadas,
    ).filter((f) => f.exercicioId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _seriesRealizadasRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ExerciciosTableFilterComposer
    extends Composer<_$AppDatabase, $ExerciciosTable> {
  $$ExerciciosTableFilterComposer({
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

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<SyncStatus, SyncStatus, String>
  get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get grupoMuscular => $composableBuilder(
    column: $table.grupoMuscular,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get equipamento => $composableBuilder(
    column: $table.equipamento,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ajustes => $composableBuilder(
    column: $table.ajustes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fotoLocal => $composableBuilder(
    column: $table.fotoLocal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fotoUrl => $composableBuilder(
    column: $table.fotoUrl,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> treinoExerciciosRefs(
    Expression<bool> Function($$TreinoExerciciosTableFilterComposer f) f,
  ) {
    final $$TreinoExerciciosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.treinoExercicios,
      getReferencedColumn: (t) => t.exercicioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TreinoExerciciosTableFilterComposer(
            $db: $db,
            $table: $db.treinoExercicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> seriesRealizadasRefs(
    Expression<bool> Function($$SeriesRealizadasTableFilterComposer f) f,
  ) {
    final $$SeriesRealizadasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.seriesRealizadas,
      getReferencedColumn: (t) => t.exercicioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SeriesRealizadasTableFilterComposer(
            $db: $db,
            $table: $db.seriesRealizadas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ExerciciosTableOrderingComposer
    extends Composer<_$AppDatabase, $ExerciciosTable> {
  $$ExerciciosTableOrderingComposer({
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

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get grupoMuscular => $composableBuilder(
    column: $table.grupoMuscular,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get equipamento => $composableBuilder(
    column: $table.equipamento,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ajustes => $composableBuilder(
    column: $table.ajustes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fotoLocal => $composableBuilder(
    column: $table.fotoLocal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fotoUrl => $composableBuilder(
    column: $table.fotoUrl,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ExerciciosTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExerciciosTable> {
  $$ExerciciosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<SyncStatus, String> get syncStatus =>
      $composableBuilder(
        column: $table.syncStatus,
        builder: (column) => column,
      );

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get grupoMuscular => $composableBuilder(
    column: $table.grupoMuscular,
    builder: (column) => column,
  );

  GeneratedColumn<String> get equipamento => $composableBuilder(
    column: $table.equipamento,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ajustes =>
      $composableBuilder(column: $table.ajustes, builder: (column) => column);

  GeneratedColumn<String> get fotoLocal =>
      $composableBuilder(column: $table.fotoLocal, builder: (column) => column);

  GeneratedColumn<String> get fotoUrl =>
      $composableBuilder(column: $table.fotoUrl, builder: (column) => column);

  Expression<T> treinoExerciciosRefs<T extends Object>(
    Expression<T> Function($$TreinoExerciciosTableAnnotationComposer a) f,
  ) {
    final $$TreinoExerciciosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.treinoExercicios,
      getReferencedColumn: (t) => t.exercicioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TreinoExerciciosTableAnnotationComposer(
            $db: $db,
            $table: $db.treinoExercicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> seriesRealizadasRefs<T extends Object>(
    Expression<T> Function($$SeriesRealizadasTableAnnotationComposer a) f,
  ) {
    final $$SeriesRealizadasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.seriesRealizadas,
      getReferencedColumn: (t) => t.exercicioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SeriesRealizadasTableAnnotationComposer(
            $db: $db,
            $table: $db.seriesRealizadas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ExerciciosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExerciciosTable,
          ExercicioData,
          $$ExerciciosTableFilterComposer,
          $$ExerciciosTableOrderingComposer,
          $$ExerciciosTableAnnotationComposer,
          $$ExerciciosTableCreateCompanionBuilder,
          $$ExerciciosTableUpdateCompanionBuilder,
          (ExercicioData, $$ExerciciosTableReferences),
          ExercicioData,
          PrefetchHooks Function({
            bool treinoExerciciosRefs,
            bool seriesRealizadasRefs,
          })
        > {
  $$ExerciciosTableTableManager(_$AppDatabase db, $ExerciciosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExerciciosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExerciciosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExerciciosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<SyncStatus> syncStatus = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<String> grupoMuscular = const Value.absent(),
                Value<String> equipamento = const Value.absent(),
                Value<String?> ajustes = const Value.absent(),
                Value<String?> fotoLocal = const Value.absent(),
                Value<String?> fotoUrl = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExerciciosCompanion(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                nome: nome,
                grupoMuscular: grupoMuscular,
                equipamento: equipamento,
                ajustes: ajustes,
                fotoLocal: fotoLocal,
                fotoUrl: fotoUrl,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<SyncStatus> syncStatus = const Value.absent(),
                required String nome,
                required String grupoMuscular,
                required String equipamento,
                Value<String?> ajustes = const Value.absent(),
                Value<String?> fotoLocal = const Value.absent(),
                Value<String?> fotoUrl = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExerciciosCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                nome: nome,
                grupoMuscular: grupoMuscular,
                equipamento: equipamento,
                ajustes: ajustes,
                fotoLocal: fotoLocal,
                fotoUrl: fotoUrl,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExerciciosTable, ExercicioData>(table),
                  $$ExerciciosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({treinoExerciciosRefs = false, seriesRealizadasRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (treinoExerciciosRefs) db.treinoExercicios,
                    if (seriesRealizadasRefs) db.seriesRealizadas,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (treinoExerciciosRefs)
                        await $_getPrefetchedDataByColumns<
                          ExercicioData,
                          $ExerciciosTable,
                          TreinoExercicioData,
                          $TreinoExerciciosTable
                        >(
                          currentTable: table,
                          referencedTable: $$ExerciciosTableReferences
                              ._treinoExerciciosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExerciciosTableReferences(
                                db,
                                table,
                                p0,
                              ).treinoExerciciosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'exercicio_id',
                          typedResults: items,
                        ),
                      if (seriesRealizadasRefs)
                        await $_getPrefetchedDataByColumns<
                          ExercicioData,
                          $ExerciciosTable,
                          SerieRealizadaData,
                          $SeriesRealizadasTable
                        >(
                          currentTable: table,
                          referencedTable: $$ExerciciosTableReferences
                              ._seriesRealizadasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExerciciosTableReferences(
                                db,
                                table,
                                p0,
                              ).seriesRealizadasRefs,
                          currentColumn: 'id',
                          referencedColumn: 'exercicio_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ExerciciosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExerciciosTable,
      ExercicioData,
      $$ExerciciosTableFilterComposer,
      $$ExerciciosTableOrderingComposer,
      $$ExerciciosTableAnnotationComposer,
      $$ExerciciosTableCreateCompanionBuilder,
      $$ExerciciosTableUpdateCompanionBuilder,
      (ExercicioData, $$ExerciciosTableReferences),
      ExercicioData,
      PrefetchHooks Function({
        bool treinoExerciciosRefs,
        bool seriesRealizadasRefs,
      })
    >;
typedef $$TreinosTableCreateCompanionBuilder =
    TreinosCompanion Function({
      required String id,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<SyncStatus> syncStatus,
      required String nome,
      Value<String?> objetivo,
      Value<int?> diaSemana,
      Value<bool> ativo,
      Value<int> rowid,
    });
typedef $$TreinosTableUpdateCompanionBuilder =
    TreinosCompanion Function({
      Value<String> id,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<SyncStatus> syncStatus,
      Value<String> nome,
      Value<String?> objetivo,
      Value<int?> diaSemana,
      Value<bool> ativo,
      Value<int> rowid,
    });

final class $$TreinosTableReferences
    extends BaseReferences<_$AppDatabase, $TreinosTable, TreinoData> {
  $$TreinosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$TreinoExerciciosTable, List<TreinoExercicioData>>
  _treinoExerciciosRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.treinoExercicios,
    aliasName: 'treinos__id__treino_exercicios__treino_id',
  );

  $$TreinoExerciciosTableProcessedTableManager get treinoExerciciosRefs {
    final manager = $$TreinoExerciciosTableTableManager(
      $_db,
      $_db.treinoExercicios,
    ).filter((f) => f.treinoId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _treinoExerciciosRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SessoesTreinoTable, List<SessaoTreinoData>>
  _sessoesTreinoRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.sessoesTreino,
    aliasName: 'treinos__id__sessoes_treino__treino_id',
  );

  $$SessoesTreinoTableProcessedTableManager get sessoesTreinoRefs {
    final manager = $$SessoesTreinoTableTableManager(
      $_db,
      $_db.sessoesTreino,
    ).filter((f) => f.treinoId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_sessoesTreinoRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TreinosTableFilterComposer
    extends Composer<_$AppDatabase, $TreinosTable> {
  $$TreinosTableFilterComposer({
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

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<SyncStatus, SyncStatus, String>
  get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get objetivo => $composableBuilder(
    column: $table.objetivo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diaSemana => $composableBuilder(
    column: $table.diaSemana,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get ativo => $composableBuilder(
    column: $table.ativo,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> treinoExerciciosRefs(
    Expression<bool> Function($$TreinoExerciciosTableFilterComposer f) f,
  ) {
    final $$TreinoExerciciosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.treinoExercicios,
      getReferencedColumn: (t) => t.treinoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TreinoExerciciosTableFilterComposer(
            $db: $db,
            $table: $db.treinoExercicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> sessoesTreinoRefs(
    Expression<bool> Function($$SessoesTreinoTableFilterComposer f) f,
  ) {
    final $$SessoesTreinoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessoesTreino,
      getReferencedColumn: (t) => t.treinoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessoesTreinoTableFilterComposer(
            $db: $db,
            $table: $db.sessoesTreino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TreinosTableOrderingComposer
    extends Composer<_$AppDatabase, $TreinosTable> {
  $$TreinosTableOrderingComposer({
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

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get objetivo => $composableBuilder(
    column: $table.objetivo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diaSemana => $composableBuilder(
    column: $table.diaSemana,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get ativo => $composableBuilder(
    column: $table.ativo,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TreinosTableAnnotationComposer
    extends Composer<_$AppDatabase, $TreinosTable> {
  $$TreinosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<SyncStatus, String> get syncStatus =>
      $composableBuilder(
        column: $table.syncStatus,
        builder: (column) => column,
      );

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get objetivo =>
      $composableBuilder(column: $table.objetivo, builder: (column) => column);

  GeneratedColumn<int> get diaSemana =>
      $composableBuilder(column: $table.diaSemana, builder: (column) => column);

  GeneratedColumn<bool> get ativo =>
      $composableBuilder(column: $table.ativo, builder: (column) => column);

  Expression<T> treinoExerciciosRefs<T extends Object>(
    Expression<T> Function($$TreinoExerciciosTableAnnotationComposer a) f,
  ) {
    final $$TreinoExerciciosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.treinoExercicios,
      getReferencedColumn: (t) => t.treinoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TreinoExerciciosTableAnnotationComposer(
            $db: $db,
            $table: $db.treinoExercicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> sessoesTreinoRefs<T extends Object>(
    Expression<T> Function($$SessoesTreinoTableAnnotationComposer a) f,
  ) {
    final $$SessoesTreinoTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessoesTreino,
      getReferencedColumn: (t) => t.treinoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessoesTreinoTableAnnotationComposer(
            $db: $db,
            $table: $db.sessoesTreino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TreinosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TreinosTable,
          TreinoData,
          $$TreinosTableFilterComposer,
          $$TreinosTableOrderingComposer,
          $$TreinosTableAnnotationComposer,
          $$TreinosTableCreateCompanionBuilder,
          $$TreinosTableUpdateCompanionBuilder,
          (TreinoData, $$TreinosTableReferences),
          TreinoData,
          PrefetchHooks Function({
            bool treinoExerciciosRefs,
            bool sessoesTreinoRefs,
          })
        > {
  $$TreinosTableTableManager(_$AppDatabase db, $TreinosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TreinosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TreinosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TreinosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<SyncStatus> syncStatus = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<String?> objetivo = const Value.absent(),
                Value<int?> diaSemana = const Value.absent(),
                Value<bool> ativo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TreinosCompanion(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                nome: nome,
                objetivo: objetivo,
                diaSemana: diaSemana,
                ativo: ativo,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<SyncStatus> syncStatus = const Value.absent(),
                required String nome,
                Value<String?> objetivo = const Value.absent(),
                Value<int?> diaSemana = const Value.absent(),
                Value<bool> ativo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TreinosCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                nome: nome,
                objetivo: objetivo,
                diaSemana: diaSemana,
                ativo: ativo,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TreinosTable, TreinoData>(table),
                  $$TreinosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({treinoExerciciosRefs = false, sessoesTreinoRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (treinoExerciciosRefs) db.treinoExercicios,
                    if (sessoesTreinoRefs) db.sessoesTreino,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (treinoExerciciosRefs)
                        await $_getPrefetchedDataByColumns<
                          TreinoData,
                          $TreinosTable,
                          TreinoExercicioData,
                          $TreinoExerciciosTable
                        >(
                          currentTable: table,
                          referencedTable: $$TreinosTableReferences
                              ._treinoExerciciosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TreinosTableReferences(
                                db,
                                table,
                                p0,
                              ).treinoExerciciosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'treino_id',
                          typedResults: items,
                        ),
                      if (sessoesTreinoRefs)
                        await $_getPrefetchedDataByColumns<
                          TreinoData,
                          $TreinosTable,
                          SessaoTreinoData,
                          $SessoesTreinoTable
                        >(
                          currentTable: table,
                          referencedTable: $$TreinosTableReferences
                              ._sessoesTreinoRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TreinosTableReferences(
                                db,
                                table,
                                p0,
                              ).sessoesTreinoRefs,
                          currentColumn: 'id',
                          referencedColumn: 'treino_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$TreinosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TreinosTable,
      TreinoData,
      $$TreinosTableFilterComposer,
      $$TreinosTableOrderingComposer,
      $$TreinosTableAnnotationComposer,
      $$TreinosTableCreateCompanionBuilder,
      $$TreinosTableUpdateCompanionBuilder,
      (TreinoData, $$TreinosTableReferences),
      TreinoData,
      PrefetchHooks Function({
        bool treinoExerciciosRefs,
        bool sessoesTreinoRefs,
      })
    >;
typedef $$TreinoExerciciosTableCreateCompanionBuilder =
    TreinoExerciciosCompanion Function({
      required String id,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<SyncStatus> syncStatus,
      required String treinoId,
      required String exercicioId,
      required int ordem,
      required int series,
      required int repeticoes,
      Value<int> rowid,
    });
typedef $$TreinoExerciciosTableUpdateCompanionBuilder =
    TreinoExerciciosCompanion Function({
      Value<String> id,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<SyncStatus> syncStatus,
      Value<String> treinoId,
      Value<String> exercicioId,
      Value<int> ordem,
      Value<int> series,
      Value<int> repeticoes,
      Value<int> rowid,
    });

final class $$TreinoExerciciosTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $TreinoExerciciosTable,
          TreinoExercicioData
        > {
  $$TreinoExerciciosTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TreinosTable _treinoIdTable(_$AppDatabase db) =>
      db.treinos.createAlias('treino_exercicios__treino_id__treinos__id');

  $$TreinosTableProcessedTableManager get treinoId {
    final $_column = $_itemColumn<String>('treino_id')!;

    final manager = $$TreinosTableTableManager(
      $_db,
      $_db.treinos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_treinoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ExerciciosTable _exercicioIdTable(_$AppDatabase db) => db.exercicios
      .createAlias('treino_exercicios__exercicio_id__exercicios__id');

  $$ExerciciosTableProcessedTableManager get exercicioId {
    final $_column = $_itemColumn<String>('exercicio_id')!;

    final manager = $$ExerciciosTableTableManager(
      $_db,
      $_db.exercicios,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_exercicioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TreinoExerciciosTableFilterComposer
    extends Composer<_$AppDatabase, $TreinoExerciciosTable> {
  $$TreinoExerciciosTableFilterComposer({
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

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<SyncStatus, SyncStatus, String>
  get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get ordem => $composableBuilder(
    column: $table.ordem,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get series => $composableBuilder(
    column: $table.series,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get repeticoes => $composableBuilder(
    column: $table.repeticoes,
    builder: (column) => ColumnFilters(column),
  );

  $$TreinosTableFilterComposer get treinoId {
    final $$TreinosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.treinoId,
      referencedTable: $db.treinos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TreinosTableFilterComposer(
            $db: $db,
            $table: $db.treinos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExerciciosTableFilterComposer get exercicioId {
    final $$ExerciciosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exercicioId,
      referencedTable: $db.exercicios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExerciciosTableFilterComposer(
            $db: $db,
            $table: $db.exercicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TreinoExerciciosTableOrderingComposer
    extends Composer<_$AppDatabase, $TreinoExerciciosTable> {
  $$TreinoExerciciosTableOrderingComposer({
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

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ordem => $composableBuilder(
    column: $table.ordem,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get series => $composableBuilder(
    column: $table.series,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get repeticoes => $composableBuilder(
    column: $table.repeticoes,
    builder: (column) => ColumnOrderings(column),
  );

  $$TreinosTableOrderingComposer get treinoId {
    final $$TreinosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.treinoId,
      referencedTable: $db.treinos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TreinosTableOrderingComposer(
            $db: $db,
            $table: $db.treinos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExerciciosTableOrderingComposer get exercicioId {
    final $$ExerciciosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exercicioId,
      referencedTable: $db.exercicios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExerciciosTableOrderingComposer(
            $db: $db,
            $table: $db.exercicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TreinoExerciciosTableAnnotationComposer
    extends Composer<_$AppDatabase, $TreinoExerciciosTable> {
  $$TreinoExerciciosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<SyncStatus, String> get syncStatus =>
      $composableBuilder(
        column: $table.syncStatus,
        builder: (column) => column,
      );

  GeneratedColumn<int> get ordem =>
      $composableBuilder(column: $table.ordem, builder: (column) => column);

  GeneratedColumn<int> get series =>
      $composableBuilder(column: $table.series, builder: (column) => column);

  GeneratedColumn<int> get repeticoes => $composableBuilder(
    column: $table.repeticoes,
    builder: (column) => column,
  );

  $$TreinosTableAnnotationComposer get treinoId {
    final $$TreinosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.treinoId,
      referencedTable: $db.treinos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TreinosTableAnnotationComposer(
            $db: $db,
            $table: $db.treinos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExerciciosTableAnnotationComposer get exercicioId {
    final $$ExerciciosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exercicioId,
      referencedTable: $db.exercicios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExerciciosTableAnnotationComposer(
            $db: $db,
            $table: $db.exercicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TreinoExerciciosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TreinoExerciciosTable,
          TreinoExercicioData,
          $$TreinoExerciciosTableFilterComposer,
          $$TreinoExerciciosTableOrderingComposer,
          $$TreinoExerciciosTableAnnotationComposer,
          $$TreinoExerciciosTableCreateCompanionBuilder,
          $$TreinoExerciciosTableUpdateCompanionBuilder,
          (TreinoExercicioData, $$TreinoExerciciosTableReferences),
          TreinoExercicioData,
          PrefetchHooks Function({bool treinoId, bool exercicioId})
        > {
  $$TreinoExerciciosTableTableManager(
    _$AppDatabase db,
    $TreinoExerciciosTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TreinoExerciciosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TreinoExerciciosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TreinoExerciciosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<SyncStatus> syncStatus = const Value.absent(),
                Value<String> treinoId = const Value.absent(),
                Value<String> exercicioId = const Value.absent(),
                Value<int> ordem = const Value.absent(),
                Value<int> series = const Value.absent(),
                Value<int> repeticoes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TreinoExerciciosCompanion(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                treinoId: treinoId,
                exercicioId: exercicioId,
                ordem: ordem,
                series: series,
                repeticoes: repeticoes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<SyncStatus> syncStatus = const Value.absent(),
                required String treinoId,
                required String exercicioId,
                required int ordem,
                required int series,
                required int repeticoes,
                Value<int> rowid = const Value.absent(),
              }) => TreinoExerciciosCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                treinoId: treinoId,
                exercicioId: exercicioId,
                ordem: ordem,
                series: series,
                repeticoes: repeticoes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TreinoExerciciosTable, TreinoExercicioData>(
                    table,
                  ),
                  $$TreinoExerciciosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({treinoId = false, exercicioId = false}) {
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
                    if (treinoId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.treinoId,
                                referencedTable:
                                    $$TreinoExerciciosTableReferences
                                        ._treinoIdTable(db),
                                referencedColumn:
                                    $$TreinoExerciciosTableReferences
                                        ._treinoIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (exercicioId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.exercicioId,
                                referencedTable:
                                    $$TreinoExerciciosTableReferences
                                        ._exercicioIdTable(db),
                                referencedColumn:
                                    $$TreinoExerciciosTableReferences
                                        ._exercicioIdTable(db)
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

typedef $$TreinoExerciciosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TreinoExerciciosTable,
      TreinoExercicioData,
      $$TreinoExerciciosTableFilterComposer,
      $$TreinoExerciciosTableOrderingComposer,
      $$TreinoExerciciosTableAnnotationComposer,
      $$TreinoExerciciosTableCreateCompanionBuilder,
      $$TreinoExerciciosTableUpdateCompanionBuilder,
      (TreinoExercicioData, $$TreinoExerciciosTableReferences),
      TreinoExercicioData,
      PrefetchHooks Function({bool treinoId, bool exercicioId})
    >;
typedef $$AcademiasTableCreateCompanionBuilder =
    AcademiasCompanion Function({
      required String id,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<SyncStatus> syncStatus,
      required String nome,
      Value<String?> endereco,
      Value<double?> latitude,
      Value<double?> longitude,
      Value<int> rowid,
    });
typedef $$AcademiasTableUpdateCompanionBuilder =
    AcademiasCompanion Function({
      Value<String> id,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<SyncStatus> syncStatus,
      Value<String> nome,
      Value<String?> endereco,
      Value<double?> latitude,
      Value<double?> longitude,
      Value<int> rowid,
    });

final class $$AcademiasTableReferences
    extends BaseReferences<_$AppDatabase, $AcademiasTable, AcademiaData> {
  $$AcademiasTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$SessoesTreinoTable, List<SessaoTreinoData>>
  _sessoesTreinoRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.sessoesTreino,
    aliasName: 'academias__id__sessoes_treino__academia_id',
  );

  $$SessoesTreinoTableProcessedTableManager get sessoesTreinoRefs {
    final manager = $$SessoesTreinoTableTableManager(
      $_db,
      $_db.sessoesTreino,
    ).filter((f) => f.academiaId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_sessoesTreinoRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$AcademiasTableFilterComposer
    extends Composer<_$AppDatabase, $AcademiasTable> {
  $$AcademiasTableFilterComposer({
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

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<SyncStatus, SyncStatus, String>
  get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endereco => $composableBuilder(
    column: $table.endereco,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> sessoesTreinoRefs(
    Expression<bool> Function($$SessoesTreinoTableFilterComposer f) f,
  ) {
    final $$SessoesTreinoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessoesTreino,
      getReferencedColumn: (t) => t.academiaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessoesTreinoTableFilterComposer(
            $db: $db,
            $table: $db.sessoesTreino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AcademiasTableOrderingComposer
    extends Composer<_$AppDatabase, $AcademiasTable> {
  $$AcademiasTableOrderingComposer({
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

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endereco => $composableBuilder(
    column: $table.endereco,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AcademiasTableAnnotationComposer
    extends Composer<_$AppDatabase, $AcademiasTable> {
  $$AcademiasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<SyncStatus, String> get syncStatus =>
      $composableBuilder(
        column: $table.syncStatus,
        builder: (column) => column,
      );

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get endereco =>
      $composableBuilder(column: $table.endereco, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  Expression<T> sessoesTreinoRefs<T extends Object>(
    Expression<T> Function($$SessoesTreinoTableAnnotationComposer a) f,
  ) {
    final $$SessoesTreinoTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessoesTreino,
      getReferencedColumn: (t) => t.academiaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessoesTreinoTableAnnotationComposer(
            $db: $db,
            $table: $db.sessoesTreino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AcademiasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AcademiasTable,
          AcademiaData,
          $$AcademiasTableFilterComposer,
          $$AcademiasTableOrderingComposer,
          $$AcademiasTableAnnotationComposer,
          $$AcademiasTableCreateCompanionBuilder,
          $$AcademiasTableUpdateCompanionBuilder,
          (AcademiaData, $$AcademiasTableReferences),
          AcademiaData,
          PrefetchHooks Function({bool sessoesTreinoRefs})
        > {
  $$AcademiasTableTableManager(_$AppDatabase db, $AcademiasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AcademiasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AcademiasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AcademiasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<SyncStatus> syncStatus = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<String?> endereco = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcademiasCompanion(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                nome: nome,
                endereco: endereco,
                latitude: latitude,
                longitude: longitude,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<SyncStatus> syncStatus = const Value.absent(),
                required String nome,
                Value<String?> endereco = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcademiasCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                nome: nome,
                endereco: endereco,
                latitude: latitude,
                longitude: longitude,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AcademiasTable, AcademiaData>(table),
                  $$AcademiasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sessoesTreinoRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (sessoesTreinoRefs) db.sessoesTreino,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (sessoesTreinoRefs)
                    await $_getPrefetchedDataByColumns<
                      AcademiaData,
                      $AcademiasTable,
                      SessaoTreinoData,
                      $SessoesTreinoTable
                    >(
                      currentTable: table,
                      referencedTable: $$AcademiasTableReferences
                          ._sessoesTreinoRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$AcademiasTableReferences(
                            db,
                            table,
                            p0,
                          ).sessoesTreinoRefs,
                      currentColumn: 'id',
                      referencedColumn: 'academia_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$AcademiasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AcademiasTable,
      AcademiaData,
      $$AcademiasTableFilterComposer,
      $$AcademiasTableOrderingComposer,
      $$AcademiasTableAnnotationComposer,
      $$AcademiasTableCreateCompanionBuilder,
      $$AcademiasTableUpdateCompanionBuilder,
      (AcademiaData, $$AcademiasTableReferences),
      AcademiaData,
      PrefetchHooks Function({bool sessoesTreinoRefs})
    >;
typedef $$SessoesTreinoTableCreateCompanionBuilder =
    SessoesTreinoCompanion Function({
      required String id,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<SyncStatus> syncStatus,
      required String treinoId,
      Value<String?> academiaId,
      required DateTime dataHora,
      Value<DateTime?> fim,
      Value<int?> duracaoMinutos,
      Value<String?> observacoes,
      Value<int> rowid,
    });
typedef $$SessoesTreinoTableUpdateCompanionBuilder =
    SessoesTreinoCompanion Function({
      Value<String> id,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<SyncStatus> syncStatus,
      Value<String> treinoId,
      Value<String?> academiaId,
      Value<DateTime> dataHora,
      Value<DateTime?> fim,
      Value<int?> duracaoMinutos,
      Value<String?> observacoes,
      Value<int> rowid,
    });

final class $$SessoesTreinoTableReferences
    extends
        BaseReferences<_$AppDatabase, $SessoesTreinoTable, SessaoTreinoData> {
  $$SessoesTreinoTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TreinosTable _treinoIdTable(_$AppDatabase db) =>
      db.treinos.createAlias('sessoes_treino__treino_id__treinos__id');

  $$TreinosTableProcessedTableManager get treinoId {
    final $_column = $_itemColumn<String>('treino_id')!;

    final manager = $$TreinosTableTableManager(
      $_db,
      $_db.treinos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_treinoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $AcademiasTable _academiaIdTable(_$AppDatabase db) =>
      db.academias.createAlias('sessoes_treino__academia_id__academias__id');

  $$AcademiasTableProcessedTableManager? get academiaId {
    final $_column = $_itemColumn<String>('academia_id');
    if ($_column == null) return null;
    final manager = $$AcademiasTableTableManager(
      $_db,
      $_db.academias,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_academiaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$SeriesRealizadasTable, List<SerieRealizadaData>>
  _seriesRealizadasRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.seriesRealizadas,
    aliasName: 'sessoes_treino__id__series_realizadas__sessao_id',
  );

  $$SeriesRealizadasTableProcessedTableManager get seriesRealizadasRefs {
    final manager = $$SeriesRealizadasTableTableManager(
      $_db,
      $_db.seriesRealizadas,
    ).filter((f) => f.sessaoId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _seriesRealizadasRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SessoesTreinoTableFilterComposer
    extends Composer<_$AppDatabase, $SessoesTreinoTable> {
  $$SessoesTreinoTableFilterComposer({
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

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<SyncStatus, SyncStatus, String>
  get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<DateTime> get dataHora => $composableBuilder(
    column: $table.dataHora,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fim => $composableBuilder(
    column: $table.fim,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get duracaoMinutos => $composableBuilder(
    column: $table.duracaoMinutos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get observacoes => $composableBuilder(
    column: $table.observacoes,
    builder: (column) => ColumnFilters(column),
  );

  $$TreinosTableFilterComposer get treinoId {
    final $$TreinosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.treinoId,
      referencedTable: $db.treinos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TreinosTableFilterComposer(
            $db: $db,
            $table: $db.treinos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AcademiasTableFilterComposer get academiaId {
    final $$AcademiasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.academiaId,
      referencedTable: $db.academias,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AcademiasTableFilterComposer(
            $db: $db,
            $table: $db.academias,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> seriesRealizadasRefs(
    Expression<bool> Function($$SeriesRealizadasTableFilterComposer f) f,
  ) {
    final $$SeriesRealizadasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.seriesRealizadas,
      getReferencedColumn: (t) => t.sessaoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SeriesRealizadasTableFilterComposer(
            $db: $db,
            $table: $db.seriesRealizadas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SessoesTreinoTableOrderingComposer
    extends Composer<_$AppDatabase, $SessoesTreinoTable> {
  $$SessoesTreinoTableOrderingComposer({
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

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dataHora => $composableBuilder(
    column: $table.dataHora,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fim => $composableBuilder(
    column: $table.fim,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get duracaoMinutos => $composableBuilder(
    column: $table.duracaoMinutos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get observacoes => $composableBuilder(
    column: $table.observacoes,
    builder: (column) => ColumnOrderings(column),
  );

  $$TreinosTableOrderingComposer get treinoId {
    final $$TreinosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.treinoId,
      referencedTable: $db.treinos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TreinosTableOrderingComposer(
            $db: $db,
            $table: $db.treinos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AcademiasTableOrderingComposer get academiaId {
    final $$AcademiasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.academiaId,
      referencedTable: $db.academias,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AcademiasTableOrderingComposer(
            $db: $db,
            $table: $db.academias,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SessoesTreinoTableAnnotationComposer
    extends Composer<_$AppDatabase, $SessoesTreinoTable> {
  $$SessoesTreinoTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<SyncStatus, String> get syncStatus =>
      $composableBuilder(
        column: $table.syncStatus,
        builder: (column) => column,
      );

  GeneratedColumn<DateTime> get dataHora =>
      $composableBuilder(column: $table.dataHora, builder: (column) => column);

  GeneratedColumn<DateTime> get fim =>
      $composableBuilder(column: $table.fim, builder: (column) => column);

  GeneratedColumn<int> get duracaoMinutos => $composableBuilder(
    column: $table.duracaoMinutos,
    builder: (column) => column,
  );

  GeneratedColumn<String> get observacoes => $composableBuilder(
    column: $table.observacoes,
    builder: (column) => column,
  );

  $$TreinosTableAnnotationComposer get treinoId {
    final $$TreinosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.treinoId,
      referencedTable: $db.treinos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TreinosTableAnnotationComposer(
            $db: $db,
            $table: $db.treinos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AcademiasTableAnnotationComposer get academiaId {
    final $$AcademiasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.academiaId,
      referencedTable: $db.academias,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AcademiasTableAnnotationComposer(
            $db: $db,
            $table: $db.academias,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> seriesRealizadasRefs<T extends Object>(
    Expression<T> Function($$SeriesRealizadasTableAnnotationComposer a) f,
  ) {
    final $$SeriesRealizadasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.seriesRealizadas,
      getReferencedColumn: (t) => t.sessaoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SeriesRealizadasTableAnnotationComposer(
            $db: $db,
            $table: $db.seriesRealizadas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SessoesTreinoTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SessoesTreinoTable,
          SessaoTreinoData,
          $$SessoesTreinoTableFilterComposer,
          $$SessoesTreinoTableOrderingComposer,
          $$SessoesTreinoTableAnnotationComposer,
          $$SessoesTreinoTableCreateCompanionBuilder,
          $$SessoesTreinoTableUpdateCompanionBuilder,
          (SessaoTreinoData, $$SessoesTreinoTableReferences),
          SessaoTreinoData,
          PrefetchHooks Function({
            bool treinoId,
            bool academiaId,
            bool seriesRealizadasRefs,
          })
        > {
  $$SessoesTreinoTableTableManager(_$AppDatabase db, $SessoesTreinoTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SessoesTreinoTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SessoesTreinoTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SessoesTreinoTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<SyncStatus> syncStatus = const Value.absent(),
                Value<String> treinoId = const Value.absent(),
                Value<String?> academiaId = const Value.absent(),
                Value<DateTime> dataHora = const Value.absent(),
                Value<DateTime?> fim = const Value.absent(),
                Value<int?> duracaoMinutos = const Value.absent(),
                Value<String?> observacoes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SessoesTreinoCompanion(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                treinoId: treinoId,
                academiaId: academiaId,
                dataHora: dataHora,
                fim: fim,
                duracaoMinutos: duracaoMinutos,
                observacoes: observacoes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<SyncStatus> syncStatus = const Value.absent(),
                required String treinoId,
                Value<String?> academiaId = const Value.absent(),
                required DateTime dataHora,
                Value<DateTime?> fim = const Value.absent(),
                Value<int?> duracaoMinutos = const Value.absent(),
                Value<String?> observacoes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SessoesTreinoCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                treinoId: treinoId,
                academiaId: academiaId,
                dataHora: dataHora,
                fim: fim,
                duracaoMinutos: duracaoMinutos,
                observacoes: observacoes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SessoesTreinoTable, SessaoTreinoData>(table),
                  $$SessoesTreinoTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                treinoId = false,
                academiaId = false,
                seriesRealizadasRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (seriesRealizadasRefs) db.seriesRealizadas,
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
                        if (treinoId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.treinoId,
                                    referencedTable:
                                        $$SessoesTreinoTableReferences
                                            ._treinoIdTable(db),
                                    referencedColumn:
                                        $$SessoesTreinoTableReferences
                                            ._treinoIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (academiaId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.academiaId,
                                    referencedTable:
                                        $$SessoesTreinoTableReferences
                                            ._academiaIdTable(db),
                                    referencedColumn:
                                        $$SessoesTreinoTableReferences
                                            ._academiaIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (seriesRealizadasRefs)
                        await $_getPrefetchedDataByColumns<
                          SessaoTreinoData,
                          $SessoesTreinoTable,
                          SerieRealizadaData,
                          $SeriesRealizadasTable
                        >(
                          currentTable: table,
                          referencedTable: $$SessoesTreinoTableReferences
                              ._seriesRealizadasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SessoesTreinoTableReferences(
                                db,
                                table,
                                p0,
                              ).seriesRealizadasRefs,
                          currentColumn: 'id',
                          referencedColumn: 'sessao_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SessoesTreinoTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SessoesTreinoTable,
      SessaoTreinoData,
      $$SessoesTreinoTableFilterComposer,
      $$SessoesTreinoTableOrderingComposer,
      $$SessoesTreinoTableAnnotationComposer,
      $$SessoesTreinoTableCreateCompanionBuilder,
      $$SessoesTreinoTableUpdateCompanionBuilder,
      (SessaoTreinoData, $$SessoesTreinoTableReferences),
      SessaoTreinoData,
      PrefetchHooks Function({
        bool treinoId,
        bool academiaId,
        bool seriesRealizadasRefs,
      })
    >;
typedef $$SeriesRealizadasTableCreateCompanionBuilder =
    SeriesRealizadasCompanion Function({
      required String id,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<SyncStatus> syncStatus,
      required String sessaoId,
      required String exercicioId,
      required int numeroSerie,
      Value<int?> repeticoes,
      Value<double?> cargaKg,
      Value<int> rowid,
    });
typedef $$SeriesRealizadasTableUpdateCompanionBuilder =
    SeriesRealizadasCompanion Function({
      Value<String> id,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<SyncStatus> syncStatus,
      Value<String> sessaoId,
      Value<String> exercicioId,
      Value<int> numeroSerie,
      Value<int?> repeticoes,
      Value<double?> cargaKg,
      Value<int> rowid,
    });

final class $$SeriesRealizadasTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $SeriesRealizadasTable,
          SerieRealizadaData
        > {
  $$SeriesRealizadasTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SessoesTreinoTable _sessaoIdTable(_$AppDatabase db) => db
      .sessoesTreino
      .createAlias('series_realizadas__sessao_id__sessoes_treino__id');

  $$SessoesTreinoTableProcessedTableManager get sessaoId {
    final $_column = $_itemColumn<String>('sessao_id')!;

    final manager = $$SessoesTreinoTableTableManager(
      $_db,
      $_db.sessoesTreino,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessaoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ExerciciosTable _exercicioIdTable(_$AppDatabase db) => db.exercicios
      .createAlias('series_realizadas__exercicio_id__exercicios__id');

  $$ExerciciosTableProcessedTableManager get exercicioId {
    final $_column = $_itemColumn<String>('exercicio_id')!;

    final manager = $$ExerciciosTableTableManager(
      $_db,
      $_db.exercicios,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_exercicioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SeriesRealizadasTableFilterComposer
    extends Composer<_$AppDatabase, $SeriesRealizadasTable> {
  $$SeriesRealizadasTableFilterComposer({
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

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<SyncStatus, SyncStatus, String>
  get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get numeroSerie => $composableBuilder(
    column: $table.numeroSerie,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get repeticoes => $composableBuilder(
    column: $table.repeticoes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cargaKg => $composableBuilder(
    column: $table.cargaKg,
    builder: (column) => ColumnFilters(column),
  );

  $$SessoesTreinoTableFilterComposer get sessaoId {
    final $$SessoesTreinoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessaoId,
      referencedTable: $db.sessoesTreino,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessoesTreinoTableFilterComposer(
            $db: $db,
            $table: $db.sessoesTreino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExerciciosTableFilterComposer get exercicioId {
    final $$ExerciciosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exercicioId,
      referencedTable: $db.exercicios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExerciciosTableFilterComposer(
            $db: $db,
            $table: $db.exercicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SeriesRealizadasTableOrderingComposer
    extends Composer<_$AppDatabase, $SeriesRealizadasTable> {
  $$SeriesRealizadasTableOrderingComposer({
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

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get numeroSerie => $composableBuilder(
    column: $table.numeroSerie,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get repeticoes => $composableBuilder(
    column: $table.repeticoes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cargaKg => $composableBuilder(
    column: $table.cargaKg,
    builder: (column) => ColumnOrderings(column),
  );

  $$SessoesTreinoTableOrderingComposer get sessaoId {
    final $$SessoesTreinoTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessaoId,
      referencedTable: $db.sessoesTreino,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessoesTreinoTableOrderingComposer(
            $db: $db,
            $table: $db.sessoesTreino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExerciciosTableOrderingComposer get exercicioId {
    final $$ExerciciosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exercicioId,
      referencedTable: $db.exercicios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExerciciosTableOrderingComposer(
            $db: $db,
            $table: $db.exercicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SeriesRealizadasTableAnnotationComposer
    extends Composer<_$AppDatabase, $SeriesRealizadasTable> {
  $$SeriesRealizadasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<SyncStatus, String> get syncStatus =>
      $composableBuilder(
        column: $table.syncStatus,
        builder: (column) => column,
      );

  GeneratedColumn<int> get numeroSerie => $composableBuilder(
    column: $table.numeroSerie,
    builder: (column) => column,
  );

  GeneratedColumn<int> get repeticoes => $composableBuilder(
    column: $table.repeticoes,
    builder: (column) => column,
  );

  GeneratedColumn<double> get cargaKg =>
      $composableBuilder(column: $table.cargaKg, builder: (column) => column);

  $$SessoesTreinoTableAnnotationComposer get sessaoId {
    final $$SessoesTreinoTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessaoId,
      referencedTable: $db.sessoesTreino,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessoesTreinoTableAnnotationComposer(
            $db: $db,
            $table: $db.sessoesTreino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExerciciosTableAnnotationComposer get exercicioId {
    final $$ExerciciosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exercicioId,
      referencedTable: $db.exercicios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExerciciosTableAnnotationComposer(
            $db: $db,
            $table: $db.exercicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SeriesRealizadasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SeriesRealizadasTable,
          SerieRealizadaData,
          $$SeriesRealizadasTableFilterComposer,
          $$SeriesRealizadasTableOrderingComposer,
          $$SeriesRealizadasTableAnnotationComposer,
          $$SeriesRealizadasTableCreateCompanionBuilder,
          $$SeriesRealizadasTableUpdateCompanionBuilder,
          (SerieRealizadaData, $$SeriesRealizadasTableReferences),
          SerieRealizadaData,
          PrefetchHooks Function({bool sessaoId, bool exercicioId})
        > {
  $$SeriesRealizadasTableTableManager(
    _$AppDatabase db,
    $SeriesRealizadasTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SeriesRealizadasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SeriesRealizadasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SeriesRealizadasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<SyncStatus> syncStatus = const Value.absent(),
                Value<String> sessaoId = const Value.absent(),
                Value<String> exercicioId = const Value.absent(),
                Value<int> numeroSerie = const Value.absent(),
                Value<int?> repeticoes = const Value.absent(),
                Value<double?> cargaKg = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SeriesRealizadasCompanion(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                sessaoId: sessaoId,
                exercicioId: exercicioId,
                numeroSerie: numeroSerie,
                repeticoes: repeticoes,
                cargaKg: cargaKg,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<SyncStatus> syncStatus = const Value.absent(),
                required String sessaoId,
                required String exercicioId,
                required int numeroSerie,
                Value<int?> repeticoes = const Value.absent(),
                Value<double?> cargaKg = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SeriesRealizadasCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                sessaoId: sessaoId,
                exercicioId: exercicioId,
                numeroSerie: numeroSerie,
                repeticoes: repeticoes,
                cargaKg: cargaKg,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SeriesRealizadasTable, SerieRealizadaData>(
                    table,
                  ),
                  $$SeriesRealizadasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sessaoId = false, exercicioId = false}) {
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
                    if (sessaoId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.sessaoId,
                                referencedTable:
                                    $$SeriesRealizadasTableReferences
                                        ._sessaoIdTable(db),
                                referencedColumn:
                                    $$SeriesRealizadasTableReferences
                                        ._sessaoIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (exercicioId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.exercicioId,
                                referencedTable:
                                    $$SeriesRealizadasTableReferences
                                        ._exercicioIdTable(db),
                                referencedColumn:
                                    $$SeriesRealizadasTableReferences
                                        ._exercicioIdTable(db)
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

typedef $$SeriesRealizadasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SeriesRealizadasTable,
      SerieRealizadaData,
      $$SeriesRealizadasTableFilterComposer,
      $$SeriesRealizadasTableOrderingComposer,
      $$SeriesRealizadasTableAnnotationComposer,
      $$SeriesRealizadasTableCreateCompanionBuilder,
      $$SeriesRealizadasTableUpdateCompanionBuilder,
      (SerieRealizadaData, $$SeriesRealizadasTableReferences),
      SerieRealizadaData,
      PrefetchHooks Function({bool sessaoId, bool exercicioId})
    >;
typedef $$ConfigsTableCreateCompanionBuilder =
    ConfigsCompanion Function({
      required String chave,
      required String valor,
      Value<int> rowid,
    });
typedef $$ConfigsTableUpdateCompanionBuilder =
    ConfigsCompanion Function({
      Value<String> chave,
      Value<String> valor,
      Value<int> rowid,
    });

class $$ConfigsTableFilterComposer
    extends Composer<_$AppDatabase, $ConfigsTable> {
  $$ConfigsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get chave => $composableBuilder(
    column: $table.chave,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ConfigsTableOrderingComposer
    extends Composer<_$AppDatabase, $ConfigsTable> {
  $$ConfigsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get chave => $composableBuilder(
    column: $table.chave,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ConfigsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ConfigsTable> {
  $$ConfigsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get chave =>
      $composableBuilder(column: $table.chave, builder: (column) => column);

  GeneratedColumn<String> get valor =>
      $composableBuilder(column: $table.valor, builder: (column) => column);
}

class $$ConfigsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ConfigsTable,
          ConfigData,
          $$ConfigsTableFilterComposer,
          $$ConfigsTableOrderingComposer,
          $$ConfigsTableAnnotationComposer,
          $$ConfigsTableCreateCompanionBuilder,
          $$ConfigsTableUpdateCompanionBuilder,
          (
            ConfigData,
            BaseReferences<_$AppDatabase, $ConfigsTable, ConfigData>,
          ),
          ConfigData,
          PrefetchHooks Function()
        > {
  $$ConfigsTableTableManager(_$AppDatabase db, $ConfigsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ConfigsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ConfigsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ConfigsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> chave = const Value.absent(),
                Value<String> valor = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ConfigsCompanion(chave: chave, valor: valor, rowid: rowid),
          createCompanionCallback:
              ({
                required String chave,
                required String valor,
                Value<int> rowid = const Value.absent(),
              }) => ConfigsCompanion.insert(
                chave: chave,
                valor: valor,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ConfigsTable, ConfigData>(table),
                  BaseReferences<_$AppDatabase, $ConfigsTable, ConfigData>(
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

typedef $$ConfigsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ConfigsTable,
      ConfigData,
      $$ConfigsTableFilterComposer,
      $$ConfigsTableOrderingComposer,
      $$ConfigsTableAnnotationComposer,
      $$ConfigsTableCreateCompanionBuilder,
      $$ConfigsTableUpdateCompanionBuilder,
      (ConfigData, BaseReferences<_$AppDatabase, $ConfigsTable, ConfigData>),
      ConfigData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ExerciciosTableTableManager get exercicios =>
      $$ExerciciosTableTableManager(_db, _db.exercicios);
  $$TreinosTableTableManager get treinos =>
      $$TreinosTableTableManager(_db, _db.treinos);
  $$TreinoExerciciosTableTableManager get treinoExercicios =>
      $$TreinoExerciciosTableTableManager(_db, _db.treinoExercicios);
  $$AcademiasTableTableManager get academias =>
      $$AcademiasTableTableManager(_db, _db.academias);
  $$SessoesTreinoTableTableManager get sessoesTreino =>
      $$SessoesTreinoTableTableManager(_db, _db.sessoesTreino);
  $$SeriesRealizadasTableTableManager get seriesRealizadas =>
      $$SeriesRealizadasTableTableManager(_db, _db.seriesRealizadas);
  $$ConfigsTableTableManager get configs =>
      $$ConfigsTableTableManager(_db, _db.configs);
}
