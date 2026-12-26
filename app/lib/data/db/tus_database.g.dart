// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tus_database.dart';

// ignore_for_file: type=lint
class $ContentMetaTable extends ContentMeta
    with TableInfo<$ContentMetaTable, ContentMetaRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ContentMetaTable(this.attachedDatabase, [this._alias]);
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
  static const String $name = 'content_meta';
  @override
  VerificationContext validateIntegrity(
    Insertable<ContentMetaRow> instance, {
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
  ContentMetaRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ContentMetaRow(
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
  $ContentMetaTable createAlias(String alias) {
    return $ContentMetaTable(attachedDatabase, alias);
  }
}

class ContentMetaRow extends DataClass implements Insertable<ContentMetaRow> {
  final String key;
  final String value;
  const ContentMetaRow({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  ContentMetaCompanion toCompanion(bool nullToAbsent) {
    return ContentMetaCompanion(key: Value(key), value: Value(value));
  }

  factory ContentMetaRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ContentMetaRow(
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

  ContentMetaRow copyWith({String? key, String? value}) =>
      ContentMetaRow(key: key ?? this.key, value: value ?? this.value);
  ContentMetaRow copyWithCompanion(ContentMetaCompanion data) {
    return ContentMetaRow(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ContentMetaRow(')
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
      (other is ContentMetaRow &&
          other.key == this.key &&
          other.value == this.value);
}

class ContentMetaCompanion extends UpdateCompanion<ContentMetaRow> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const ContentMetaCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ContentMetaCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<ContentMetaRow> custom({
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

  ContentMetaCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return ContentMetaCompanion(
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
    return (StringBuffer('ContentMetaCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $McqQuestionsTable extends McqQuestions
    with TableInfo<$McqQuestionsTable, McqQuestionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $McqQuestionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionMeta = const VerificationMeta(
    'session',
  );
  @override
  late final GeneratedColumn<String> session = GeneratedColumn<String>(
    'session',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _branchMeta = const VerificationMeta('branch');
  @override
  late final GeneratedColumn<String> branch = GeneratedColumn<String>(
    'branch',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _subtopicMeta = const VerificationMeta(
    'subtopic',
  );
  @override
  late final GeneratedColumn<String> subtopic = GeneratedColumn<String>(
    'subtopic',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _difficultyMeta = const VerificationMeta(
    'difficulty',
  );
  @override
  late final GeneratedColumn<int> difficulty = GeneratedColumn<int>(
    'difficulty',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isVignetteMeta = const VerificationMeta(
    'isVignette',
  );
  @override
  late final GeneratedColumn<bool> isVignette = GeneratedColumn<bool>(
    'is_vignette',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_vignette" IN (0, 1))',
    ),
  );
  static const VerificationMeta _hasNegativeStemMeta = const VerificationMeta(
    'hasNegativeStem',
  );
  @override
  late final GeneratedColumn<bool> hasNegativeStem = GeneratedColumn<bool>(
    'has_negative_stem',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_negative_stem" IN (0, 1))',
    ),
  );
  static const VerificationMeta _frequencyTagMeta = const VerificationMeta(
    'frequencyTag',
  );
  @override
  late final GeneratedColumn<String> frequencyTag = GeneratedColumn<String>(
    'frequency_tag',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stemMeta = const VerificationMeta('stem');
  @override
  late final GeneratedColumn<String> stem = GeneratedColumn<String>(
    'stem',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _optionsJsonMeta = const VerificationMeta(
    'optionsJson',
  );
  @override
  late final GeneratedColumn<String> optionsJson = GeneratedColumn<String>(
    'options_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _correctIndexMeta = const VerificationMeta(
    'correctIndex',
  );
  @override
  late final GeneratedColumn<int> correctIndex = GeneratedColumn<int>(
    'correct_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _optionExplanationsJsonMeta =
      const VerificationMeta('optionExplanationsJson');
  @override
  late final GeneratedColumn<String> optionExplanationsJson =
      GeneratedColumn<String>(
        'option_explanations_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _trapNoteMeta = const VerificationMeta(
    'trapNote',
  );
  @override
  late final GeneratedColumn<String> trapNote = GeneratedColumn<String>(
    'trap_note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bridgeNoteMeta = const VerificationMeta(
    'bridgeNote',
  );
  @override
  late final GeneratedColumn<String> bridgeNote = GeneratedColumn<String>(
    'bridge_note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _referenceMeta = const VerificationMeta(
    'reference',
  );
  @override
  late final GeneratedColumn<String> reference = GeneratedColumn<String>(
    'reference',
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
    session,
    branch,
    subtopic,
    difficulty,
    isVignette,
    hasNegativeStem,
    frequencyTag,
    stem,
    optionsJson,
    correctIndex,
    optionExplanationsJson,
    trapNote,
    bridgeNote,
    reference,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mcq_questions';
  @override
  VerificationContext validateIntegrity(
    Insertable<McqQuestionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('session')) {
      context.handle(
        _sessionMeta,
        session.isAcceptableOrUnknown(data['session']!, _sessionMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionMeta);
    }
    if (data.containsKey('branch')) {
      context.handle(
        _branchMeta,
        branch.isAcceptableOrUnknown(data['branch']!, _branchMeta),
      );
    } else if (isInserting) {
      context.missing(_branchMeta);
    }
    if (data.containsKey('subtopic')) {
      context.handle(
        _subtopicMeta,
        subtopic.isAcceptableOrUnknown(data['subtopic']!, _subtopicMeta),
      );
    } else if (isInserting) {
      context.missing(_subtopicMeta);
    }
    if (data.containsKey('difficulty')) {
      context.handle(
        _difficultyMeta,
        difficulty.isAcceptableOrUnknown(data['difficulty']!, _difficultyMeta),
      );
    } else if (isInserting) {
      context.missing(_difficultyMeta);
    }
    if (data.containsKey('is_vignette')) {
      context.handle(
        _isVignetteMeta,
        isVignette.isAcceptableOrUnknown(data['is_vignette']!, _isVignetteMeta),
      );
    } else if (isInserting) {
      context.missing(_isVignetteMeta);
    }
    if (data.containsKey('has_negative_stem')) {
      context.handle(
        _hasNegativeStemMeta,
        hasNegativeStem.isAcceptableOrUnknown(
          data['has_negative_stem']!,
          _hasNegativeStemMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_hasNegativeStemMeta);
    }
    if (data.containsKey('frequency_tag')) {
      context.handle(
        _frequencyTagMeta,
        frequencyTag.isAcceptableOrUnknown(
          data['frequency_tag']!,
          _frequencyTagMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_frequencyTagMeta);
    }
    if (data.containsKey('stem')) {
      context.handle(
        _stemMeta,
        stem.isAcceptableOrUnknown(data['stem']!, _stemMeta),
      );
    } else if (isInserting) {
      context.missing(_stemMeta);
    }
    if (data.containsKey('options_json')) {
      context.handle(
        _optionsJsonMeta,
        optionsJson.isAcceptableOrUnknown(
          data['options_json']!,
          _optionsJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_optionsJsonMeta);
    }
    if (data.containsKey('correct_index')) {
      context.handle(
        _correctIndexMeta,
        correctIndex.isAcceptableOrUnknown(
          data['correct_index']!,
          _correctIndexMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_correctIndexMeta);
    }
    if (data.containsKey('option_explanations_json')) {
      context.handle(
        _optionExplanationsJsonMeta,
        optionExplanationsJson.isAcceptableOrUnknown(
          data['option_explanations_json']!,
          _optionExplanationsJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_optionExplanationsJsonMeta);
    }
    if (data.containsKey('trap_note')) {
      context.handle(
        _trapNoteMeta,
        trapNote.isAcceptableOrUnknown(data['trap_note']!, _trapNoteMeta),
      );
    } else if (isInserting) {
      context.missing(_trapNoteMeta);
    }
    if (data.containsKey('bridge_note')) {
      context.handle(
        _bridgeNoteMeta,
        bridgeNote.isAcceptableOrUnknown(data['bridge_note']!, _bridgeNoteMeta),
      );
    } else if (isInserting) {
      context.missing(_bridgeNoteMeta);
    }
    if (data.containsKey('reference')) {
      context.handle(
        _referenceMeta,
        reference.isAcceptableOrUnknown(data['reference']!, _referenceMeta),
      );
    } else if (isInserting) {
      context.missing(_referenceMeta);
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
  McqQuestionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return McqQuestionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      session: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session'],
      )!,
      branch: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}branch'],
      )!,
      subtopic: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subtopic'],
      )!,
      difficulty: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}difficulty'],
      )!,
      isVignette: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_vignette'],
      )!,
      hasNegativeStem: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_negative_stem'],
      )!,
      frequencyTag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}frequency_tag'],
      )!,
      stem: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}stem'],
      )!,
      optionsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}options_json'],
      )!,
      correctIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}correct_index'],
      )!,
      optionExplanationsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}option_explanations_json'],
      )!,
      trapNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trap_note'],
      )!,
      bridgeNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bridge_note'],
      )!,
      reference: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $McqQuestionsTable createAlias(String alias) {
    return $McqQuestionsTable(attachedDatabase, alias);
  }
}

class McqQuestionRow extends DataClass implements Insertable<McqQuestionRow> {
  final String id;
  final String session;
  final String branch;
  final String subtopic;
  final int difficulty;
  final bool isVignette;
  final bool hasNegativeStem;
  final String frequencyTag;
  final String stem;
  final String optionsJson;
  final int correctIndex;
  final String optionExplanationsJson;
  final String trapNote;
  final String bridgeNote;
  final String reference;
  final int sortOrder;
  const McqQuestionRow({
    required this.id,
    required this.session,
    required this.branch,
    required this.subtopic,
    required this.difficulty,
    required this.isVignette,
    required this.hasNegativeStem,
    required this.frequencyTag,
    required this.stem,
    required this.optionsJson,
    required this.correctIndex,
    required this.optionExplanationsJson,
    required this.trapNote,
    required this.bridgeNote,
    required this.reference,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['session'] = Variable<String>(session);
    map['branch'] = Variable<String>(branch);
    map['subtopic'] = Variable<String>(subtopic);
    map['difficulty'] = Variable<int>(difficulty);
    map['is_vignette'] = Variable<bool>(isVignette);
    map['has_negative_stem'] = Variable<bool>(hasNegativeStem);
    map['frequency_tag'] = Variable<String>(frequencyTag);
    map['stem'] = Variable<String>(stem);
    map['options_json'] = Variable<String>(optionsJson);
    map['correct_index'] = Variable<int>(correctIndex);
    map['option_explanations_json'] = Variable<String>(optionExplanationsJson);
    map['trap_note'] = Variable<String>(trapNote);
    map['bridge_note'] = Variable<String>(bridgeNote);
    map['reference'] = Variable<String>(reference);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  McqQuestionsCompanion toCompanion(bool nullToAbsent) {
    return McqQuestionsCompanion(
      id: Value(id),
      session: Value(session),
      branch: Value(branch),
      subtopic: Value(subtopic),
      difficulty: Value(difficulty),
      isVignette: Value(isVignette),
      hasNegativeStem: Value(hasNegativeStem),
      frequencyTag: Value(frequencyTag),
      stem: Value(stem),
      optionsJson: Value(optionsJson),
      correctIndex: Value(correctIndex),
      optionExplanationsJson: Value(optionExplanationsJson),
      trapNote: Value(trapNote),
      bridgeNote: Value(bridgeNote),
      reference: Value(reference),
      sortOrder: Value(sortOrder),
    );
  }

  factory McqQuestionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return McqQuestionRow(
      id: serializer.fromJson<String>(json['id']),
      session: serializer.fromJson<String>(json['session']),
      branch: serializer.fromJson<String>(json['branch']),
      subtopic: serializer.fromJson<String>(json['subtopic']),
      difficulty: serializer.fromJson<int>(json['difficulty']),
      isVignette: serializer.fromJson<bool>(json['isVignette']),
      hasNegativeStem: serializer.fromJson<bool>(json['hasNegativeStem']),
      frequencyTag: serializer.fromJson<String>(json['frequencyTag']),
      stem: serializer.fromJson<String>(json['stem']),
      optionsJson: serializer.fromJson<String>(json['optionsJson']),
      correctIndex: serializer.fromJson<int>(json['correctIndex']),
      optionExplanationsJson: serializer.fromJson<String>(
        json['optionExplanationsJson'],
      ),
      trapNote: serializer.fromJson<String>(json['trapNote']),
      bridgeNote: serializer.fromJson<String>(json['bridgeNote']),
      reference: serializer.fromJson<String>(json['reference']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'session': serializer.toJson<String>(session),
      'branch': serializer.toJson<String>(branch),
      'subtopic': serializer.toJson<String>(subtopic),
      'difficulty': serializer.toJson<int>(difficulty),
      'isVignette': serializer.toJson<bool>(isVignette),
      'hasNegativeStem': serializer.toJson<bool>(hasNegativeStem),
      'frequencyTag': serializer.toJson<String>(frequencyTag),
      'stem': serializer.toJson<String>(stem),
      'optionsJson': serializer.toJson<String>(optionsJson),
      'correctIndex': serializer.toJson<int>(correctIndex),
      'optionExplanationsJson': serializer.toJson<String>(
        optionExplanationsJson,
      ),
      'trapNote': serializer.toJson<String>(trapNote),
      'bridgeNote': serializer.toJson<String>(bridgeNote),
      'reference': serializer.toJson<String>(reference),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  McqQuestionRow copyWith({
    String? id,
    String? session,
    String? branch,
    String? subtopic,
    int? difficulty,
    bool? isVignette,
    bool? hasNegativeStem,
    String? frequencyTag,
    String? stem,
    String? optionsJson,
    int? correctIndex,
    String? optionExplanationsJson,
    String? trapNote,
    String? bridgeNote,
    String? reference,
    int? sortOrder,
  }) => McqQuestionRow(
    id: id ?? this.id,
    session: session ?? this.session,
    branch: branch ?? this.branch,
    subtopic: subtopic ?? this.subtopic,
    difficulty: difficulty ?? this.difficulty,
    isVignette: isVignette ?? this.isVignette,
    hasNegativeStem: hasNegativeStem ?? this.hasNegativeStem,
    frequencyTag: frequencyTag ?? this.frequencyTag,
    stem: stem ?? this.stem,
    optionsJson: optionsJson ?? this.optionsJson,
    correctIndex: correctIndex ?? this.correctIndex,
    optionExplanationsJson:
        optionExplanationsJson ?? this.optionExplanationsJson,
    trapNote: trapNote ?? this.trapNote,
    bridgeNote: bridgeNote ?? this.bridgeNote,
    reference: reference ?? this.reference,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  McqQuestionRow copyWithCompanion(McqQuestionsCompanion data) {
    return McqQuestionRow(
      id: data.id.present ? data.id.value : this.id,
      session: data.session.present ? data.session.value : this.session,
      branch: data.branch.present ? data.branch.value : this.branch,
      subtopic: data.subtopic.present ? data.subtopic.value : this.subtopic,
      difficulty: data.difficulty.present
          ? data.difficulty.value
          : this.difficulty,
      isVignette: data.isVignette.present
          ? data.isVignette.value
          : this.isVignette,
      hasNegativeStem: data.hasNegativeStem.present
          ? data.hasNegativeStem.value
          : this.hasNegativeStem,
      frequencyTag: data.frequencyTag.present
          ? data.frequencyTag.value
          : this.frequencyTag,
      stem: data.stem.present ? data.stem.value : this.stem,
      optionsJson: data.optionsJson.present
          ? data.optionsJson.value
          : this.optionsJson,
      correctIndex: data.correctIndex.present
          ? data.correctIndex.value
          : this.correctIndex,
      optionExplanationsJson: data.optionExplanationsJson.present
          ? data.optionExplanationsJson.value
          : this.optionExplanationsJson,
      trapNote: data.trapNote.present ? data.trapNote.value : this.trapNote,
      bridgeNote: data.bridgeNote.present
          ? data.bridgeNote.value
          : this.bridgeNote,
      reference: data.reference.present ? data.reference.value : this.reference,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('McqQuestionRow(')
          ..write('id: $id, ')
          ..write('session: $session, ')
          ..write('branch: $branch, ')
          ..write('subtopic: $subtopic, ')
          ..write('difficulty: $difficulty, ')
          ..write('isVignette: $isVignette, ')
          ..write('hasNegativeStem: $hasNegativeStem, ')
          ..write('frequencyTag: $frequencyTag, ')
          ..write('stem: $stem, ')
          ..write('optionsJson: $optionsJson, ')
          ..write('correctIndex: $correctIndex, ')
          ..write('optionExplanationsJson: $optionExplanationsJson, ')
          ..write('trapNote: $trapNote, ')
          ..write('bridgeNote: $bridgeNote, ')
          ..write('reference: $reference, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    session,
    branch,
    subtopic,
    difficulty,
    isVignette,
    hasNegativeStem,
    frequencyTag,
    stem,
    optionsJson,
    correctIndex,
    optionExplanationsJson,
    trapNote,
    bridgeNote,
    reference,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is McqQuestionRow &&
          other.id == this.id &&
          other.session == this.session &&
          other.branch == this.branch &&
          other.subtopic == this.subtopic &&
          other.difficulty == this.difficulty &&
          other.isVignette == this.isVignette &&
          other.hasNegativeStem == this.hasNegativeStem &&
          other.frequencyTag == this.frequencyTag &&
          other.stem == this.stem &&
          other.optionsJson == this.optionsJson &&
          other.correctIndex == this.correctIndex &&
          other.optionExplanationsJson == this.optionExplanationsJson &&
          other.trapNote == this.trapNote &&
          other.bridgeNote == this.bridgeNote &&
          other.reference == this.reference &&
          other.sortOrder == this.sortOrder);
}

class McqQuestionsCompanion extends UpdateCompanion<McqQuestionRow> {
  final Value<String> id;
  final Value<String> session;
  final Value<String> branch;
  final Value<String> subtopic;
  final Value<int> difficulty;
  final Value<bool> isVignette;
  final Value<bool> hasNegativeStem;
  final Value<String> frequencyTag;
  final Value<String> stem;
  final Value<String> optionsJson;
  final Value<int> correctIndex;
  final Value<String> optionExplanationsJson;
  final Value<String> trapNote;
  final Value<String> bridgeNote;
  final Value<String> reference;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const McqQuestionsCompanion({
    this.id = const Value.absent(),
    this.session = const Value.absent(),
    this.branch = const Value.absent(),
    this.subtopic = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.isVignette = const Value.absent(),
    this.hasNegativeStem = const Value.absent(),
    this.frequencyTag = const Value.absent(),
    this.stem = const Value.absent(),
    this.optionsJson = const Value.absent(),
    this.correctIndex = const Value.absent(),
    this.optionExplanationsJson = const Value.absent(),
    this.trapNote = const Value.absent(),
    this.bridgeNote = const Value.absent(),
    this.reference = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  McqQuestionsCompanion.insert({
    required String id,
    required String session,
    required String branch,
    required String subtopic,
    required int difficulty,
    required bool isVignette,
    required bool hasNegativeStem,
    required String frequencyTag,
    required String stem,
    required String optionsJson,
    required int correctIndex,
    required String optionExplanationsJson,
    required String trapNote,
    required String bridgeNote,
    required String reference,
    required int sortOrder,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       session = Value(session),
       branch = Value(branch),
       subtopic = Value(subtopic),
       difficulty = Value(difficulty),
       isVignette = Value(isVignette),
       hasNegativeStem = Value(hasNegativeStem),
       frequencyTag = Value(frequencyTag),
       stem = Value(stem),
       optionsJson = Value(optionsJson),
       correctIndex = Value(correctIndex),
       optionExplanationsJson = Value(optionExplanationsJson),
       trapNote = Value(trapNote),
       bridgeNote = Value(bridgeNote),
       reference = Value(reference),
       sortOrder = Value(sortOrder);
  static Insertable<McqQuestionRow> custom({
    Expression<String>? id,
    Expression<String>? session,
    Expression<String>? branch,
    Expression<String>? subtopic,
    Expression<int>? difficulty,
    Expression<bool>? isVignette,
    Expression<bool>? hasNegativeStem,
    Expression<String>? frequencyTag,
    Expression<String>? stem,
    Expression<String>? optionsJson,
    Expression<int>? correctIndex,
    Expression<String>? optionExplanationsJson,
    Expression<String>? trapNote,
    Expression<String>? bridgeNote,
    Expression<String>? reference,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (session != null) 'session': session,
      if (branch != null) 'branch': branch,
      if (subtopic != null) 'subtopic': subtopic,
      if (difficulty != null) 'difficulty': difficulty,
      if (isVignette != null) 'is_vignette': isVignette,
      if (hasNegativeStem != null) 'has_negative_stem': hasNegativeStem,
      if (frequencyTag != null) 'frequency_tag': frequencyTag,
      if (stem != null) 'stem': stem,
      if (optionsJson != null) 'options_json': optionsJson,
      if (correctIndex != null) 'correct_index': correctIndex,
      if (optionExplanationsJson != null)
        'option_explanations_json': optionExplanationsJson,
      if (trapNote != null) 'trap_note': trapNote,
      if (bridgeNote != null) 'bridge_note': bridgeNote,
      if (reference != null) 'reference': reference,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  McqQuestionsCompanion copyWith({
    Value<String>? id,
    Value<String>? session,
    Value<String>? branch,
    Value<String>? subtopic,
    Value<int>? difficulty,
    Value<bool>? isVignette,
    Value<bool>? hasNegativeStem,
    Value<String>? frequencyTag,
    Value<String>? stem,
    Value<String>? optionsJson,
    Value<int>? correctIndex,
    Value<String>? optionExplanationsJson,
    Value<String>? trapNote,
    Value<String>? bridgeNote,
    Value<String>? reference,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return McqQuestionsCompanion(
      id: id ?? this.id,
      session: session ?? this.session,
      branch: branch ?? this.branch,
      subtopic: subtopic ?? this.subtopic,
      difficulty: difficulty ?? this.difficulty,
      isVignette: isVignette ?? this.isVignette,
      hasNegativeStem: hasNegativeStem ?? this.hasNegativeStem,
      frequencyTag: frequencyTag ?? this.frequencyTag,
      stem: stem ?? this.stem,
      optionsJson: optionsJson ?? this.optionsJson,
      correctIndex: correctIndex ?? this.correctIndex,
      optionExplanationsJson:
          optionExplanationsJson ?? this.optionExplanationsJson,
      trapNote: trapNote ?? this.trapNote,
      bridgeNote: bridgeNote ?? this.bridgeNote,
      reference: reference ?? this.reference,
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
    if (session.present) {
      map['session'] = Variable<String>(session.value);
    }
    if (branch.present) {
      map['branch'] = Variable<String>(branch.value);
    }
    if (subtopic.present) {
      map['subtopic'] = Variable<String>(subtopic.value);
    }
    if (difficulty.present) {
      map['difficulty'] = Variable<int>(difficulty.value);
    }
    if (isVignette.present) {
      map['is_vignette'] = Variable<bool>(isVignette.value);
    }
    if (hasNegativeStem.present) {
      map['has_negative_stem'] = Variable<bool>(hasNegativeStem.value);
    }
    if (frequencyTag.present) {
      map['frequency_tag'] = Variable<String>(frequencyTag.value);
    }
    if (stem.present) {
      map['stem'] = Variable<String>(stem.value);
    }
    if (optionsJson.present) {
      map['options_json'] = Variable<String>(optionsJson.value);
    }
    if (correctIndex.present) {
      map['correct_index'] = Variable<int>(correctIndex.value);
    }
    if (optionExplanationsJson.present) {
      map['option_explanations_json'] = Variable<String>(
        optionExplanationsJson.value,
      );
    }
    if (trapNote.present) {
      map['trap_note'] = Variable<String>(trapNote.value);
    }
    if (bridgeNote.present) {
      map['bridge_note'] = Variable<String>(bridgeNote.value);
    }
    if (reference.present) {
      map['reference'] = Variable<String>(reference.value);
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
    return (StringBuffer('McqQuestionsCompanion(')
          ..write('id: $id, ')
          ..write('session: $session, ')
          ..write('branch: $branch, ')
          ..write('subtopic: $subtopic, ')
          ..write('difficulty: $difficulty, ')
          ..write('isVignette: $isVignette, ')
          ..write('hasNegativeStem: $hasNegativeStem, ')
          ..write('frequencyTag: $frequencyTag, ')
          ..write('stem: $stem, ')
          ..write('optionsJson: $optionsJson, ')
          ..write('correctIndex: $correctIndex, ')
          ..write('optionExplanationsJson: $optionExplanationsJson, ')
          ..write('trapNote: $trapNote, ')
          ..write('bridgeNote: $bridgeNote, ')
          ..write('reference: $reference, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FlashcardsTable extends Flashcards
    with TableInfo<$FlashcardsTable, FlashcardRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FlashcardsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionMeta = const VerificationMeta(
    'session',
  );
  @override
  late final GeneratedColumn<String> session = GeneratedColumn<String>(
    'session',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _branchMeta = const VerificationMeta('branch');
  @override
  late final GeneratedColumn<String> branch = GeneratedColumn<String>(
    'branch',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _frequencyTagMeta = const VerificationMeta(
    'frequencyTag',
  );
  @override
  late final GeneratedColumn<String> frequencyTag = GeneratedColumn<String>(
    'frequency_tag',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _frontMeta = const VerificationMeta('front');
  @override
  late final GeneratedColumn<String> front = GeneratedColumn<String>(
    'front',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _backMeta = const VerificationMeta('back');
  @override
  late final GeneratedColumn<String> back = GeneratedColumn<String>(
    'back',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _comparisonTipMeta = const VerificationMeta(
    'comparisonTip',
  );
  @override
  late final GeneratedColumn<String> comparisonTip = GeneratedColumn<String>(
    'comparison_tip',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _referenceMeta = const VerificationMeta(
    'reference',
  );
  @override
  late final GeneratedColumn<String> reference = GeneratedColumn<String>(
    'reference',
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
    session,
    branch,
    category,
    frequencyTag,
    front,
    back,
    comparisonTip,
    reference,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'flashcards';
  @override
  VerificationContext validateIntegrity(
    Insertable<FlashcardRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('session')) {
      context.handle(
        _sessionMeta,
        session.isAcceptableOrUnknown(data['session']!, _sessionMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionMeta);
    }
    if (data.containsKey('branch')) {
      context.handle(
        _branchMeta,
        branch.isAcceptableOrUnknown(data['branch']!, _branchMeta),
      );
    } else if (isInserting) {
      context.missing(_branchMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('frequency_tag')) {
      context.handle(
        _frequencyTagMeta,
        frequencyTag.isAcceptableOrUnknown(
          data['frequency_tag']!,
          _frequencyTagMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_frequencyTagMeta);
    }
    if (data.containsKey('front')) {
      context.handle(
        _frontMeta,
        front.isAcceptableOrUnknown(data['front']!, _frontMeta),
      );
    } else if (isInserting) {
      context.missing(_frontMeta);
    }
    if (data.containsKey('back')) {
      context.handle(
        _backMeta,
        back.isAcceptableOrUnknown(data['back']!, _backMeta),
      );
    } else if (isInserting) {
      context.missing(_backMeta);
    }
    if (data.containsKey('comparison_tip')) {
      context.handle(
        _comparisonTipMeta,
        comparisonTip.isAcceptableOrUnknown(
          data['comparison_tip']!,
          _comparisonTipMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_comparisonTipMeta);
    }
    if (data.containsKey('reference')) {
      context.handle(
        _referenceMeta,
        reference.isAcceptableOrUnknown(data['reference']!, _referenceMeta),
      );
    } else if (isInserting) {
      context.missing(_referenceMeta);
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
  FlashcardRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FlashcardRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      session: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session'],
      )!,
      branch: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}branch'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      frequencyTag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}frequency_tag'],
      )!,
      front: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}front'],
      )!,
      back: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}back'],
      )!,
      comparisonTip: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}comparison_tip'],
      )!,
      reference: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $FlashcardsTable createAlias(String alias) {
    return $FlashcardsTable(attachedDatabase, alias);
  }
}

class FlashcardRow extends DataClass implements Insertable<FlashcardRow> {
  final String id;
  final String session;
  final String branch;
  final String category;
  final String frequencyTag;
  final String front;
  final String back;
  final String comparisonTip;
  final String reference;
  final int sortOrder;
  const FlashcardRow({
    required this.id,
    required this.session,
    required this.branch,
    required this.category,
    required this.frequencyTag,
    required this.front,
    required this.back,
    required this.comparisonTip,
    required this.reference,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['session'] = Variable<String>(session);
    map['branch'] = Variable<String>(branch);
    map['category'] = Variable<String>(category);
    map['frequency_tag'] = Variable<String>(frequencyTag);
    map['front'] = Variable<String>(front);
    map['back'] = Variable<String>(back);
    map['comparison_tip'] = Variable<String>(comparisonTip);
    map['reference'] = Variable<String>(reference);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  FlashcardsCompanion toCompanion(bool nullToAbsent) {
    return FlashcardsCompanion(
      id: Value(id),
      session: Value(session),
      branch: Value(branch),
      category: Value(category),
      frequencyTag: Value(frequencyTag),
      front: Value(front),
      back: Value(back),
      comparisonTip: Value(comparisonTip),
      reference: Value(reference),
      sortOrder: Value(sortOrder),
    );
  }

  factory FlashcardRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FlashcardRow(
      id: serializer.fromJson<String>(json['id']),
      session: serializer.fromJson<String>(json['session']),
      branch: serializer.fromJson<String>(json['branch']),
      category: serializer.fromJson<String>(json['category']),
      frequencyTag: serializer.fromJson<String>(json['frequencyTag']),
      front: serializer.fromJson<String>(json['front']),
      back: serializer.fromJson<String>(json['back']),
      comparisonTip: serializer.fromJson<String>(json['comparisonTip']),
      reference: serializer.fromJson<String>(json['reference']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'session': serializer.toJson<String>(session),
      'branch': serializer.toJson<String>(branch),
      'category': serializer.toJson<String>(category),
      'frequencyTag': serializer.toJson<String>(frequencyTag),
      'front': serializer.toJson<String>(front),
      'back': serializer.toJson<String>(back),
      'comparisonTip': serializer.toJson<String>(comparisonTip),
      'reference': serializer.toJson<String>(reference),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  FlashcardRow copyWith({
    String? id,
    String? session,
    String? branch,
    String? category,
    String? frequencyTag,
    String? front,
    String? back,
    String? comparisonTip,
    String? reference,
    int? sortOrder,
  }) => FlashcardRow(
    id: id ?? this.id,
    session: session ?? this.session,
    branch: branch ?? this.branch,
    category: category ?? this.category,
    frequencyTag: frequencyTag ?? this.frequencyTag,
    front: front ?? this.front,
    back: back ?? this.back,
    comparisonTip: comparisonTip ?? this.comparisonTip,
    reference: reference ?? this.reference,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  FlashcardRow copyWithCompanion(FlashcardsCompanion data) {
    return FlashcardRow(
      id: data.id.present ? data.id.value : this.id,
      session: data.session.present ? data.session.value : this.session,
      branch: data.branch.present ? data.branch.value : this.branch,
      category: data.category.present ? data.category.value : this.category,
      frequencyTag: data.frequencyTag.present
          ? data.frequencyTag.value
          : this.frequencyTag,
      front: data.front.present ? data.front.value : this.front,
      back: data.back.present ? data.back.value : this.back,
      comparisonTip: data.comparisonTip.present
          ? data.comparisonTip.value
          : this.comparisonTip,
      reference: data.reference.present ? data.reference.value : this.reference,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FlashcardRow(')
          ..write('id: $id, ')
          ..write('session: $session, ')
          ..write('branch: $branch, ')
          ..write('category: $category, ')
          ..write('frequencyTag: $frequencyTag, ')
          ..write('front: $front, ')
          ..write('back: $back, ')
          ..write('comparisonTip: $comparisonTip, ')
          ..write('reference: $reference, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    session,
    branch,
    category,
    frequencyTag,
    front,
    back,
    comparisonTip,
    reference,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FlashcardRow &&
          other.id == this.id &&
          other.session == this.session &&
          other.branch == this.branch &&
          other.category == this.category &&
          other.frequencyTag == this.frequencyTag &&
          other.front == this.front &&
          other.back == this.back &&
          other.comparisonTip == this.comparisonTip &&
          other.reference == this.reference &&
          other.sortOrder == this.sortOrder);
}

class FlashcardsCompanion extends UpdateCompanion<FlashcardRow> {
  final Value<String> id;
  final Value<String> session;
  final Value<String> branch;
  final Value<String> category;
  final Value<String> frequencyTag;
  final Value<String> front;
  final Value<String> back;
  final Value<String> comparisonTip;
  final Value<String> reference;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const FlashcardsCompanion({
    this.id = const Value.absent(),
    this.session = const Value.absent(),
    this.branch = const Value.absent(),
    this.category = const Value.absent(),
    this.frequencyTag = const Value.absent(),
    this.front = const Value.absent(),
    this.back = const Value.absent(),
    this.comparisonTip = const Value.absent(),
    this.reference = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FlashcardsCompanion.insert({
    required String id,
    required String session,
    required String branch,
    required String category,
    required String frequencyTag,
    required String front,
    required String back,
    required String comparisonTip,
    required String reference,
    required int sortOrder,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       session = Value(session),
       branch = Value(branch),
       category = Value(category),
       frequencyTag = Value(frequencyTag),
       front = Value(front),
       back = Value(back),
       comparisonTip = Value(comparisonTip),
       reference = Value(reference),
       sortOrder = Value(sortOrder);
  static Insertable<FlashcardRow> custom({
    Expression<String>? id,
    Expression<String>? session,
    Expression<String>? branch,
    Expression<String>? category,
    Expression<String>? frequencyTag,
    Expression<String>? front,
    Expression<String>? back,
    Expression<String>? comparisonTip,
    Expression<String>? reference,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (session != null) 'session': session,
      if (branch != null) 'branch': branch,
      if (category != null) 'category': category,
      if (frequencyTag != null) 'frequency_tag': frequencyTag,
      if (front != null) 'front': front,
      if (back != null) 'back': back,
      if (comparisonTip != null) 'comparison_tip': comparisonTip,
      if (reference != null) 'reference': reference,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FlashcardsCompanion copyWith({
    Value<String>? id,
    Value<String>? session,
    Value<String>? branch,
    Value<String>? category,
    Value<String>? frequencyTag,
    Value<String>? front,
    Value<String>? back,
    Value<String>? comparisonTip,
    Value<String>? reference,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return FlashcardsCompanion(
      id: id ?? this.id,
      session: session ?? this.session,
      branch: branch ?? this.branch,
      category: category ?? this.category,
      frequencyTag: frequencyTag ?? this.frequencyTag,
      front: front ?? this.front,
      back: back ?? this.back,
      comparisonTip: comparisonTip ?? this.comparisonTip,
      reference: reference ?? this.reference,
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
    if (session.present) {
      map['session'] = Variable<String>(session.value);
    }
    if (branch.present) {
      map['branch'] = Variable<String>(branch.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (frequencyTag.present) {
      map['frequency_tag'] = Variable<String>(frequencyTag.value);
    }
    if (front.present) {
      map['front'] = Variable<String>(front.value);
    }
    if (back.present) {
      map['back'] = Variable<String>(back.value);
    }
    if (comparisonTip.present) {
      map['comparison_tip'] = Variable<String>(comparisonTip.value);
    }
    if (reference.present) {
      map['reference'] = Variable<String>(reference.value);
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
    return (StringBuffer('FlashcardsCompanion(')
          ..write('id: $id, ')
          ..write('session: $session, ')
          ..write('branch: $branch, ')
          ..write('category: $category, ')
          ..write('frequencyTag: $frequencyTag, ')
          ..write('front: $front, ')
          ..write('back: $back, ')
          ..write('comparisonTip: $comparisonTip, ')
          ..write('reference: $reference, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TrueFalseItemsTable extends TrueFalseItems
    with TableInfo<$TrueFalseItemsTable, TrueFalseItemRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TrueFalseItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionMeta = const VerificationMeta(
    'session',
  );
  @override
  late final GeneratedColumn<String> session = GeneratedColumn<String>(
    'session',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _branchMeta = const VerificationMeta('branch');
  @override
  late final GeneratedColumn<String> branch = GeneratedColumn<String>(
    'branch',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _subtopicMeta = const VerificationMeta(
    'subtopic',
  );
  @override
  late final GeneratedColumn<String> subtopic = GeneratedColumn<String>(
    'subtopic',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statementMeta = const VerificationMeta(
    'statement',
  );
  @override
  late final GeneratedColumn<String> statement = GeneratedColumn<String>(
    'statement',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isTrueMeta = const VerificationMeta('isTrue');
  @override
  late final GeneratedColumn<bool> isTrue = GeneratedColumn<bool>(
    'is_true',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_true" IN (0, 1))',
    ),
  );
  static const VerificationMeta _explanationMeta = const VerificationMeta(
    'explanation',
  );
  @override
  late final GeneratedColumn<String> explanation = GeneratedColumn<String>(
    'explanation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _referenceMeta = const VerificationMeta(
    'reference',
  );
  @override
  late final GeneratedColumn<String> reference = GeneratedColumn<String>(
    'reference',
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
    session,
    branch,
    subtopic,
    statement,
    isTrue,
    explanation,
    reference,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'true_false_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<TrueFalseItemRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('session')) {
      context.handle(
        _sessionMeta,
        session.isAcceptableOrUnknown(data['session']!, _sessionMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionMeta);
    }
    if (data.containsKey('branch')) {
      context.handle(
        _branchMeta,
        branch.isAcceptableOrUnknown(data['branch']!, _branchMeta),
      );
    } else if (isInserting) {
      context.missing(_branchMeta);
    }
    if (data.containsKey('subtopic')) {
      context.handle(
        _subtopicMeta,
        subtopic.isAcceptableOrUnknown(data['subtopic']!, _subtopicMeta),
      );
    }
    if (data.containsKey('statement')) {
      context.handle(
        _statementMeta,
        statement.isAcceptableOrUnknown(data['statement']!, _statementMeta),
      );
    } else if (isInserting) {
      context.missing(_statementMeta);
    }
    if (data.containsKey('is_true')) {
      context.handle(
        _isTrueMeta,
        isTrue.isAcceptableOrUnknown(data['is_true']!, _isTrueMeta),
      );
    } else if (isInserting) {
      context.missing(_isTrueMeta);
    }
    if (data.containsKey('explanation')) {
      context.handle(
        _explanationMeta,
        explanation.isAcceptableOrUnknown(
          data['explanation']!,
          _explanationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_explanationMeta);
    }
    if (data.containsKey('reference')) {
      context.handle(
        _referenceMeta,
        reference.isAcceptableOrUnknown(data['reference']!, _referenceMeta),
      );
    } else if (isInserting) {
      context.missing(_referenceMeta);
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
  TrueFalseItemRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TrueFalseItemRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      session: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session'],
      )!,
      branch: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}branch'],
      )!,
      subtopic: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subtopic'],
      ),
      statement: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}statement'],
      )!,
      isTrue: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_true'],
      )!,
      explanation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}explanation'],
      )!,
      reference: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $TrueFalseItemsTable createAlias(String alias) {
    return $TrueFalseItemsTable(attachedDatabase, alias);
  }
}

class TrueFalseItemRow extends DataClass
    implements Insertable<TrueFalseItemRow> {
  final String id;
  final String session;
  final String branch;
  final String? subtopic;
  final String statement;
  final bool isTrue;
  final String explanation;
  final String reference;
  final int sortOrder;
  const TrueFalseItemRow({
    required this.id,
    required this.session,
    required this.branch,
    this.subtopic,
    required this.statement,
    required this.isTrue,
    required this.explanation,
    required this.reference,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['session'] = Variable<String>(session);
    map['branch'] = Variable<String>(branch);
    if (!nullToAbsent || subtopic != null) {
      map['subtopic'] = Variable<String>(subtopic);
    }
    map['statement'] = Variable<String>(statement);
    map['is_true'] = Variable<bool>(isTrue);
    map['explanation'] = Variable<String>(explanation);
    map['reference'] = Variable<String>(reference);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  TrueFalseItemsCompanion toCompanion(bool nullToAbsent) {
    return TrueFalseItemsCompanion(
      id: Value(id),
      session: Value(session),
      branch: Value(branch),
      subtopic: subtopic == null && nullToAbsent
          ? const Value.absent()
          : Value(subtopic),
      statement: Value(statement),
      isTrue: Value(isTrue),
      explanation: Value(explanation),
      reference: Value(reference),
      sortOrder: Value(sortOrder),
    );
  }

  factory TrueFalseItemRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TrueFalseItemRow(
      id: serializer.fromJson<String>(json['id']),
      session: serializer.fromJson<String>(json['session']),
      branch: serializer.fromJson<String>(json['branch']),
      subtopic: serializer.fromJson<String?>(json['subtopic']),
      statement: serializer.fromJson<String>(json['statement']),
      isTrue: serializer.fromJson<bool>(json['isTrue']),
      explanation: serializer.fromJson<String>(json['explanation']),
      reference: serializer.fromJson<String>(json['reference']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'session': serializer.toJson<String>(session),
      'branch': serializer.toJson<String>(branch),
      'subtopic': serializer.toJson<String?>(subtopic),
      'statement': serializer.toJson<String>(statement),
      'isTrue': serializer.toJson<bool>(isTrue),
      'explanation': serializer.toJson<String>(explanation),
      'reference': serializer.toJson<String>(reference),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  TrueFalseItemRow copyWith({
    String? id,
    String? session,
    String? branch,
    Value<String?> subtopic = const Value.absent(),
    String? statement,
    bool? isTrue,
    String? explanation,
    String? reference,
    int? sortOrder,
  }) => TrueFalseItemRow(
    id: id ?? this.id,
    session: session ?? this.session,
    branch: branch ?? this.branch,
    subtopic: subtopic.present ? subtopic.value : this.subtopic,
    statement: statement ?? this.statement,
    isTrue: isTrue ?? this.isTrue,
    explanation: explanation ?? this.explanation,
    reference: reference ?? this.reference,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  TrueFalseItemRow copyWithCompanion(TrueFalseItemsCompanion data) {
    return TrueFalseItemRow(
      id: data.id.present ? data.id.value : this.id,
      session: data.session.present ? data.session.value : this.session,
      branch: data.branch.present ? data.branch.value : this.branch,
      subtopic: data.subtopic.present ? data.subtopic.value : this.subtopic,
      statement: data.statement.present ? data.statement.value : this.statement,
      isTrue: data.isTrue.present ? data.isTrue.value : this.isTrue,
      explanation: data.explanation.present
          ? data.explanation.value
          : this.explanation,
      reference: data.reference.present ? data.reference.value : this.reference,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TrueFalseItemRow(')
          ..write('id: $id, ')
          ..write('session: $session, ')
          ..write('branch: $branch, ')
          ..write('subtopic: $subtopic, ')
          ..write('statement: $statement, ')
          ..write('isTrue: $isTrue, ')
          ..write('explanation: $explanation, ')
          ..write('reference: $reference, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    session,
    branch,
    subtopic,
    statement,
    isTrue,
    explanation,
    reference,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrueFalseItemRow &&
          other.id == this.id &&
          other.session == this.session &&
          other.branch == this.branch &&
          other.subtopic == this.subtopic &&
          other.statement == this.statement &&
          other.isTrue == this.isTrue &&
          other.explanation == this.explanation &&
          other.reference == this.reference &&
          other.sortOrder == this.sortOrder);
}

class TrueFalseItemsCompanion extends UpdateCompanion<TrueFalseItemRow> {
  final Value<String> id;
  final Value<String> session;
  final Value<String> branch;
  final Value<String?> subtopic;
  final Value<String> statement;
  final Value<bool> isTrue;
  final Value<String> explanation;
  final Value<String> reference;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const TrueFalseItemsCompanion({
    this.id = const Value.absent(),
    this.session = const Value.absent(),
    this.branch = const Value.absent(),
    this.subtopic = const Value.absent(),
    this.statement = const Value.absent(),
    this.isTrue = const Value.absent(),
    this.explanation = const Value.absent(),
    this.reference = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TrueFalseItemsCompanion.insert({
    required String id,
    required String session,
    required String branch,
    this.subtopic = const Value.absent(),
    required String statement,
    required bool isTrue,
    required String explanation,
    required String reference,
    required int sortOrder,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       session = Value(session),
       branch = Value(branch),
       statement = Value(statement),
       isTrue = Value(isTrue),
       explanation = Value(explanation),
       reference = Value(reference),
       sortOrder = Value(sortOrder);
  static Insertable<TrueFalseItemRow> custom({
    Expression<String>? id,
    Expression<String>? session,
    Expression<String>? branch,
    Expression<String>? subtopic,
    Expression<String>? statement,
    Expression<bool>? isTrue,
    Expression<String>? explanation,
    Expression<String>? reference,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (session != null) 'session': session,
      if (branch != null) 'branch': branch,
      if (subtopic != null) 'subtopic': subtopic,
      if (statement != null) 'statement': statement,
      if (isTrue != null) 'is_true': isTrue,
      if (explanation != null) 'explanation': explanation,
      if (reference != null) 'reference': reference,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TrueFalseItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? session,
    Value<String>? branch,
    Value<String?>? subtopic,
    Value<String>? statement,
    Value<bool>? isTrue,
    Value<String>? explanation,
    Value<String>? reference,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return TrueFalseItemsCompanion(
      id: id ?? this.id,
      session: session ?? this.session,
      branch: branch ?? this.branch,
      subtopic: subtopic ?? this.subtopic,
      statement: statement ?? this.statement,
      isTrue: isTrue ?? this.isTrue,
      explanation: explanation ?? this.explanation,
      reference: reference ?? this.reference,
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
    if (session.present) {
      map['session'] = Variable<String>(session.value);
    }
    if (branch.present) {
      map['branch'] = Variable<String>(branch.value);
    }
    if (subtopic.present) {
      map['subtopic'] = Variable<String>(subtopic.value);
    }
    if (statement.present) {
      map['statement'] = Variable<String>(statement.value);
    }
    if (isTrue.present) {
      map['is_true'] = Variable<bool>(isTrue.value);
    }
    if (explanation.present) {
      map['explanation'] = Variable<String>(explanation.value);
    }
    if (reference.present) {
      map['reference'] = Variable<String>(reference.value);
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
    return (StringBuffer('TrueFalseItemsCompanion(')
          ..write('id: $id, ')
          ..write('session: $session, ')
          ..write('branch: $branch, ')
          ..write('subtopic: $subtopic, ')
          ..write('statement: $statement, ')
          ..write('isTrue: $isTrue, ')
          ..write('explanation: $explanation, ')
          ..write('reference: $reference, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StudyNotesTable extends StudyNotes
    with TableInfo<$StudyNotesTable, StudyNoteRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StudyNotesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionMeta = const VerificationMeta(
    'session',
  );
  @override
  late final GeneratedColumn<String> session = GeneratedColumn<String>(
    'session',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _branchMeta = const VerificationMeta('branch');
  @override
  late final GeneratedColumn<String> branch = GeneratedColumn<String>(
    'branch',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _subtopicMeta = const VerificationMeta(
    'subtopic',
  );
  @override
  late final GeneratedColumn<String> subtopic = GeneratedColumn<String>(
    'subtopic',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _readingMinutesMeta = const VerificationMeta(
    'readingMinutes',
  );
  @override
  late final GeneratedColumn<int> readingMinutes = GeneratedColumn<int>(
    'reading_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _frequencyTagMeta = const VerificationMeta(
    'frequencyTag',
  );
  @override
  late final GeneratedColumn<String> frequencyTag = GeneratedColumn<String>(
    'frequency_tag',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _summaryLeadMeta = const VerificationMeta(
    'summaryLead',
  );
  @override
  late final GeneratedColumn<String> summaryLead = GeneratedColumn<String>(
    'summary_lead',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _keyPointsJsonMeta = const VerificationMeta(
    'keyPointsJson',
  );
  @override
  late final GeneratedColumn<String> keyPointsJson = GeneratedColumn<String>(
    'key_points_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _confusionsJsonMeta = const VerificationMeta(
    'confusionsJson',
  );
  @override
  late final GeneratedColumn<String> confusionsJson = GeneratedColumn<String>(
    'confusions_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _trapNoteMeta = const VerificationMeta(
    'trapNote',
  );
  @override
  late final GeneratedColumn<String> trapNote = GeneratedColumn<String>(
    'trap_note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bridgeNoteMeta = const VerificationMeta(
    'bridgeNote',
  );
  @override
  late final GeneratedColumn<String> bridgeNote = GeneratedColumn<String>(
    'bridge_note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _referenceMeta = const VerificationMeta(
    'reference',
  );
  @override
  late final GeneratedColumn<String> reference = GeneratedColumn<String>(
    'reference',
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
    session,
    branch,
    subtopic,
    title,
    readingMinutes,
    frequencyTag,
    summaryLead,
    keyPointsJson,
    confusionsJson,
    trapNote,
    bridgeNote,
    reference,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'study_notes';
  @override
  VerificationContext validateIntegrity(
    Insertable<StudyNoteRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('session')) {
      context.handle(
        _sessionMeta,
        session.isAcceptableOrUnknown(data['session']!, _sessionMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionMeta);
    }
    if (data.containsKey('branch')) {
      context.handle(
        _branchMeta,
        branch.isAcceptableOrUnknown(data['branch']!, _branchMeta),
      );
    } else if (isInserting) {
      context.missing(_branchMeta);
    }
    if (data.containsKey('subtopic')) {
      context.handle(
        _subtopicMeta,
        subtopic.isAcceptableOrUnknown(data['subtopic']!, _subtopicMeta),
      );
    } else if (isInserting) {
      context.missing(_subtopicMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('reading_minutes')) {
      context.handle(
        _readingMinutesMeta,
        readingMinutes.isAcceptableOrUnknown(
          data['reading_minutes']!,
          _readingMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_readingMinutesMeta);
    }
    if (data.containsKey('frequency_tag')) {
      context.handle(
        _frequencyTagMeta,
        frequencyTag.isAcceptableOrUnknown(
          data['frequency_tag']!,
          _frequencyTagMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_frequencyTagMeta);
    }
    if (data.containsKey('summary_lead')) {
      context.handle(
        _summaryLeadMeta,
        summaryLead.isAcceptableOrUnknown(
          data['summary_lead']!,
          _summaryLeadMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_summaryLeadMeta);
    }
    if (data.containsKey('key_points_json')) {
      context.handle(
        _keyPointsJsonMeta,
        keyPointsJson.isAcceptableOrUnknown(
          data['key_points_json']!,
          _keyPointsJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_keyPointsJsonMeta);
    }
    if (data.containsKey('confusions_json')) {
      context.handle(
        _confusionsJsonMeta,
        confusionsJson.isAcceptableOrUnknown(
          data['confusions_json']!,
          _confusionsJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_confusionsJsonMeta);
    }
    if (data.containsKey('trap_note')) {
      context.handle(
        _trapNoteMeta,
        trapNote.isAcceptableOrUnknown(data['trap_note']!, _trapNoteMeta),
      );
    } else if (isInserting) {
      context.missing(_trapNoteMeta);
    }
    if (data.containsKey('bridge_note')) {
      context.handle(
        _bridgeNoteMeta,
        bridgeNote.isAcceptableOrUnknown(data['bridge_note']!, _bridgeNoteMeta),
      );
    } else if (isInserting) {
      context.missing(_bridgeNoteMeta);
    }
    if (data.containsKey('reference')) {
      context.handle(
        _referenceMeta,
        reference.isAcceptableOrUnknown(data['reference']!, _referenceMeta),
      );
    } else if (isInserting) {
      context.missing(_referenceMeta);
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
  StudyNoteRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StudyNoteRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      session: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session'],
      )!,
      branch: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}branch'],
      )!,
      subtopic: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subtopic'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      readingMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reading_minutes'],
      )!,
      frequencyTag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}frequency_tag'],
      )!,
      summaryLead: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}summary_lead'],
      )!,
      keyPointsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key_points_json'],
      )!,
      confusionsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}confusions_json'],
      )!,
      trapNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trap_note'],
      )!,
      bridgeNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bridge_note'],
      )!,
      reference: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $StudyNotesTable createAlias(String alias) {
    return $StudyNotesTable(attachedDatabase, alias);
  }
}

class StudyNoteRow extends DataClass implements Insertable<StudyNoteRow> {
  final String id;
  final String session;
  final String branch;
  final String subtopic;
  final String title;
  final int readingMinutes;
  final String frequencyTag;
  final String summaryLead;
  final String keyPointsJson;
  final String confusionsJson;
  final String trapNote;
  final String bridgeNote;
  final String reference;
  final int sortOrder;
  const StudyNoteRow({
    required this.id,
    required this.session,
    required this.branch,
    required this.subtopic,
    required this.title,
    required this.readingMinutes,
    required this.frequencyTag,
    required this.summaryLead,
    required this.keyPointsJson,
    required this.confusionsJson,
    required this.trapNote,
    required this.bridgeNote,
    required this.reference,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['session'] = Variable<String>(session);
    map['branch'] = Variable<String>(branch);
    map['subtopic'] = Variable<String>(subtopic);
    map['title'] = Variable<String>(title);
    map['reading_minutes'] = Variable<int>(readingMinutes);
    map['frequency_tag'] = Variable<String>(frequencyTag);
    map['summary_lead'] = Variable<String>(summaryLead);
    map['key_points_json'] = Variable<String>(keyPointsJson);
    map['confusions_json'] = Variable<String>(confusionsJson);
    map['trap_note'] = Variable<String>(trapNote);
    map['bridge_note'] = Variable<String>(bridgeNote);
    map['reference'] = Variable<String>(reference);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  StudyNotesCompanion toCompanion(bool nullToAbsent) {
    return StudyNotesCompanion(
      id: Value(id),
      session: Value(session),
      branch: Value(branch),
      subtopic: Value(subtopic),
      title: Value(title),
      readingMinutes: Value(readingMinutes),
      frequencyTag: Value(frequencyTag),
      summaryLead: Value(summaryLead),
      keyPointsJson: Value(keyPointsJson),
      confusionsJson: Value(confusionsJson),
      trapNote: Value(trapNote),
      bridgeNote: Value(bridgeNote),
      reference: Value(reference),
      sortOrder: Value(sortOrder),
    );
  }

  factory StudyNoteRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StudyNoteRow(
      id: serializer.fromJson<String>(json['id']),
      session: serializer.fromJson<String>(json['session']),
      branch: serializer.fromJson<String>(json['branch']),
      subtopic: serializer.fromJson<String>(json['subtopic']),
      title: serializer.fromJson<String>(json['title']),
      readingMinutes: serializer.fromJson<int>(json['readingMinutes']),
      frequencyTag: serializer.fromJson<String>(json['frequencyTag']),
      summaryLead: serializer.fromJson<String>(json['summaryLead']),
      keyPointsJson: serializer.fromJson<String>(json['keyPointsJson']),
      confusionsJson: serializer.fromJson<String>(json['confusionsJson']),
      trapNote: serializer.fromJson<String>(json['trapNote']),
      bridgeNote: serializer.fromJson<String>(json['bridgeNote']),
      reference: serializer.fromJson<String>(json['reference']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'session': serializer.toJson<String>(session),
      'branch': serializer.toJson<String>(branch),
      'subtopic': serializer.toJson<String>(subtopic),
      'title': serializer.toJson<String>(title),
      'readingMinutes': serializer.toJson<int>(readingMinutes),
      'frequencyTag': serializer.toJson<String>(frequencyTag),
      'summaryLead': serializer.toJson<String>(summaryLead),
      'keyPointsJson': serializer.toJson<String>(keyPointsJson),
      'confusionsJson': serializer.toJson<String>(confusionsJson),
      'trapNote': serializer.toJson<String>(trapNote),
      'bridgeNote': serializer.toJson<String>(bridgeNote),
      'reference': serializer.toJson<String>(reference),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  StudyNoteRow copyWith({
    String? id,
    String? session,
    String? branch,
    String? subtopic,
    String? title,
    int? readingMinutes,
    String? frequencyTag,
    String? summaryLead,
    String? keyPointsJson,
    String? confusionsJson,
    String? trapNote,
    String? bridgeNote,
    String? reference,
    int? sortOrder,
  }) => StudyNoteRow(
    id: id ?? this.id,
    session: session ?? this.session,
    branch: branch ?? this.branch,
    subtopic: subtopic ?? this.subtopic,
    title: title ?? this.title,
    readingMinutes: readingMinutes ?? this.readingMinutes,
    frequencyTag: frequencyTag ?? this.frequencyTag,
    summaryLead: summaryLead ?? this.summaryLead,
    keyPointsJson: keyPointsJson ?? this.keyPointsJson,
    confusionsJson: confusionsJson ?? this.confusionsJson,
    trapNote: trapNote ?? this.trapNote,
    bridgeNote: bridgeNote ?? this.bridgeNote,
    reference: reference ?? this.reference,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  StudyNoteRow copyWithCompanion(StudyNotesCompanion data) {
    return StudyNoteRow(
      id: data.id.present ? data.id.value : this.id,
      session: data.session.present ? data.session.value : this.session,
      branch: data.branch.present ? data.branch.value : this.branch,
      subtopic: data.subtopic.present ? data.subtopic.value : this.subtopic,
      title: data.title.present ? data.title.value : this.title,
      readingMinutes: data.readingMinutes.present
          ? data.readingMinutes.value
          : this.readingMinutes,
      frequencyTag: data.frequencyTag.present
          ? data.frequencyTag.value
          : this.frequencyTag,
      summaryLead: data.summaryLead.present
          ? data.summaryLead.value
          : this.summaryLead,
      keyPointsJson: data.keyPointsJson.present
          ? data.keyPointsJson.value
          : this.keyPointsJson,
      confusionsJson: data.confusionsJson.present
          ? data.confusionsJson.value
          : this.confusionsJson,
      trapNote: data.trapNote.present ? data.trapNote.value : this.trapNote,
      bridgeNote: data.bridgeNote.present
          ? data.bridgeNote.value
          : this.bridgeNote,
      reference: data.reference.present ? data.reference.value : this.reference,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StudyNoteRow(')
          ..write('id: $id, ')
          ..write('session: $session, ')
          ..write('branch: $branch, ')
          ..write('subtopic: $subtopic, ')
          ..write('title: $title, ')
          ..write('readingMinutes: $readingMinutes, ')
          ..write('frequencyTag: $frequencyTag, ')
          ..write('summaryLead: $summaryLead, ')
          ..write('keyPointsJson: $keyPointsJson, ')
          ..write('confusionsJson: $confusionsJson, ')
          ..write('trapNote: $trapNote, ')
          ..write('bridgeNote: $bridgeNote, ')
          ..write('reference: $reference, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    session,
    branch,
    subtopic,
    title,
    readingMinutes,
    frequencyTag,
    summaryLead,
    keyPointsJson,
    confusionsJson,
    trapNote,
    bridgeNote,
    reference,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StudyNoteRow &&
          other.id == this.id &&
          other.session == this.session &&
          other.branch == this.branch &&
          other.subtopic == this.subtopic &&
          other.title == this.title &&
          other.readingMinutes == this.readingMinutes &&
          other.frequencyTag == this.frequencyTag &&
          other.summaryLead == this.summaryLead &&
          other.keyPointsJson == this.keyPointsJson &&
          other.confusionsJson == this.confusionsJson &&
          other.trapNote == this.trapNote &&
          other.bridgeNote == this.bridgeNote &&
          other.reference == this.reference &&
          other.sortOrder == this.sortOrder);
}

class StudyNotesCompanion extends UpdateCompanion<StudyNoteRow> {
  final Value<String> id;
  final Value<String> session;
  final Value<String> branch;
  final Value<String> subtopic;
  final Value<String> title;
  final Value<int> readingMinutes;
  final Value<String> frequencyTag;
  final Value<String> summaryLead;
  final Value<String> keyPointsJson;
  final Value<String> confusionsJson;
  final Value<String> trapNote;
  final Value<String> bridgeNote;
  final Value<String> reference;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const StudyNotesCompanion({
    this.id = const Value.absent(),
    this.session = const Value.absent(),
    this.branch = const Value.absent(),
    this.subtopic = const Value.absent(),
    this.title = const Value.absent(),
    this.readingMinutes = const Value.absent(),
    this.frequencyTag = const Value.absent(),
    this.summaryLead = const Value.absent(),
    this.keyPointsJson = const Value.absent(),
    this.confusionsJson = const Value.absent(),
    this.trapNote = const Value.absent(),
    this.bridgeNote = const Value.absent(),
    this.reference = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StudyNotesCompanion.insert({
    required String id,
    required String session,
    required String branch,
    required String subtopic,
    required String title,
    required int readingMinutes,
    required String frequencyTag,
    required String summaryLead,
    required String keyPointsJson,
    required String confusionsJson,
    required String trapNote,
    required String bridgeNote,
    required String reference,
    required int sortOrder,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       session = Value(session),
       branch = Value(branch),
       subtopic = Value(subtopic),
       title = Value(title),
       readingMinutes = Value(readingMinutes),
       frequencyTag = Value(frequencyTag),
       summaryLead = Value(summaryLead),
       keyPointsJson = Value(keyPointsJson),
       confusionsJson = Value(confusionsJson),
       trapNote = Value(trapNote),
       bridgeNote = Value(bridgeNote),
       reference = Value(reference),
       sortOrder = Value(sortOrder);
  static Insertable<StudyNoteRow> custom({
    Expression<String>? id,
    Expression<String>? session,
    Expression<String>? branch,
    Expression<String>? subtopic,
    Expression<String>? title,
    Expression<int>? readingMinutes,
    Expression<String>? frequencyTag,
    Expression<String>? summaryLead,
    Expression<String>? keyPointsJson,
    Expression<String>? confusionsJson,
    Expression<String>? trapNote,
    Expression<String>? bridgeNote,
    Expression<String>? reference,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (session != null) 'session': session,
      if (branch != null) 'branch': branch,
      if (subtopic != null) 'subtopic': subtopic,
      if (title != null) 'title': title,
      if (readingMinutes != null) 'reading_minutes': readingMinutes,
      if (frequencyTag != null) 'frequency_tag': frequencyTag,
      if (summaryLead != null) 'summary_lead': summaryLead,
      if (keyPointsJson != null) 'key_points_json': keyPointsJson,
      if (confusionsJson != null) 'confusions_json': confusionsJson,
      if (trapNote != null) 'trap_note': trapNote,
      if (bridgeNote != null) 'bridge_note': bridgeNote,
      if (reference != null) 'reference': reference,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StudyNotesCompanion copyWith({
    Value<String>? id,
    Value<String>? session,
    Value<String>? branch,
    Value<String>? subtopic,
    Value<String>? title,
    Value<int>? readingMinutes,
    Value<String>? frequencyTag,
    Value<String>? summaryLead,
    Value<String>? keyPointsJson,
    Value<String>? confusionsJson,
    Value<String>? trapNote,
    Value<String>? bridgeNote,
    Value<String>? reference,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return StudyNotesCompanion(
      id: id ?? this.id,
      session: session ?? this.session,
      branch: branch ?? this.branch,
      subtopic: subtopic ?? this.subtopic,
      title: title ?? this.title,
      readingMinutes: readingMinutes ?? this.readingMinutes,
      frequencyTag: frequencyTag ?? this.frequencyTag,
      summaryLead: summaryLead ?? this.summaryLead,
      keyPointsJson: keyPointsJson ?? this.keyPointsJson,
      confusionsJson: confusionsJson ?? this.confusionsJson,
      trapNote: trapNote ?? this.trapNote,
      bridgeNote: bridgeNote ?? this.bridgeNote,
      reference: reference ?? this.reference,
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
    if (session.present) {
      map['session'] = Variable<String>(session.value);
    }
    if (branch.present) {
      map['branch'] = Variable<String>(branch.value);
    }
    if (subtopic.present) {
      map['subtopic'] = Variable<String>(subtopic.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (readingMinutes.present) {
      map['reading_minutes'] = Variable<int>(readingMinutes.value);
    }
    if (frequencyTag.present) {
      map['frequency_tag'] = Variable<String>(frequencyTag.value);
    }
    if (summaryLead.present) {
      map['summary_lead'] = Variable<String>(summaryLead.value);
    }
    if (keyPointsJson.present) {
      map['key_points_json'] = Variable<String>(keyPointsJson.value);
    }
    if (confusionsJson.present) {
      map['confusions_json'] = Variable<String>(confusionsJson.value);
    }
    if (trapNote.present) {
      map['trap_note'] = Variable<String>(trapNote.value);
    }
    if (bridgeNote.present) {
      map['bridge_note'] = Variable<String>(bridgeNote.value);
    }
    if (reference.present) {
      map['reference'] = Variable<String>(reference.value);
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
    return (StringBuffer('StudyNotesCompanion(')
          ..write('id: $id, ')
          ..write('session: $session, ')
          ..write('branch: $branch, ')
          ..write('subtopic: $subtopic, ')
          ..write('title: $title, ')
          ..write('readingMinutes: $readingMinutes, ')
          ..write('frequencyTag: $frequencyTag, ')
          ..write('summaryLead: $summaryLead, ')
          ..write('keyPointsJson: $keyPointsJson, ')
          ..write('confusionsJson: $confusionsJson, ')
          ..write('trapNote: $trapNote, ')
          ..write('bridgeNote: $bridgeNote, ')
          ..write('reference: $reference, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $McqAttemptsTable extends McqAttempts
    with TableInfo<$McqAttemptsTable, McqAttemptRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $McqAttemptsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _questionIdMeta = const VerificationMeta(
    'questionId',
  );
  @override
  late final GeneratedColumn<String> questionId = GeneratedColumn<String>(
    'question_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _selectedIndexMeta = const VerificationMeta(
    'selectedIndex',
  );
  @override
  late final GeneratedColumn<int> selectedIndex = GeneratedColumn<int>(
    'selected_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isCorrectMeta = const VerificationMeta(
    'isCorrect',
  );
  @override
  late final GeneratedColumn<bool> isCorrect = GeneratedColumn<bool>(
    'is_correct',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_correct" IN (0, 1))',
    ),
  );
  static const VerificationMeta _eliminatedCountMeta = const VerificationMeta(
    'eliminatedCount',
  );
  @override
  late final GeneratedColumn<int> eliminatedCount = GeneratedColumn<int>(
    'eliminated_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _secondsSpentMeta = const VerificationMeta(
    'secondsSpent',
  );
  @override
  late final GeneratedColumn<int> secondsSpent = GeneratedColumn<int>(
    'seconds_spent',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _autopsyTypeMeta = const VerificationMeta(
    'autopsyType',
  );
  @override
  late final GeneratedColumn<String> autopsyType = GeneratedColumn<String>(
    'autopsy_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _answeredAtMeta = const VerificationMeta(
    'answeredAt',
  );
  @override
  late final GeneratedColumn<int> answeredAt = GeneratedColumn<int>(
    'answered_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    questionId,
    selectedIndex,
    isCorrect,
    eliminatedCount,
    secondsSpent,
    autopsyType,
    answeredAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mcq_attempts';
  @override
  VerificationContext validateIntegrity(
    Insertable<McqAttemptRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('question_id')) {
      context.handle(
        _questionIdMeta,
        questionId.isAcceptableOrUnknown(data['question_id']!, _questionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_questionIdMeta);
    }
    if (data.containsKey('selected_index')) {
      context.handle(
        _selectedIndexMeta,
        selectedIndex.isAcceptableOrUnknown(
          data['selected_index']!,
          _selectedIndexMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_selectedIndexMeta);
    }
    if (data.containsKey('is_correct')) {
      context.handle(
        _isCorrectMeta,
        isCorrect.isAcceptableOrUnknown(data['is_correct']!, _isCorrectMeta),
      );
    } else if (isInserting) {
      context.missing(_isCorrectMeta);
    }
    if (data.containsKey('eliminated_count')) {
      context.handle(
        _eliminatedCountMeta,
        eliminatedCount.isAcceptableOrUnknown(
          data['eliminated_count']!,
          _eliminatedCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_eliminatedCountMeta);
    }
    if (data.containsKey('seconds_spent')) {
      context.handle(
        _secondsSpentMeta,
        secondsSpent.isAcceptableOrUnknown(
          data['seconds_spent']!,
          _secondsSpentMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_secondsSpentMeta);
    }
    if (data.containsKey('autopsy_type')) {
      context.handle(
        _autopsyTypeMeta,
        autopsyType.isAcceptableOrUnknown(
          data['autopsy_type']!,
          _autopsyTypeMeta,
        ),
      );
    }
    if (data.containsKey('answered_at')) {
      context.handle(
        _answeredAtMeta,
        answeredAt.isAcceptableOrUnknown(data['answered_at']!, _answeredAtMeta),
      );
    } else if (isInserting) {
      context.missing(_answeredAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {questionId};
  @override
  McqAttemptRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return McqAttemptRow(
      questionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}question_id'],
      )!,
      selectedIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}selected_index'],
      )!,
      isCorrect: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_correct'],
      )!,
      eliminatedCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}eliminated_count'],
      )!,
      secondsSpent: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seconds_spent'],
      )!,
      autopsyType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}autopsy_type'],
      ),
      answeredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}answered_at'],
      )!,
    );
  }

  @override
  $McqAttemptsTable createAlias(String alias) {
    return $McqAttemptsTable(attachedDatabase, alias);
  }
}

class McqAttemptRow extends DataClass implements Insertable<McqAttemptRow> {
  final String questionId;
  final int selectedIndex;
  final bool isCorrect;
  final int eliminatedCount;
  final int secondsSpent;
  final String? autopsyType;
  final int answeredAt;
  const McqAttemptRow({
    required this.questionId,
    required this.selectedIndex,
    required this.isCorrect,
    required this.eliminatedCount,
    required this.secondsSpent,
    this.autopsyType,
    required this.answeredAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['question_id'] = Variable<String>(questionId);
    map['selected_index'] = Variable<int>(selectedIndex);
    map['is_correct'] = Variable<bool>(isCorrect);
    map['eliminated_count'] = Variable<int>(eliminatedCount);
    map['seconds_spent'] = Variable<int>(secondsSpent);
    if (!nullToAbsent || autopsyType != null) {
      map['autopsy_type'] = Variable<String>(autopsyType);
    }
    map['answered_at'] = Variable<int>(answeredAt);
    return map;
  }

  McqAttemptsCompanion toCompanion(bool nullToAbsent) {
    return McqAttemptsCompanion(
      questionId: Value(questionId),
      selectedIndex: Value(selectedIndex),
      isCorrect: Value(isCorrect),
      eliminatedCount: Value(eliminatedCount),
      secondsSpent: Value(secondsSpent),
      autopsyType: autopsyType == null && nullToAbsent
          ? const Value.absent()
          : Value(autopsyType),
      answeredAt: Value(answeredAt),
    );
  }

  factory McqAttemptRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return McqAttemptRow(
      questionId: serializer.fromJson<String>(json['questionId']),
      selectedIndex: serializer.fromJson<int>(json['selectedIndex']),
      isCorrect: serializer.fromJson<bool>(json['isCorrect']),
      eliminatedCount: serializer.fromJson<int>(json['eliminatedCount']),
      secondsSpent: serializer.fromJson<int>(json['secondsSpent']),
      autopsyType: serializer.fromJson<String?>(json['autopsyType']),
      answeredAt: serializer.fromJson<int>(json['answeredAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'questionId': serializer.toJson<String>(questionId),
      'selectedIndex': serializer.toJson<int>(selectedIndex),
      'isCorrect': serializer.toJson<bool>(isCorrect),
      'eliminatedCount': serializer.toJson<int>(eliminatedCount),
      'secondsSpent': serializer.toJson<int>(secondsSpent),
      'autopsyType': serializer.toJson<String?>(autopsyType),
      'answeredAt': serializer.toJson<int>(answeredAt),
    };
  }

  McqAttemptRow copyWith({
    String? questionId,
    int? selectedIndex,
    bool? isCorrect,
    int? eliminatedCount,
    int? secondsSpent,
    Value<String?> autopsyType = const Value.absent(),
    int? answeredAt,
  }) => McqAttemptRow(
    questionId: questionId ?? this.questionId,
    selectedIndex: selectedIndex ?? this.selectedIndex,
    isCorrect: isCorrect ?? this.isCorrect,
    eliminatedCount: eliminatedCount ?? this.eliminatedCount,
    secondsSpent: secondsSpent ?? this.secondsSpent,
    autopsyType: autopsyType.present ? autopsyType.value : this.autopsyType,
    answeredAt: answeredAt ?? this.answeredAt,
  );
  McqAttemptRow copyWithCompanion(McqAttemptsCompanion data) {
    return McqAttemptRow(
      questionId: data.questionId.present
          ? data.questionId.value
          : this.questionId,
      selectedIndex: data.selectedIndex.present
          ? data.selectedIndex.value
          : this.selectedIndex,
      isCorrect: data.isCorrect.present ? data.isCorrect.value : this.isCorrect,
      eliminatedCount: data.eliminatedCount.present
          ? data.eliminatedCount.value
          : this.eliminatedCount,
      secondsSpent: data.secondsSpent.present
          ? data.secondsSpent.value
          : this.secondsSpent,
      autopsyType: data.autopsyType.present
          ? data.autopsyType.value
          : this.autopsyType,
      answeredAt: data.answeredAt.present
          ? data.answeredAt.value
          : this.answeredAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('McqAttemptRow(')
          ..write('questionId: $questionId, ')
          ..write('selectedIndex: $selectedIndex, ')
          ..write('isCorrect: $isCorrect, ')
          ..write('eliminatedCount: $eliminatedCount, ')
          ..write('secondsSpent: $secondsSpent, ')
          ..write('autopsyType: $autopsyType, ')
          ..write('answeredAt: $answeredAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    questionId,
    selectedIndex,
    isCorrect,
    eliminatedCount,
    secondsSpent,
    autopsyType,
    answeredAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is McqAttemptRow &&
          other.questionId == this.questionId &&
          other.selectedIndex == this.selectedIndex &&
          other.isCorrect == this.isCorrect &&
          other.eliminatedCount == this.eliminatedCount &&
          other.secondsSpent == this.secondsSpent &&
          other.autopsyType == this.autopsyType &&
          other.answeredAt == this.answeredAt);
}

class McqAttemptsCompanion extends UpdateCompanion<McqAttemptRow> {
  final Value<String> questionId;
  final Value<int> selectedIndex;
  final Value<bool> isCorrect;
  final Value<int> eliminatedCount;
  final Value<int> secondsSpent;
  final Value<String?> autopsyType;
  final Value<int> answeredAt;
  final Value<int> rowid;
  const McqAttemptsCompanion({
    this.questionId = const Value.absent(),
    this.selectedIndex = const Value.absent(),
    this.isCorrect = const Value.absent(),
    this.eliminatedCount = const Value.absent(),
    this.secondsSpent = const Value.absent(),
    this.autopsyType = const Value.absent(),
    this.answeredAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  McqAttemptsCompanion.insert({
    required String questionId,
    required int selectedIndex,
    required bool isCorrect,
    required int eliminatedCount,
    required int secondsSpent,
    this.autopsyType = const Value.absent(),
    required int answeredAt,
    this.rowid = const Value.absent(),
  }) : questionId = Value(questionId),
       selectedIndex = Value(selectedIndex),
       isCorrect = Value(isCorrect),
       eliminatedCount = Value(eliminatedCount),
       secondsSpent = Value(secondsSpent),
       answeredAt = Value(answeredAt);
  static Insertable<McqAttemptRow> custom({
    Expression<String>? questionId,
    Expression<int>? selectedIndex,
    Expression<bool>? isCorrect,
    Expression<int>? eliminatedCount,
    Expression<int>? secondsSpent,
    Expression<String>? autopsyType,
    Expression<int>? answeredAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (questionId != null) 'question_id': questionId,
      if (selectedIndex != null) 'selected_index': selectedIndex,
      if (isCorrect != null) 'is_correct': isCorrect,
      if (eliminatedCount != null) 'eliminated_count': eliminatedCount,
      if (secondsSpent != null) 'seconds_spent': secondsSpent,
      if (autopsyType != null) 'autopsy_type': autopsyType,
      if (answeredAt != null) 'answered_at': answeredAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  McqAttemptsCompanion copyWith({
    Value<String>? questionId,
    Value<int>? selectedIndex,
    Value<bool>? isCorrect,
    Value<int>? eliminatedCount,
    Value<int>? secondsSpent,
    Value<String?>? autopsyType,
    Value<int>? answeredAt,
    Value<int>? rowid,
  }) {
    return McqAttemptsCompanion(
      questionId: questionId ?? this.questionId,
      selectedIndex: selectedIndex ?? this.selectedIndex,
      isCorrect: isCorrect ?? this.isCorrect,
      eliminatedCount: eliminatedCount ?? this.eliminatedCount,
      secondsSpent: secondsSpent ?? this.secondsSpent,
      autopsyType: autopsyType ?? this.autopsyType,
      answeredAt: answeredAt ?? this.answeredAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (questionId.present) {
      map['question_id'] = Variable<String>(questionId.value);
    }
    if (selectedIndex.present) {
      map['selected_index'] = Variable<int>(selectedIndex.value);
    }
    if (isCorrect.present) {
      map['is_correct'] = Variable<bool>(isCorrect.value);
    }
    if (eliminatedCount.present) {
      map['eliminated_count'] = Variable<int>(eliminatedCount.value);
    }
    if (secondsSpent.present) {
      map['seconds_spent'] = Variable<int>(secondsSpent.value);
    }
    if (autopsyType.present) {
      map['autopsy_type'] = Variable<String>(autopsyType.value);
    }
    if (answeredAt.present) {
      map['answered_at'] = Variable<int>(answeredAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('McqAttemptsCompanion(')
          ..write('questionId: $questionId, ')
          ..write('selectedIndex: $selectedIndex, ')
          ..write('isCorrect: $isCorrect, ')
          ..write('eliminatedCount: $eliminatedCount, ')
          ..write('secondsSpent: $secondsSpent, ')
          ..write('autopsyType: $autopsyType, ')
          ..write('answeredAt: $answeredAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $McqAttemptLogTable extends McqAttemptLog
    with TableInfo<$McqAttemptLogTable, McqAttemptLogRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $McqAttemptLogTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _questionIdMeta = const VerificationMeta(
    'questionId',
  );
  @override
  late final GeneratedColumn<String> questionId = GeneratedColumn<String>(
    'question_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _selectedIndexMeta = const VerificationMeta(
    'selectedIndex',
  );
  @override
  late final GeneratedColumn<int> selectedIndex = GeneratedColumn<int>(
    'selected_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isCorrectMeta = const VerificationMeta(
    'isCorrect',
  );
  @override
  late final GeneratedColumn<bool> isCorrect = GeneratedColumn<bool>(
    'is_correct',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_correct" IN (0, 1))',
    ),
  );
  static const VerificationMeta _eliminatedCountMeta = const VerificationMeta(
    'eliminatedCount',
  );
  @override
  late final GeneratedColumn<int> eliminatedCount = GeneratedColumn<int>(
    'eliminated_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _secondsSpentMeta = const VerificationMeta(
    'secondsSpent',
  );
  @override
  late final GeneratedColumn<int> secondsSpent = GeneratedColumn<int>(
    'seconds_spent',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _answeredAtMeta = const VerificationMeta(
    'answeredAt',
  );
  @override
  late final GeneratedColumn<int> answeredAt = GeneratedColumn<int>(
    'answered_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    questionId,
    selectedIndex,
    isCorrect,
    eliminatedCount,
    secondsSpent,
    answeredAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mcq_attempt_log';
  @override
  VerificationContext validateIntegrity(
    Insertable<McqAttemptLogRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('question_id')) {
      context.handle(
        _questionIdMeta,
        questionId.isAcceptableOrUnknown(data['question_id']!, _questionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_questionIdMeta);
    }
    if (data.containsKey('selected_index')) {
      context.handle(
        _selectedIndexMeta,
        selectedIndex.isAcceptableOrUnknown(
          data['selected_index']!,
          _selectedIndexMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_selectedIndexMeta);
    }
    if (data.containsKey('is_correct')) {
      context.handle(
        _isCorrectMeta,
        isCorrect.isAcceptableOrUnknown(data['is_correct']!, _isCorrectMeta),
      );
    } else if (isInserting) {
      context.missing(_isCorrectMeta);
    }
    if (data.containsKey('eliminated_count')) {
      context.handle(
        _eliminatedCountMeta,
        eliminatedCount.isAcceptableOrUnknown(
          data['eliminated_count']!,
          _eliminatedCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_eliminatedCountMeta);
    }
    if (data.containsKey('seconds_spent')) {
      context.handle(
        _secondsSpentMeta,
        secondsSpent.isAcceptableOrUnknown(
          data['seconds_spent']!,
          _secondsSpentMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_secondsSpentMeta);
    }
    if (data.containsKey('answered_at')) {
      context.handle(
        _answeredAtMeta,
        answeredAt.isAcceptableOrUnknown(data['answered_at']!, _answeredAtMeta),
      );
    } else if (isInserting) {
      context.missing(_answeredAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  McqAttemptLogRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return McqAttemptLogRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      questionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}question_id'],
      )!,
      selectedIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}selected_index'],
      )!,
      isCorrect: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_correct'],
      )!,
      eliminatedCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}eliminated_count'],
      )!,
      secondsSpent: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seconds_spent'],
      )!,
      answeredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}answered_at'],
      )!,
    );
  }

  @override
  $McqAttemptLogTable createAlias(String alias) {
    return $McqAttemptLogTable(attachedDatabase, alias);
  }
}

class McqAttemptLogRow extends DataClass
    implements Insertable<McqAttemptLogRow> {
  final int id;
  final String questionId;
  final int selectedIndex;
  final bool isCorrect;
  final int eliminatedCount;
  final int secondsSpent;
  final int answeredAt;
  const McqAttemptLogRow({
    required this.id,
    required this.questionId,
    required this.selectedIndex,
    required this.isCorrect,
    required this.eliminatedCount,
    required this.secondsSpent,
    required this.answeredAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['question_id'] = Variable<String>(questionId);
    map['selected_index'] = Variable<int>(selectedIndex);
    map['is_correct'] = Variable<bool>(isCorrect);
    map['eliminated_count'] = Variable<int>(eliminatedCount);
    map['seconds_spent'] = Variable<int>(secondsSpent);
    map['answered_at'] = Variable<int>(answeredAt);
    return map;
  }

  McqAttemptLogCompanion toCompanion(bool nullToAbsent) {
    return McqAttemptLogCompanion(
      id: Value(id),
      questionId: Value(questionId),
      selectedIndex: Value(selectedIndex),
      isCorrect: Value(isCorrect),
      eliminatedCount: Value(eliminatedCount),
      secondsSpent: Value(secondsSpent),
      answeredAt: Value(answeredAt),
    );
  }

  factory McqAttemptLogRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return McqAttemptLogRow(
      id: serializer.fromJson<int>(json['id']),
      questionId: serializer.fromJson<String>(json['questionId']),
      selectedIndex: serializer.fromJson<int>(json['selectedIndex']),
      isCorrect: serializer.fromJson<bool>(json['isCorrect']),
      eliminatedCount: serializer.fromJson<int>(json['eliminatedCount']),
      secondsSpent: serializer.fromJson<int>(json['secondsSpent']),
      answeredAt: serializer.fromJson<int>(json['answeredAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'questionId': serializer.toJson<String>(questionId),
      'selectedIndex': serializer.toJson<int>(selectedIndex),
      'isCorrect': serializer.toJson<bool>(isCorrect),
      'eliminatedCount': serializer.toJson<int>(eliminatedCount),
      'secondsSpent': serializer.toJson<int>(secondsSpent),
      'answeredAt': serializer.toJson<int>(answeredAt),
    };
  }

  McqAttemptLogRow copyWith({
    int? id,
    String? questionId,
    int? selectedIndex,
    bool? isCorrect,
    int? eliminatedCount,
    int? secondsSpent,
    int? answeredAt,
  }) => McqAttemptLogRow(
    id: id ?? this.id,
    questionId: questionId ?? this.questionId,
    selectedIndex: selectedIndex ?? this.selectedIndex,
    isCorrect: isCorrect ?? this.isCorrect,
    eliminatedCount: eliminatedCount ?? this.eliminatedCount,
    secondsSpent: secondsSpent ?? this.secondsSpent,
    answeredAt: answeredAt ?? this.answeredAt,
  );
  McqAttemptLogRow copyWithCompanion(McqAttemptLogCompanion data) {
    return McqAttemptLogRow(
      id: data.id.present ? data.id.value : this.id,
      questionId: data.questionId.present
          ? data.questionId.value
          : this.questionId,
      selectedIndex: data.selectedIndex.present
          ? data.selectedIndex.value
          : this.selectedIndex,
      isCorrect: data.isCorrect.present ? data.isCorrect.value : this.isCorrect,
      eliminatedCount: data.eliminatedCount.present
          ? data.eliminatedCount.value
          : this.eliminatedCount,
      secondsSpent: data.secondsSpent.present
          ? data.secondsSpent.value
          : this.secondsSpent,
      answeredAt: data.answeredAt.present
          ? data.answeredAt.value
          : this.answeredAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('McqAttemptLogRow(')
          ..write('id: $id, ')
          ..write('questionId: $questionId, ')
          ..write('selectedIndex: $selectedIndex, ')
          ..write('isCorrect: $isCorrect, ')
          ..write('eliminatedCount: $eliminatedCount, ')
          ..write('secondsSpent: $secondsSpent, ')
          ..write('answeredAt: $answeredAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    questionId,
    selectedIndex,
    isCorrect,
    eliminatedCount,
    secondsSpent,
    answeredAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is McqAttemptLogRow &&
          other.id == this.id &&
          other.questionId == this.questionId &&
          other.selectedIndex == this.selectedIndex &&
          other.isCorrect == this.isCorrect &&
          other.eliminatedCount == this.eliminatedCount &&
          other.secondsSpent == this.secondsSpent &&
          other.answeredAt == this.answeredAt);
}

class McqAttemptLogCompanion extends UpdateCompanion<McqAttemptLogRow> {
  final Value<int> id;
  final Value<String> questionId;
  final Value<int> selectedIndex;
  final Value<bool> isCorrect;
  final Value<int> eliminatedCount;
  final Value<int> secondsSpent;
  final Value<int> answeredAt;
  const McqAttemptLogCompanion({
    this.id = const Value.absent(),
    this.questionId = const Value.absent(),
    this.selectedIndex = const Value.absent(),
    this.isCorrect = const Value.absent(),
    this.eliminatedCount = const Value.absent(),
    this.secondsSpent = const Value.absent(),
    this.answeredAt = const Value.absent(),
  });
  McqAttemptLogCompanion.insert({
    this.id = const Value.absent(),
    required String questionId,
    required int selectedIndex,
    required bool isCorrect,
    required int eliminatedCount,
    required int secondsSpent,
    required int answeredAt,
  }) : questionId = Value(questionId),
       selectedIndex = Value(selectedIndex),
       isCorrect = Value(isCorrect),
       eliminatedCount = Value(eliminatedCount),
       secondsSpent = Value(secondsSpent),
       answeredAt = Value(answeredAt);
  static Insertable<McqAttemptLogRow> custom({
    Expression<int>? id,
    Expression<String>? questionId,
    Expression<int>? selectedIndex,
    Expression<bool>? isCorrect,
    Expression<int>? eliminatedCount,
    Expression<int>? secondsSpent,
    Expression<int>? answeredAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (questionId != null) 'question_id': questionId,
      if (selectedIndex != null) 'selected_index': selectedIndex,
      if (isCorrect != null) 'is_correct': isCorrect,
      if (eliminatedCount != null) 'eliminated_count': eliminatedCount,
      if (secondsSpent != null) 'seconds_spent': secondsSpent,
      if (answeredAt != null) 'answered_at': answeredAt,
    });
  }

  McqAttemptLogCompanion copyWith({
    Value<int>? id,
    Value<String>? questionId,
    Value<int>? selectedIndex,
    Value<bool>? isCorrect,
    Value<int>? eliminatedCount,
    Value<int>? secondsSpent,
    Value<int>? answeredAt,
  }) {
    return McqAttemptLogCompanion(
      id: id ?? this.id,
      questionId: questionId ?? this.questionId,
      selectedIndex: selectedIndex ?? this.selectedIndex,
      isCorrect: isCorrect ?? this.isCorrect,
      eliminatedCount: eliminatedCount ?? this.eliminatedCount,
      secondsSpent: secondsSpent ?? this.secondsSpent,
      answeredAt: answeredAt ?? this.answeredAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (questionId.present) {
      map['question_id'] = Variable<String>(questionId.value);
    }
    if (selectedIndex.present) {
      map['selected_index'] = Variable<int>(selectedIndex.value);
    }
    if (isCorrect.present) {
      map['is_correct'] = Variable<bool>(isCorrect.value);
    }
    if (eliminatedCount.present) {
      map['eliminated_count'] = Variable<int>(eliminatedCount.value);
    }
    if (secondsSpent.present) {
      map['seconds_spent'] = Variable<int>(secondsSpent.value);
    }
    if (answeredAt.present) {
      map['answered_at'] = Variable<int>(answeredAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('McqAttemptLogCompanion(')
          ..write('id: $id, ')
          ..write('questionId: $questionId, ')
          ..write('selectedIndex: $selectedIndex, ')
          ..write('isCorrect: $isCorrect, ')
          ..write('eliminatedCount: $eliminatedCount, ')
          ..write('secondsSpent: $secondsSpent, ')
          ..write('answeredAt: $answeredAt')
          ..write(')'))
        .toString();
  }
}

class $CardReviewsTable extends CardReviews
    with TableInfo<$CardReviewsTable, CardReviewRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CardReviewsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _cardIdMeta = const VerificationMeta('cardId');
  @override
  late final GeneratedColumn<String> cardId = GeneratedColumn<String>(
    'card_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _repsMeta = const VerificationMeta('reps');
  @override
  late final GeneratedColumn<int> reps = GeneratedColumn<int>(
    'reps',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stabilityDaysMeta = const VerificationMeta(
    'stabilityDays',
  );
  @override
  late final GeneratedColumn<double> stabilityDays = GeneratedColumn<double>(
    'stability_days',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastRatingMeta = const VerificationMeta(
    'lastRating',
  );
  @override
  late final GeneratedColumn<String> lastRating = GeneratedColumn<String>(
    'last_rating',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dueAtMeta = const VerificationMeta('dueAt');
  @override
  late final GeneratedColumn<int> dueAt = GeneratedColumn<int>(
    'due_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reviewedAtMeta = const VerificationMeta(
    'reviewedAt',
  );
  @override
  late final GeneratedColumn<int> reviewedAt = GeneratedColumn<int>(
    'reviewed_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    cardId,
    reps,
    stabilityDays,
    lastRating,
    dueAt,
    reviewedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'card_reviews';
  @override
  VerificationContext validateIntegrity(
    Insertable<CardReviewRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('card_id')) {
      context.handle(
        _cardIdMeta,
        cardId.isAcceptableOrUnknown(data['card_id']!, _cardIdMeta),
      );
    } else if (isInserting) {
      context.missing(_cardIdMeta);
    }
    if (data.containsKey('reps')) {
      context.handle(
        _repsMeta,
        reps.isAcceptableOrUnknown(data['reps']!, _repsMeta),
      );
    } else if (isInserting) {
      context.missing(_repsMeta);
    }
    if (data.containsKey('stability_days')) {
      context.handle(
        _stabilityDaysMeta,
        stabilityDays.isAcceptableOrUnknown(
          data['stability_days']!,
          _stabilityDaysMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_stabilityDaysMeta);
    }
    if (data.containsKey('last_rating')) {
      context.handle(
        _lastRatingMeta,
        lastRating.isAcceptableOrUnknown(data['last_rating']!, _lastRatingMeta),
      );
    } else if (isInserting) {
      context.missing(_lastRatingMeta);
    }
    if (data.containsKey('due_at')) {
      context.handle(
        _dueAtMeta,
        dueAt.isAcceptableOrUnknown(data['due_at']!, _dueAtMeta),
      );
    } else if (isInserting) {
      context.missing(_dueAtMeta);
    }
    if (data.containsKey('reviewed_at')) {
      context.handle(
        _reviewedAtMeta,
        reviewedAt.isAcceptableOrUnknown(data['reviewed_at']!, _reviewedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_reviewedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {cardId};
  @override
  CardReviewRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CardReviewRow(
      cardId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}card_id'],
      )!,
      reps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reps'],
      )!,
      stabilityDays: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}stability_days'],
      )!,
      lastRating: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_rating'],
      )!,
      dueAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}due_at'],
      )!,
      reviewedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reviewed_at'],
      )!,
    );
  }

  @override
  $CardReviewsTable createAlias(String alias) {
    return $CardReviewsTable(attachedDatabase, alias);
  }
}

class CardReviewRow extends DataClass implements Insertable<CardReviewRow> {
  final String cardId;
  final int reps;
  final double stabilityDays;
  final String lastRating;
  final int dueAt;
  final int reviewedAt;
  const CardReviewRow({
    required this.cardId,
    required this.reps,
    required this.stabilityDays,
    required this.lastRating,
    required this.dueAt,
    required this.reviewedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['card_id'] = Variable<String>(cardId);
    map['reps'] = Variable<int>(reps);
    map['stability_days'] = Variable<double>(stabilityDays);
    map['last_rating'] = Variable<String>(lastRating);
    map['due_at'] = Variable<int>(dueAt);
    map['reviewed_at'] = Variable<int>(reviewedAt);
    return map;
  }

  CardReviewsCompanion toCompanion(bool nullToAbsent) {
    return CardReviewsCompanion(
      cardId: Value(cardId),
      reps: Value(reps),
      stabilityDays: Value(stabilityDays),
      lastRating: Value(lastRating),
      dueAt: Value(dueAt),
      reviewedAt: Value(reviewedAt),
    );
  }

  factory CardReviewRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CardReviewRow(
      cardId: serializer.fromJson<String>(json['cardId']),
      reps: serializer.fromJson<int>(json['reps']),
      stabilityDays: serializer.fromJson<double>(json['stabilityDays']),
      lastRating: serializer.fromJson<String>(json['lastRating']),
      dueAt: serializer.fromJson<int>(json['dueAt']),
      reviewedAt: serializer.fromJson<int>(json['reviewedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'cardId': serializer.toJson<String>(cardId),
      'reps': serializer.toJson<int>(reps),
      'stabilityDays': serializer.toJson<double>(stabilityDays),
      'lastRating': serializer.toJson<String>(lastRating),
      'dueAt': serializer.toJson<int>(dueAt),
      'reviewedAt': serializer.toJson<int>(reviewedAt),
    };
  }

  CardReviewRow copyWith({
    String? cardId,
    int? reps,
    double? stabilityDays,
    String? lastRating,
    int? dueAt,
    int? reviewedAt,
  }) => CardReviewRow(
    cardId: cardId ?? this.cardId,
    reps: reps ?? this.reps,
    stabilityDays: stabilityDays ?? this.stabilityDays,
    lastRating: lastRating ?? this.lastRating,
    dueAt: dueAt ?? this.dueAt,
    reviewedAt: reviewedAt ?? this.reviewedAt,
  );
  CardReviewRow copyWithCompanion(CardReviewsCompanion data) {
    return CardReviewRow(
      cardId: data.cardId.present ? data.cardId.value : this.cardId,
      reps: data.reps.present ? data.reps.value : this.reps,
      stabilityDays: data.stabilityDays.present
          ? data.stabilityDays.value
          : this.stabilityDays,
      lastRating: data.lastRating.present
          ? data.lastRating.value
          : this.lastRating,
      dueAt: data.dueAt.present ? data.dueAt.value : this.dueAt,
      reviewedAt: data.reviewedAt.present
          ? data.reviewedAt.value
          : this.reviewedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CardReviewRow(')
          ..write('cardId: $cardId, ')
          ..write('reps: $reps, ')
          ..write('stabilityDays: $stabilityDays, ')
          ..write('lastRating: $lastRating, ')
          ..write('dueAt: $dueAt, ')
          ..write('reviewedAt: $reviewedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(cardId, reps, stabilityDays, lastRating, dueAt, reviewedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CardReviewRow &&
          other.cardId == this.cardId &&
          other.reps == this.reps &&
          other.stabilityDays == this.stabilityDays &&
          other.lastRating == this.lastRating &&
          other.dueAt == this.dueAt &&
          other.reviewedAt == this.reviewedAt);
}

class CardReviewsCompanion extends UpdateCompanion<CardReviewRow> {
  final Value<String> cardId;
  final Value<int> reps;
  final Value<double> stabilityDays;
  final Value<String> lastRating;
  final Value<int> dueAt;
  final Value<int> reviewedAt;
  final Value<int> rowid;
  const CardReviewsCompanion({
    this.cardId = const Value.absent(),
    this.reps = const Value.absent(),
    this.stabilityDays = const Value.absent(),
    this.lastRating = const Value.absent(),
    this.dueAt = const Value.absent(),
    this.reviewedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CardReviewsCompanion.insert({
    required String cardId,
    required int reps,
    required double stabilityDays,
    required String lastRating,
    required int dueAt,
    required int reviewedAt,
    this.rowid = const Value.absent(),
  }) : cardId = Value(cardId),
       reps = Value(reps),
       stabilityDays = Value(stabilityDays),
       lastRating = Value(lastRating),
       dueAt = Value(dueAt),
       reviewedAt = Value(reviewedAt);
  static Insertable<CardReviewRow> custom({
    Expression<String>? cardId,
    Expression<int>? reps,
    Expression<double>? stabilityDays,
    Expression<String>? lastRating,
    Expression<int>? dueAt,
    Expression<int>? reviewedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (cardId != null) 'card_id': cardId,
      if (reps != null) 'reps': reps,
      if (stabilityDays != null) 'stability_days': stabilityDays,
      if (lastRating != null) 'last_rating': lastRating,
      if (dueAt != null) 'due_at': dueAt,
      if (reviewedAt != null) 'reviewed_at': reviewedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CardReviewsCompanion copyWith({
    Value<String>? cardId,
    Value<int>? reps,
    Value<double>? stabilityDays,
    Value<String>? lastRating,
    Value<int>? dueAt,
    Value<int>? reviewedAt,
    Value<int>? rowid,
  }) {
    return CardReviewsCompanion(
      cardId: cardId ?? this.cardId,
      reps: reps ?? this.reps,
      stabilityDays: stabilityDays ?? this.stabilityDays,
      lastRating: lastRating ?? this.lastRating,
      dueAt: dueAt ?? this.dueAt,
      reviewedAt: reviewedAt ?? this.reviewedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (cardId.present) {
      map['card_id'] = Variable<String>(cardId.value);
    }
    if (reps.present) {
      map['reps'] = Variable<int>(reps.value);
    }
    if (stabilityDays.present) {
      map['stability_days'] = Variable<double>(stabilityDays.value);
    }
    if (lastRating.present) {
      map['last_rating'] = Variable<String>(lastRating.value);
    }
    if (dueAt.present) {
      map['due_at'] = Variable<int>(dueAt.value);
    }
    if (reviewedAt.present) {
      map['reviewed_at'] = Variable<int>(reviewedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CardReviewsCompanion(')
          ..write('cardId: $cardId, ')
          ..write('reps: $reps, ')
          ..write('stabilityDays: $stabilityDays, ')
          ..write('lastRating: $lastRating, ')
          ..write('dueAt: $dueAt, ')
          ..write('reviewedAt: $reviewedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TfResultsTable extends TfResults
    with TableInfo<$TfResultsTable, TfResultRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TfResultsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isCorrectMeta = const VerificationMeta(
    'isCorrect',
  );
  @override
  late final GeneratedColumn<bool> isCorrect = GeneratedColumn<bool>(
    'is_correct',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_correct" IN (0, 1))',
    ),
  );
  static const VerificationMeta _secondsSpentMeta = const VerificationMeta(
    'secondsSpent',
  );
  @override
  late final GeneratedColumn<int> secondsSpent = GeneratedColumn<int>(
    'seconds_spent',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _answeredAtMeta = const VerificationMeta(
    'answeredAt',
  );
  @override
  late final GeneratedColumn<int> answeredAt = GeneratedColumn<int>(
    'answered_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    itemId,
    isCorrect,
    secondsSpent,
    answeredAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tf_results';
  @override
  VerificationContext validateIntegrity(
    Insertable<TfResultRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('is_correct')) {
      context.handle(
        _isCorrectMeta,
        isCorrect.isAcceptableOrUnknown(data['is_correct']!, _isCorrectMeta),
      );
    } else if (isInserting) {
      context.missing(_isCorrectMeta);
    }
    if (data.containsKey('seconds_spent')) {
      context.handle(
        _secondsSpentMeta,
        secondsSpent.isAcceptableOrUnknown(
          data['seconds_spent']!,
          _secondsSpentMeta,
        ),
      );
    }
    if (data.containsKey('answered_at')) {
      context.handle(
        _answeredAtMeta,
        answeredAt.isAcceptableOrUnknown(data['answered_at']!, _answeredAtMeta),
      );
    } else if (isInserting) {
      context.missing(_answeredAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {itemId};
  @override
  TfResultRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TfResultRow(
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      isCorrect: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_correct'],
      )!,
      secondsSpent: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seconds_spent'],
      ),
      answeredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}answered_at'],
      )!,
    );
  }

  @override
  $TfResultsTable createAlias(String alias) {
    return $TfResultsTable(attachedDatabase, alias);
  }
}

class TfResultRow extends DataClass implements Insertable<TfResultRow> {
  final String itemId;
  final bool isCorrect;
  final int? secondsSpent;
  final int answeredAt;
  const TfResultRow({
    required this.itemId,
    required this.isCorrect,
    this.secondsSpent,
    required this.answeredAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['item_id'] = Variable<String>(itemId);
    map['is_correct'] = Variable<bool>(isCorrect);
    if (!nullToAbsent || secondsSpent != null) {
      map['seconds_spent'] = Variable<int>(secondsSpent);
    }
    map['answered_at'] = Variable<int>(answeredAt);
    return map;
  }

  TfResultsCompanion toCompanion(bool nullToAbsent) {
    return TfResultsCompanion(
      itemId: Value(itemId),
      isCorrect: Value(isCorrect),
      secondsSpent: secondsSpent == null && nullToAbsent
          ? const Value.absent()
          : Value(secondsSpent),
      answeredAt: Value(answeredAt),
    );
  }

  factory TfResultRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TfResultRow(
      itemId: serializer.fromJson<String>(json['itemId']),
      isCorrect: serializer.fromJson<bool>(json['isCorrect']),
      secondsSpent: serializer.fromJson<int?>(json['secondsSpent']),
      answeredAt: serializer.fromJson<int>(json['answeredAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'itemId': serializer.toJson<String>(itemId),
      'isCorrect': serializer.toJson<bool>(isCorrect),
      'secondsSpent': serializer.toJson<int?>(secondsSpent),
      'answeredAt': serializer.toJson<int>(answeredAt),
    };
  }

  TfResultRow copyWith({
    String? itemId,
    bool? isCorrect,
    Value<int?> secondsSpent = const Value.absent(),
    int? answeredAt,
  }) => TfResultRow(
    itemId: itemId ?? this.itemId,
    isCorrect: isCorrect ?? this.isCorrect,
    secondsSpent: secondsSpent.present ? secondsSpent.value : this.secondsSpent,
    answeredAt: answeredAt ?? this.answeredAt,
  );
  TfResultRow copyWithCompanion(TfResultsCompanion data) {
    return TfResultRow(
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      isCorrect: data.isCorrect.present ? data.isCorrect.value : this.isCorrect,
      secondsSpent: data.secondsSpent.present
          ? data.secondsSpent.value
          : this.secondsSpent,
      answeredAt: data.answeredAt.present
          ? data.answeredAt.value
          : this.answeredAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TfResultRow(')
          ..write('itemId: $itemId, ')
          ..write('isCorrect: $isCorrect, ')
          ..write('secondsSpent: $secondsSpent, ')
          ..write('answeredAt: $answeredAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(itemId, isCorrect, secondsSpent, answeredAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TfResultRow &&
          other.itemId == this.itemId &&
          other.isCorrect == this.isCorrect &&
          other.secondsSpent == this.secondsSpent &&
          other.answeredAt == this.answeredAt);
}

class TfResultsCompanion extends UpdateCompanion<TfResultRow> {
  final Value<String> itemId;
  final Value<bool> isCorrect;
  final Value<int?> secondsSpent;
  final Value<int> answeredAt;
  final Value<int> rowid;
  const TfResultsCompanion({
    this.itemId = const Value.absent(),
    this.isCorrect = const Value.absent(),
    this.secondsSpent = const Value.absent(),
    this.answeredAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TfResultsCompanion.insert({
    required String itemId,
    required bool isCorrect,
    this.secondsSpent = const Value.absent(),
    required int answeredAt,
    this.rowid = const Value.absent(),
  }) : itemId = Value(itemId),
       isCorrect = Value(isCorrect),
       answeredAt = Value(answeredAt);
  static Insertable<TfResultRow> custom({
    Expression<String>? itemId,
    Expression<bool>? isCorrect,
    Expression<int>? secondsSpent,
    Expression<int>? answeredAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (itemId != null) 'item_id': itemId,
      if (isCorrect != null) 'is_correct': isCorrect,
      if (secondsSpent != null) 'seconds_spent': secondsSpent,
      if (answeredAt != null) 'answered_at': answeredAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TfResultsCompanion copyWith({
    Value<String>? itemId,
    Value<bool>? isCorrect,
    Value<int?>? secondsSpent,
    Value<int>? answeredAt,
    Value<int>? rowid,
  }) {
    return TfResultsCompanion(
      itemId: itemId ?? this.itemId,
      isCorrect: isCorrect ?? this.isCorrect,
      secondsSpent: secondsSpent ?? this.secondsSpent,
      answeredAt: answeredAt ?? this.answeredAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (isCorrect.present) {
      map['is_correct'] = Variable<bool>(isCorrect.value);
    }
    if (secondsSpent.present) {
      map['seconds_spent'] = Variable<int>(secondsSpent.value);
    }
    if (answeredAt.present) {
      map['answered_at'] = Variable<int>(answeredAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TfResultsCompanion(')
          ..write('itemId: $itemId, ')
          ..write('isCorrect: $isCorrect, ')
          ..write('secondsSpent: $secondsSpent, ')
          ..write('answeredAt: $answeredAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReadNotesTable extends ReadNotes
    with TableInfo<$ReadNotesTable, ReadNoteRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReadNotesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _noteIdMeta = const VerificationMeta('noteId');
  @override
  late final GeneratedColumn<String> noteId = GeneratedColumn<String>(
    'note_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _readAtMeta = const VerificationMeta('readAt');
  @override
  late final GeneratedColumn<int> readAt = GeneratedColumn<int>(
    'read_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [noteId, readAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'read_notes';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReadNoteRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('note_id')) {
      context.handle(
        _noteIdMeta,
        noteId.isAcceptableOrUnknown(data['note_id']!, _noteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_noteIdMeta);
    }
    if (data.containsKey('read_at')) {
      context.handle(
        _readAtMeta,
        readAt.isAcceptableOrUnknown(data['read_at']!, _readAtMeta),
      );
    } else if (isInserting) {
      context.missing(_readAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {noteId};
  @override
  ReadNoteRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReadNoteRow(
      noteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note_id'],
      )!,
      readAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}read_at'],
      )!,
    );
  }

  @override
  $ReadNotesTable createAlias(String alias) {
    return $ReadNotesTable(attachedDatabase, alias);
  }
}

class ReadNoteRow extends DataClass implements Insertable<ReadNoteRow> {
  final String noteId;
  final int readAt;
  const ReadNoteRow({required this.noteId, required this.readAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['note_id'] = Variable<String>(noteId);
    map['read_at'] = Variable<int>(readAt);
    return map;
  }

  ReadNotesCompanion toCompanion(bool nullToAbsent) {
    return ReadNotesCompanion(noteId: Value(noteId), readAt: Value(readAt));
  }

  factory ReadNoteRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReadNoteRow(
      noteId: serializer.fromJson<String>(json['noteId']),
      readAt: serializer.fromJson<int>(json['readAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'noteId': serializer.toJson<String>(noteId),
      'readAt': serializer.toJson<int>(readAt),
    };
  }

  ReadNoteRow copyWith({String? noteId, int? readAt}) =>
      ReadNoteRow(noteId: noteId ?? this.noteId, readAt: readAt ?? this.readAt);
  ReadNoteRow copyWithCompanion(ReadNotesCompanion data) {
    return ReadNoteRow(
      noteId: data.noteId.present ? data.noteId.value : this.noteId,
      readAt: data.readAt.present ? data.readAt.value : this.readAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReadNoteRow(')
          ..write('noteId: $noteId, ')
          ..write('readAt: $readAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(noteId, readAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReadNoteRow &&
          other.noteId == this.noteId &&
          other.readAt == this.readAt);
}

class ReadNotesCompanion extends UpdateCompanion<ReadNoteRow> {
  final Value<String> noteId;
  final Value<int> readAt;
  final Value<int> rowid;
  const ReadNotesCompanion({
    this.noteId = const Value.absent(),
    this.readAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReadNotesCompanion.insert({
    required String noteId,
    required int readAt,
    this.rowid = const Value.absent(),
  }) : noteId = Value(noteId),
       readAt = Value(readAt);
  static Insertable<ReadNoteRow> custom({
    Expression<String>? noteId,
    Expression<int>? readAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (noteId != null) 'note_id': noteId,
      if (readAt != null) 'read_at': readAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReadNotesCompanion copyWith({
    Value<String>? noteId,
    Value<int>? readAt,
    Value<int>? rowid,
  }) {
    return ReadNotesCompanion(
      noteId: noteId ?? this.noteId,
      readAt: readAt ?? this.readAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (noteId.present) {
      map['note_id'] = Variable<String>(noteId.value);
    }
    if (readAt.present) {
      map['read_at'] = Variable<int>(readAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReadNotesCompanion(')
          ..write('noteId: $noteId, ')
          ..write('readAt: $readAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$TusDatabase extends GeneratedDatabase {
  _$TusDatabase(QueryExecutor e) : super(e);
  $TusDatabaseManager get managers => $TusDatabaseManager(this);
  late final $ContentMetaTable contentMeta = $ContentMetaTable(this);
  late final $McqQuestionsTable mcqQuestions = $McqQuestionsTable(this);
  late final $FlashcardsTable flashcards = $FlashcardsTable(this);
  late final $TrueFalseItemsTable trueFalseItems = $TrueFalseItemsTable(this);
  late final $StudyNotesTable studyNotes = $StudyNotesTable(this);
  late final $McqAttemptsTable mcqAttempts = $McqAttemptsTable(this);
  late final $McqAttemptLogTable mcqAttemptLog = $McqAttemptLogTable(this);
  late final $CardReviewsTable cardReviews = $CardReviewsTable(this);
  late final $TfResultsTable tfResults = $TfResultsTable(this);
  late final $ReadNotesTable readNotes = $ReadNotesTable(this);
  late final Index idxMcqBranch = Index(
    'idx_mcq_branch',
    'CREATE INDEX idx_mcq_branch ON mcq_questions (branch)',
  );
  late final Index idxMcqSessionBranch = Index(
    'idx_mcq_session_branch',
    'CREATE INDEX idx_mcq_session_branch ON mcq_questions (session, branch)',
  );
  late final Index idxMcqBranchSubtopic = Index(
    'idx_mcq_branch_subtopic',
    'CREATE INDEX idx_mcq_branch_subtopic ON mcq_questions (branch, subtopic)',
  );
  late final Index idxFlashcardsBranch = Index(
    'idx_flashcards_branch',
    'CREATE INDEX idx_flashcards_branch ON flashcards (branch)',
  );
  late final Index idxFlashcardsSessionBranch = Index(
    'idx_flashcards_session_branch',
    'CREATE INDEX idx_flashcards_session_branch ON flashcards (session, branch)',
  );
  late final Index idxTfBranch = Index(
    'idx_tf_branch',
    'CREATE INDEX idx_tf_branch ON true_false_items (branch)',
  );
  late final Index idxNotesBranch = Index(
    'idx_notes_branch',
    'CREATE INDEX idx_notes_branch ON study_notes (branch)',
  );
  late final Index idxNotesBranchSubtopic = Index(
    'idx_notes_branch_subtopic',
    'CREATE INDEX idx_notes_branch_subtopic ON study_notes (branch, subtopic)',
  );
  late final Index idxMcqLogQuestion = Index(
    'idx_mcq_log_question',
    'CREATE INDEX idx_mcq_log_question ON mcq_attempt_log (question_id)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    contentMeta,
    mcqQuestions,
    flashcards,
    trueFalseItems,
    studyNotes,
    mcqAttempts,
    mcqAttemptLog,
    cardReviews,
    tfResults,
    readNotes,
    idxMcqBranch,
    idxMcqSessionBranch,
    idxMcqBranchSubtopic,
    idxFlashcardsBranch,
    idxFlashcardsSessionBranch,
    idxTfBranch,
    idxNotesBranch,
    idxNotesBranchSubtopic,
    idxMcqLogQuestion,
  ];
}

typedef $$ContentMetaTableCreateCompanionBuilder =
    ContentMetaCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$ContentMetaTableUpdateCompanionBuilder =
    ContentMetaCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$ContentMetaTableFilterComposer
    extends Composer<_$TusDatabase, $ContentMetaTable> {
  $$ContentMetaTableFilterComposer({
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

class $$ContentMetaTableOrderingComposer
    extends Composer<_$TusDatabase, $ContentMetaTable> {
  $$ContentMetaTableOrderingComposer({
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

class $$ContentMetaTableAnnotationComposer
    extends Composer<_$TusDatabase, $ContentMetaTable> {
  $$ContentMetaTableAnnotationComposer({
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

class $$ContentMetaTableTableManager
    extends
        RootTableManager<
          _$TusDatabase,
          $ContentMetaTable,
          ContentMetaRow,
          $$ContentMetaTableFilterComposer,
          $$ContentMetaTableOrderingComposer,
          $$ContentMetaTableAnnotationComposer,
          $$ContentMetaTableCreateCompanionBuilder,
          $$ContentMetaTableUpdateCompanionBuilder,
          (
            ContentMetaRow,
            BaseReferences<_$TusDatabase, $ContentMetaTable, ContentMetaRow>,
          ),
          ContentMetaRow,
          PrefetchHooks Function()
        > {
  $$ContentMetaTableTableManager(_$TusDatabase db, $ContentMetaTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ContentMetaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ContentMetaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ContentMetaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => ContentMetaCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) => ContentMetaCompanion.insert(
                key: key,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ContentMetaTable, ContentMetaRow>(table),
                  BaseReferences<
                    _$TusDatabase,
                    $ContentMetaTable,
                    ContentMetaRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ContentMetaTableProcessedTableManager =
    ProcessedTableManager<
      _$TusDatabase,
      $ContentMetaTable,
      ContentMetaRow,
      $$ContentMetaTableFilterComposer,
      $$ContentMetaTableOrderingComposer,
      $$ContentMetaTableAnnotationComposer,
      $$ContentMetaTableCreateCompanionBuilder,
      $$ContentMetaTableUpdateCompanionBuilder,
      (
        ContentMetaRow,
        BaseReferences<_$TusDatabase, $ContentMetaTable, ContentMetaRow>,
      ),
      ContentMetaRow,
      PrefetchHooks Function()
    >;
typedef $$McqQuestionsTableCreateCompanionBuilder =
    McqQuestionsCompanion Function({
      required String id,
      required String session,
      required String branch,
      required String subtopic,
      required int difficulty,
      required bool isVignette,
      required bool hasNegativeStem,
      required String frequencyTag,
      required String stem,
      required String optionsJson,
      required int correctIndex,
      required String optionExplanationsJson,
      required String trapNote,
      required String bridgeNote,
      required String reference,
      required int sortOrder,
      Value<int> rowid,
    });
typedef $$McqQuestionsTableUpdateCompanionBuilder =
    McqQuestionsCompanion Function({
      Value<String> id,
      Value<String> session,
      Value<String> branch,
      Value<String> subtopic,
      Value<int> difficulty,
      Value<bool> isVignette,
      Value<bool> hasNegativeStem,
      Value<String> frequencyTag,
      Value<String> stem,
      Value<String> optionsJson,
      Value<int> correctIndex,
      Value<String> optionExplanationsJson,
      Value<String> trapNote,
      Value<String> bridgeNote,
      Value<String> reference,
      Value<int> sortOrder,
      Value<int> rowid,
    });

class $$McqQuestionsTableFilterComposer
    extends Composer<_$TusDatabase, $McqQuestionsTable> {
  $$McqQuestionsTableFilterComposer({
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

  ColumnFilters<String> get session => $composableBuilder(
    column: $table.session,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get branch => $composableBuilder(
    column: $table.branch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subtopic => $composableBuilder(
    column: $table.subtopic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isVignette => $composableBuilder(
    column: $table.isVignette,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasNegativeStem => $composableBuilder(
    column: $table.hasNegativeStem,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get frequencyTag => $composableBuilder(
    column: $table.frequencyTag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stem => $composableBuilder(
    column: $table.stem,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get optionsJson => $composableBuilder(
    column: $table.optionsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get correctIndex => $composableBuilder(
    column: $table.correctIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get optionExplanationsJson => $composableBuilder(
    column: $table.optionExplanationsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get trapNote => $composableBuilder(
    column: $table.trapNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bridgeNote => $composableBuilder(
    column: $table.bridgeNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reference => $composableBuilder(
    column: $table.reference,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );
}

class $$McqQuestionsTableOrderingComposer
    extends Composer<_$TusDatabase, $McqQuestionsTable> {
  $$McqQuestionsTableOrderingComposer({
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

  ColumnOrderings<String> get session => $composableBuilder(
    column: $table.session,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get branch => $composableBuilder(
    column: $table.branch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subtopic => $composableBuilder(
    column: $table.subtopic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isVignette => $composableBuilder(
    column: $table.isVignette,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasNegativeStem => $composableBuilder(
    column: $table.hasNegativeStem,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get frequencyTag => $composableBuilder(
    column: $table.frequencyTag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stem => $composableBuilder(
    column: $table.stem,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get optionsJson => $composableBuilder(
    column: $table.optionsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get correctIndex => $composableBuilder(
    column: $table.correctIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get optionExplanationsJson => $composableBuilder(
    column: $table.optionExplanationsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trapNote => $composableBuilder(
    column: $table.trapNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bridgeNote => $composableBuilder(
    column: $table.bridgeNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reference => $composableBuilder(
    column: $table.reference,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$McqQuestionsTableAnnotationComposer
    extends Composer<_$TusDatabase, $McqQuestionsTable> {
  $$McqQuestionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get session =>
      $composableBuilder(column: $table.session, builder: (column) => column);

  GeneratedColumn<String> get branch =>
      $composableBuilder(column: $table.branch, builder: (column) => column);

  GeneratedColumn<String> get subtopic =>
      $composableBuilder(column: $table.subtopic, builder: (column) => column);

  GeneratedColumn<int> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isVignette => $composableBuilder(
    column: $table.isVignette,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasNegativeStem => $composableBuilder(
    column: $table.hasNegativeStem,
    builder: (column) => column,
  );

  GeneratedColumn<String> get frequencyTag => $composableBuilder(
    column: $table.frequencyTag,
    builder: (column) => column,
  );

  GeneratedColumn<String> get stem =>
      $composableBuilder(column: $table.stem, builder: (column) => column);

  GeneratedColumn<String> get optionsJson => $composableBuilder(
    column: $table.optionsJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get correctIndex => $composableBuilder(
    column: $table.correctIndex,
    builder: (column) => column,
  );

  GeneratedColumn<String> get optionExplanationsJson => $composableBuilder(
    column: $table.optionExplanationsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get trapNote =>
      $composableBuilder(column: $table.trapNote, builder: (column) => column);

  GeneratedColumn<String> get bridgeNote => $composableBuilder(
    column: $table.bridgeNote,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reference =>
      $composableBuilder(column: $table.reference, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);
}

class $$McqQuestionsTableTableManager
    extends
        RootTableManager<
          _$TusDatabase,
          $McqQuestionsTable,
          McqQuestionRow,
          $$McqQuestionsTableFilterComposer,
          $$McqQuestionsTableOrderingComposer,
          $$McqQuestionsTableAnnotationComposer,
          $$McqQuestionsTableCreateCompanionBuilder,
          $$McqQuestionsTableUpdateCompanionBuilder,
          (
            McqQuestionRow,
            BaseReferences<_$TusDatabase, $McqQuestionsTable, McqQuestionRow>,
          ),
          McqQuestionRow,
          PrefetchHooks Function()
        > {
  $$McqQuestionsTableTableManager(_$TusDatabase db, $McqQuestionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$McqQuestionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$McqQuestionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$McqQuestionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> session = const Value.absent(),
                Value<String> branch = const Value.absent(),
                Value<String> subtopic = const Value.absent(),
                Value<int> difficulty = const Value.absent(),
                Value<bool> isVignette = const Value.absent(),
                Value<bool> hasNegativeStem = const Value.absent(),
                Value<String> frequencyTag = const Value.absent(),
                Value<String> stem = const Value.absent(),
                Value<String> optionsJson = const Value.absent(),
                Value<int> correctIndex = const Value.absent(),
                Value<String> optionExplanationsJson = const Value.absent(),
                Value<String> trapNote = const Value.absent(),
                Value<String> bridgeNote = const Value.absent(),
                Value<String> reference = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => McqQuestionsCompanion(
                id: id,
                session: session,
                branch: branch,
                subtopic: subtopic,
                difficulty: difficulty,
                isVignette: isVignette,
                hasNegativeStem: hasNegativeStem,
                frequencyTag: frequencyTag,
                stem: stem,
                optionsJson: optionsJson,
                correctIndex: correctIndex,
                optionExplanationsJson: optionExplanationsJson,
                trapNote: trapNote,
                bridgeNote: bridgeNote,
                reference: reference,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String session,
                required String branch,
                required String subtopic,
                required int difficulty,
                required bool isVignette,
                required bool hasNegativeStem,
                required String frequencyTag,
                required String stem,
                required String optionsJson,
                required int correctIndex,
                required String optionExplanationsJson,
                required String trapNote,
                required String bridgeNote,
                required String reference,
                required int sortOrder,
                Value<int> rowid = const Value.absent(),
              }) => McqQuestionsCompanion.insert(
                id: id,
                session: session,
                branch: branch,
                subtopic: subtopic,
                difficulty: difficulty,
                isVignette: isVignette,
                hasNegativeStem: hasNegativeStem,
                frequencyTag: frequencyTag,
                stem: stem,
                optionsJson: optionsJson,
                correctIndex: correctIndex,
                optionExplanationsJson: optionExplanationsJson,
                trapNote: trapNote,
                bridgeNote: bridgeNote,
                reference: reference,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$McqQuestionsTable, McqQuestionRow>(table),
                  BaseReferences<
                    _$TusDatabase,
                    $McqQuestionsTable,
                    McqQuestionRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$McqQuestionsTableProcessedTableManager =
    ProcessedTableManager<
      _$TusDatabase,
      $McqQuestionsTable,
      McqQuestionRow,
      $$McqQuestionsTableFilterComposer,
      $$McqQuestionsTableOrderingComposer,
      $$McqQuestionsTableAnnotationComposer,
      $$McqQuestionsTableCreateCompanionBuilder,
      $$McqQuestionsTableUpdateCompanionBuilder,
      (
        McqQuestionRow,
        BaseReferences<_$TusDatabase, $McqQuestionsTable, McqQuestionRow>,
      ),
      McqQuestionRow,
      PrefetchHooks Function()
    >;
typedef $$FlashcardsTableCreateCompanionBuilder = FlashcardsCompanion Function({
  required String id,
  required String session,
  required String branch,
  required String category,
  required String frequencyTag,
  required String front,
  required String back,
  required String comparisonTip,
  required String reference,
  required int sortOrder,
  Value<int> rowid,
});
typedef $$FlashcardsTableUpdateCompanionBuilder = FlashcardsCompanion Function({
  Value<String> id,
  Value<String> session,
  Value<String> branch,
  Value<String> category,
  Value<String> frequencyTag,
  Value<String> front,
  Value<String> back,
  Value<String> comparisonTip,
  Value<String> reference,
  Value<int> sortOrder,
  Value<int> rowid,
});

class $$FlashcardsTableFilterComposer
    extends Composer<_$TusDatabase, $FlashcardsTable> {
  $$FlashcardsTableFilterComposer({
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

  ColumnFilters<String> get session => $composableBuilder(
    column: $table.session,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get branch => $composableBuilder(
    column: $table.branch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get frequencyTag => $composableBuilder(
    column: $table.frequencyTag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get front => $composableBuilder(
    column: $table.front,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get back => $composableBuilder(
    column: $table.back,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get comparisonTip => $composableBuilder(
    column: $table.comparisonTip,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reference => $composableBuilder(
    column: $table.reference,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FlashcardsTableOrderingComposer
    extends Composer<_$TusDatabase, $FlashcardsTable> {
  $$FlashcardsTableOrderingComposer({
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

  ColumnOrderings<String> get session => $composableBuilder(
    column: $table.session,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get branch => $composableBuilder(
    column: $table.branch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get frequencyTag => $composableBuilder(
    column: $table.frequencyTag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get front => $composableBuilder(
    column: $table.front,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get back => $composableBuilder(
    column: $table.back,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get comparisonTip => $composableBuilder(
    column: $table.comparisonTip,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reference => $composableBuilder(
    column: $table.reference,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FlashcardsTableAnnotationComposer
    extends Composer<_$TusDatabase, $FlashcardsTable> {
  $$FlashcardsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get session =>
      $composableBuilder(column: $table.session, builder: (column) => column);

  GeneratedColumn<String> get branch =>
      $composableBuilder(column: $table.branch, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get frequencyTag => $composableBuilder(
    column: $table.frequencyTag,
    builder: (column) => column,
  );

  GeneratedColumn<String> get front =>
      $composableBuilder(column: $table.front, builder: (column) => column);

  GeneratedColumn<String> get back =>
      $composableBuilder(column: $table.back, builder: (column) => column);

  GeneratedColumn<String> get comparisonTip => $composableBuilder(
    column: $table.comparisonTip,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reference =>
      $composableBuilder(column: $table.reference, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);
}

class $$FlashcardsTableTableManager
    extends
        RootTableManager<
          _$TusDatabase,
          $FlashcardsTable,
          FlashcardRow,
          $$FlashcardsTableFilterComposer,
          $$FlashcardsTableOrderingComposer,
          $$FlashcardsTableAnnotationComposer,
          $$FlashcardsTableCreateCompanionBuilder,
          $$FlashcardsTableUpdateCompanionBuilder,
          (
            FlashcardRow,
            BaseReferences<_$TusDatabase, $FlashcardsTable, FlashcardRow>,
          ),
          FlashcardRow,
          PrefetchHooks Function()
        > {
  $$FlashcardsTableTableManager(_$TusDatabase db, $FlashcardsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FlashcardsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FlashcardsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FlashcardsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> session = const Value.absent(),
                Value<String> branch = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> frequencyTag = const Value.absent(),
                Value<String> front = const Value.absent(),
                Value<String> back = const Value.absent(),
                Value<String> comparisonTip = const Value.absent(),
                Value<String> reference = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FlashcardsCompanion(
                id: id,
                session: session,
                branch: branch,
                category: category,
                frequencyTag: frequencyTag,
                front: front,
                back: back,
                comparisonTip: comparisonTip,
                reference: reference,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String session,
                required String branch,
                required String category,
                required String frequencyTag,
                required String front,
                required String back,
                required String comparisonTip,
                required String reference,
                required int sortOrder,
                Value<int> rowid = const Value.absent(),
              }) => FlashcardsCompanion.insert(
                id: id,
                session: session,
                branch: branch,
                category: category,
                frequencyTag: frequencyTag,
                front: front,
                back: back,
                comparisonTip: comparisonTip,
                reference: reference,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FlashcardsTable, FlashcardRow>(table),
                  BaseReferences<_$TusDatabase, $FlashcardsTable, FlashcardRow>(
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

typedef $$FlashcardsTableProcessedTableManager =
    ProcessedTableManager<
      _$TusDatabase,
      $FlashcardsTable,
      FlashcardRow,
      $$FlashcardsTableFilterComposer,
      $$FlashcardsTableOrderingComposer,
      $$FlashcardsTableAnnotationComposer,
      $$FlashcardsTableCreateCompanionBuilder,
      $$FlashcardsTableUpdateCompanionBuilder,
      (
        FlashcardRow,
        BaseReferences<_$TusDatabase, $FlashcardsTable, FlashcardRow>,
      ),
      FlashcardRow,
      PrefetchHooks Function()
    >;
typedef $$TrueFalseItemsTableCreateCompanionBuilder =
    TrueFalseItemsCompanion Function({
      required String id,
      required String session,
      required String branch,
      Value<String?> subtopic,
      required String statement,
      required bool isTrue,
      required String explanation,
      required String reference,
      required int sortOrder,
      Value<int> rowid,
    });
typedef $$TrueFalseItemsTableUpdateCompanionBuilder =
    TrueFalseItemsCompanion Function({
      Value<String> id,
      Value<String> session,
      Value<String> branch,
      Value<String?> subtopic,
      Value<String> statement,
      Value<bool> isTrue,
      Value<String> explanation,
      Value<String> reference,
      Value<int> sortOrder,
      Value<int> rowid,
    });

class $$TrueFalseItemsTableFilterComposer
    extends Composer<_$TusDatabase, $TrueFalseItemsTable> {
  $$TrueFalseItemsTableFilterComposer({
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

  ColumnFilters<String> get session => $composableBuilder(
    column: $table.session,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get branch => $composableBuilder(
    column: $table.branch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subtopic => $composableBuilder(
    column: $table.subtopic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get statement => $composableBuilder(
    column: $table.statement,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isTrue => $composableBuilder(
    column: $table.isTrue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get explanation => $composableBuilder(
    column: $table.explanation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reference => $composableBuilder(
    column: $table.reference,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TrueFalseItemsTableOrderingComposer
    extends Composer<_$TusDatabase, $TrueFalseItemsTable> {
  $$TrueFalseItemsTableOrderingComposer({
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

  ColumnOrderings<String> get session => $composableBuilder(
    column: $table.session,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get branch => $composableBuilder(
    column: $table.branch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subtopic => $composableBuilder(
    column: $table.subtopic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get statement => $composableBuilder(
    column: $table.statement,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isTrue => $composableBuilder(
    column: $table.isTrue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get explanation => $composableBuilder(
    column: $table.explanation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reference => $composableBuilder(
    column: $table.reference,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TrueFalseItemsTableAnnotationComposer
    extends Composer<_$TusDatabase, $TrueFalseItemsTable> {
  $$TrueFalseItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get session =>
      $composableBuilder(column: $table.session, builder: (column) => column);

  GeneratedColumn<String> get branch =>
      $composableBuilder(column: $table.branch, builder: (column) => column);

  GeneratedColumn<String> get subtopic =>
      $composableBuilder(column: $table.subtopic, builder: (column) => column);

  GeneratedColumn<String> get statement =>
      $composableBuilder(column: $table.statement, builder: (column) => column);

  GeneratedColumn<bool> get isTrue =>
      $composableBuilder(column: $table.isTrue, builder: (column) => column);

  GeneratedColumn<String> get explanation => $composableBuilder(
    column: $table.explanation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reference =>
      $composableBuilder(column: $table.reference, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);
}

class $$TrueFalseItemsTableTableManager
    extends
        RootTableManager<
          _$TusDatabase,
          $TrueFalseItemsTable,
          TrueFalseItemRow,
          $$TrueFalseItemsTableFilterComposer,
          $$TrueFalseItemsTableOrderingComposer,
          $$TrueFalseItemsTableAnnotationComposer,
          $$TrueFalseItemsTableCreateCompanionBuilder,
          $$TrueFalseItemsTableUpdateCompanionBuilder,
          (
            TrueFalseItemRow,
            BaseReferences<
              _$TusDatabase,
              $TrueFalseItemsTable,
              TrueFalseItemRow
            >,
          ),
          TrueFalseItemRow,
          PrefetchHooks Function()
        > {
  $$TrueFalseItemsTableTableManager(
    _$TusDatabase db,
    $TrueFalseItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TrueFalseItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TrueFalseItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TrueFalseItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> session = const Value.absent(),
                Value<String> branch = const Value.absent(),
                Value<String?> subtopic = const Value.absent(),
                Value<String> statement = const Value.absent(),
                Value<bool> isTrue = const Value.absent(),
                Value<String> explanation = const Value.absent(),
                Value<String> reference = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrueFalseItemsCompanion(
                id: id,
                session: session,
                branch: branch,
                subtopic: subtopic,
                statement: statement,
                isTrue: isTrue,
                explanation: explanation,
                reference: reference,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String session,
                required String branch,
                Value<String?> subtopic = const Value.absent(),
                required String statement,
                required bool isTrue,
                required String explanation,
                required String reference,
                required int sortOrder,
                Value<int> rowid = const Value.absent(),
              }) => TrueFalseItemsCompanion.insert(
                id: id,
                session: session,
                branch: branch,
                subtopic: subtopic,
                statement: statement,
                isTrue: isTrue,
                explanation: explanation,
                reference: reference,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TrueFalseItemsTable, TrueFalseItemRow>(table),
                  BaseReferences<
                    _$TusDatabase,
                    $TrueFalseItemsTable,
                    TrueFalseItemRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TrueFalseItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$TusDatabase,
      $TrueFalseItemsTable,
      TrueFalseItemRow,
      $$TrueFalseItemsTableFilterComposer,
      $$TrueFalseItemsTableOrderingComposer,
      $$TrueFalseItemsTableAnnotationComposer,
      $$TrueFalseItemsTableCreateCompanionBuilder,
      $$TrueFalseItemsTableUpdateCompanionBuilder,
      (
        TrueFalseItemRow,
        BaseReferences<_$TusDatabase, $TrueFalseItemsTable, TrueFalseItemRow>,
      ),
      TrueFalseItemRow,
      PrefetchHooks Function()
    >;
typedef $$StudyNotesTableCreateCompanionBuilder = StudyNotesCompanion Function({
  required String id,
  required String session,
  required String branch,
  required String subtopic,
  required String title,
  required int readingMinutes,
  required String frequencyTag,
  required String summaryLead,
  required String keyPointsJson,
  required String confusionsJson,
  required String trapNote,
  required String bridgeNote,
  required String reference,
  required int sortOrder,
  Value<int> rowid,
});
typedef $$StudyNotesTableUpdateCompanionBuilder = StudyNotesCompanion Function({
  Value<String> id,
  Value<String> session,
  Value<String> branch,
  Value<String> subtopic,
  Value<String> title,
  Value<int> readingMinutes,
  Value<String> frequencyTag,
  Value<String> summaryLead,
  Value<String> keyPointsJson,
  Value<String> confusionsJson,
  Value<String> trapNote,
  Value<String> bridgeNote,
  Value<String> reference,
  Value<int> sortOrder,
  Value<int> rowid,
});

class $$StudyNotesTableFilterComposer
    extends Composer<_$TusDatabase, $StudyNotesTable> {
  $$StudyNotesTableFilterComposer({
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

  ColumnFilters<String> get session => $composableBuilder(
    column: $table.session,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get branch => $composableBuilder(
    column: $table.branch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subtopic => $composableBuilder(
    column: $table.subtopic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get readingMinutes => $composableBuilder(
    column: $table.readingMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get frequencyTag => $composableBuilder(
    column: $table.frequencyTag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get summaryLead => $composableBuilder(
    column: $table.summaryLead,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get keyPointsJson => $composableBuilder(
    column: $table.keyPointsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get confusionsJson => $composableBuilder(
    column: $table.confusionsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get trapNote => $composableBuilder(
    column: $table.trapNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bridgeNote => $composableBuilder(
    column: $table.bridgeNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reference => $composableBuilder(
    column: $table.reference,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StudyNotesTableOrderingComposer
    extends Composer<_$TusDatabase, $StudyNotesTable> {
  $$StudyNotesTableOrderingComposer({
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

  ColumnOrderings<String> get session => $composableBuilder(
    column: $table.session,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get branch => $composableBuilder(
    column: $table.branch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subtopic => $composableBuilder(
    column: $table.subtopic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get readingMinutes => $composableBuilder(
    column: $table.readingMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get frequencyTag => $composableBuilder(
    column: $table.frequencyTag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get summaryLead => $composableBuilder(
    column: $table.summaryLead,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get keyPointsJson => $composableBuilder(
    column: $table.keyPointsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get confusionsJson => $composableBuilder(
    column: $table.confusionsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trapNote => $composableBuilder(
    column: $table.trapNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bridgeNote => $composableBuilder(
    column: $table.bridgeNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reference => $composableBuilder(
    column: $table.reference,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StudyNotesTableAnnotationComposer
    extends Composer<_$TusDatabase, $StudyNotesTable> {
  $$StudyNotesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get session =>
      $composableBuilder(column: $table.session, builder: (column) => column);

  GeneratedColumn<String> get branch =>
      $composableBuilder(column: $table.branch, builder: (column) => column);

  GeneratedColumn<String> get subtopic =>
      $composableBuilder(column: $table.subtopic, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get readingMinutes => $composableBuilder(
    column: $table.readingMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get frequencyTag => $composableBuilder(
    column: $table.frequencyTag,
    builder: (column) => column,
  );

  GeneratedColumn<String> get summaryLead => $composableBuilder(
    column: $table.summaryLead,
    builder: (column) => column,
  );

  GeneratedColumn<String> get keyPointsJson => $composableBuilder(
    column: $table.keyPointsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get confusionsJson => $composableBuilder(
    column: $table.confusionsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get trapNote =>
      $composableBuilder(column: $table.trapNote, builder: (column) => column);

  GeneratedColumn<String> get bridgeNote => $composableBuilder(
    column: $table.bridgeNote,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reference =>
      $composableBuilder(column: $table.reference, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);
}

class $$StudyNotesTableTableManager
    extends
        RootTableManager<
          _$TusDatabase,
          $StudyNotesTable,
          StudyNoteRow,
          $$StudyNotesTableFilterComposer,
          $$StudyNotesTableOrderingComposer,
          $$StudyNotesTableAnnotationComposer,
          $$StudyNotesTableCreateCompanionBuilder,
          $$StudyNotesTableUpdateCompanionBuilder,
          (
            StudyNoteRow,
            BaseReferences<_$TusDatabase, $StudyNotesTable, StudyNoteRow>,
          ),
          StudyNoteRow,
          PrefetchHooks Function()
        > {
  $$StudyNotesTableTableManager(_$TusDatabase db, $StudyNotesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StudyNotesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StudyNotesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StudyNotesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> session = const Value.absent(),
                Value<String> branch = const Value.absent(),
                Value<String> subtopic = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> readingMinutes = const Value.absent(),
                Value<String> frequencyTag = const Value.absent(),
                Value<String> summaryLead = const Value.absent(),
                Value<String> keyPointsJson = const Value.absent(),
                Value<String> confusionsJson = const Value.absent(),
                Value<String> trapNote = const Value.absent(),
                Value<String> bridgeNote = const Value.absent(),
                Value<String> reference = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StudyNotesCompanion(
                id: id,
                session: session,
                branch: branch,
                subtopic: subtopic,
                title: title,
                readingMinutes: readingMinutes,
                frequencyTag: frequencyTag,
                summaryLead: summaryLead,
                keyPointsJson: keyPointsJson,
                confusionsJson: confusionsJson,
                trapNote: trapNote,
                bridgeNote: bridgeNote,
                reference: reference,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String session,
                required String branch,
                required String subtopic,
                required String title,
                required int readingMinutes,
                required String frequencyTag,
                required String summaryLead,
                required String keyPointsJson,
                required String confusionsJson,
                required String trapNote,
                required String bridgeNote,
                required String reference,
                required int sortOrder,
                Value<int> rowid = const Value.absent(),
              }) => StudyNotesCompanion.insert(
                id: id,
                session: session,
                branch: branch,
                subtopic: subtopic,
                title: title,
                readingMinutes: readingMinutes,
                frequencyTag: frequencyTag,
                summaryLead: summaryLead,
                keyPointsJson: keyPointsJson,
                confusionsJson: confusionsJson,
                trapNote: trapNote,
                bridgeNote: bridgeNote,
                reference: reference,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StudyNotesTable, StudyNoteRow>(table),
                  BaseReferences<_$TusDatabase, $StudyNotesTable, StudyNoteRow>(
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

typedef $$StudyNotesTableProcessedTableManager =
    ProcessedTableManager<
      _$TusDatabase,
      $StudyNotesTable,
      StudyNoteRow,
      $$StudyNotesTableFilterComposer,
      $$StudyNotesTableOrderingComposer,
      $$StudyNotesTableAnnotationComposer,
      $$StudyNotesTableCreateCompanionBuilder,
      $$StudyNotesTableUpdateCompanionBuilder,
      (
        StudyNoteRow,
        BaseReferences<_$TusDatabase, $StudyNotesTable, StudyNoteRow>,
      ),
      StudyNoteRow,
      PrefetchHooks Function()
    >;
typedef $$McqAttemptsTableCreateCompanionBuilder =
    McqAttemptsCompanion Function({
      required String questionId,
      required int selectedIndex,
      required bool isCorrect,
      required int eliminatedCount,
      required int secondsSpent,
      Value<String?> autopsyType,
      required int answeredAt,
      Value<int> rowid,
    });
typedef $$McqAttemptsTableUpdateCompanionBuilder =
    McqAttemptsCompanion Function({
      Value<String> questionId,
      Value<int> selectedIndex,
      Value<bool> isCorrect,
      Value<int> eliminatedCount,
      Value<int> secondsSpent,
      Value<String?> autopsyType,
      Value<int> answeredAt,
      Value<int> rowid,
    });

class $$McqAttemptsTableFilterComposer
    extends Composer<_$TusDatabase, $McqAttemptsTable> {
  $$McqAttemptsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get questionId => $composableBuilder(
    column: $table.questionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get selectedIndex => $composableBuilder(
    column: $table.selectedIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCorrect => $composableBuilder(
    column: $table.isCorrect,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get eliminatedCount => $composableBuilder(
    column: $table.eliminatedCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get secondsSpent => $composableBuilder(
    column: $table.secondsSpent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get autopsyType => $composableBuilder(
    column: $table.autopsyType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get answeredAt => $composableBuilder(
    column: $table.answeredAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$McqAttemptsTableOrderingComposer
    extends Composer<_$TusDatabase, $McqAttemptsTable> {
  $$McqAttemptsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get questionId => $composableBuilder(
    column: $table.questionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get selectedIndex => $composableBuilder(
    column: $table.selectedIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCorrect => $composableBuilder(
    column: $table.isCorrect,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get eliminatedCount => $composableBuilder(
    column: $table.eliminatedCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get secondsSpent => $composableBuilder(
    column: $table.secondsSpent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get autopsyType => $composableBuilder(
    column: $table.autopsyType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get answeredAt => $composableBuilder(
    column: $table.answeredAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$McqAttemptsTableAnnotationComposer
    extends Composer<_$TusDatabase, $McqAttemptsTable> {
  $$McqAttemptsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get questionId => $composableBuilder(
    column: $table.questionId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get selectedIndex => $composableBuilder(
    column: $table.selectedIndex,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCorrect =>
      $composableBuilder(column: $table.isCorrect, builder: (column) => column);

  GeneratedColumn<int> get eliminatedCount => $composableBuilder(
    column: $table.eliminatedCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get secondsSpent => $composableBuilder(
    column: $table.secondsSpent,
    builder: (column) => column,
  );

  GeneratedColumn<String> get autopsyType => $composableBuilder(
    column: $table.autopsyType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get answeredAt => $composableBuilder(
    column: $table.answeredAt,
    builder: (column) => column,
  );
}

class $$McqAttemptsTableTableManager
    extends
        RootTableManager<
          _$TusDatabase,
          $McqAttemptsTable,
          McqAttemptRow,
          $$McqAttemptsTableFilterComposer,
          $$McqAttemptsTableOrderingComposer,
          $$McqAttemptsTableAnnotationComposer,
          $$McqAttemptsTableCreateCompanionBuilder,
          $$McqAttemptsTableUpdateCompanionBuilder,
          (
            McqAttemptRow,
            BaseReferences<_$TusDatabase, $McqAttemptsTable, McqAttemptRow>,
          ),
          McqAttemptRow,
          PrefetchHooks Function()
        > {
  $$McqAttemptsTableTableManager(_$TusDatabase db, $McqAttemptsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$McqAttemptsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$McqAttemptsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$McqAttemptsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> questionId = const Value.absent(),
                Value<int> selectedIndex = const Value.absent(),
                Value<bool> isCorrect = const Value.absent(),
                Value<int> eliminatedCount = const Value.absent(),
                Value<int> secondsSpent = const Value.absent(),
                Value<String?> autopsyType = const Value.absent(),
                Value<int> answeredAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => McqAttemptsCompanion(
                questionId: questionId,
                selectedIndex: selectedIndex,
                isCorrect: isCorrect,
                eliminatedCount: eliminatedCount,
                secondsSpent: secondsSpent,
                autopsyType: autopsyType,
                answeredAt: answeredAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String questionId,
                required int selectedIndex,
                required bool isCorrect,
                required int eliminatedCount,
                required int secondsSpent,
                Value<String?> autopsyType = const Value.absent(),
                required int answeredAt,
                Value<int> rowid = const Value.absent(),
              }) => McqAttemptsCompanion.insert(
                questionId: questionId,
                selectedIndex: selectedIndex,
                isCorrect: isCorrect,
                eliminatedCount: eliminatedCount,
                secondsSpent: secondsSpent,
                autopsyType: autopsyType,
                answeredAt: answeredAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$McqAttemptsTable, McqAttemptRow>(table),
                  BaseReferences<
                    _$TusDatabase,
                    $McqAttemptsTable,
                    McqAttemptRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$McqAttemptsTableProcessedTableManager =
    ProcessedTableManager<
      _$TusDatabase,
      $McqAttemptsTable,
      McqAttemptRow,
      $$McqAttemptsTableFilterComposer,
      $$McqAttemptsTableOrderingComposer,
      $$McqAttemptsTableAnnotationComposer,
      $$McqAttemptsTableCreateCompanionBuilder,
      $$McqAttemptsTableUpdateCompanionBuilder,
      (
        McqAttemptRow,
        BaseReferences<_$TusDatabase, $McqAttemptsTable, McqAttemptRow>,
      ),
      McqAttemptRow,
      PrefetchHooks Function()
    >;
typedef $$McqAttemptLogTableCreateCompanionBuilder =
    McqAttemptLogCompanion Function({
      Value<int> id,
      required String questionId,
      required int selectedIndex,
      required bool isCorrect,
      required int eliminatedCount,
      required int secondsSpent,
      required int answeredAt,
    });
typedef $$McqAttemptLogTableUpdateCompanionBuilder =
    McqAttemptLogCompanion Function({
      Value<int> id,
      Value<String> questionId,
      Value<int> selectedIndex,
      Value<bool> isCorrect,
      Value<int> eliminatedCount,
      Value<int> secondsSpent,
      Value<int> answeredAt,
    });

class $$McqAttemptLogTableFilterComposer
    extends Composer<_$TusDatabase, $McqAttemptLogTable> {
  $$McqAttemptLogTableFilterComposer({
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

  ColumnFilters<String> get questionId => $composableBuilder(
    column: $table.questionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get selectedIndex => $composableBuilder(
    column: $table.selectedIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCorrect => $composableBuilder(
    column: $table.isCorrect,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get eliminatedCount => $composableBuilder(
    column: $table.eliminatedCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get secondsSpent => $composableBuilder(
    column: $table.secondsSpent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get answeredAt => $composableBuilder(
    column: $table.answeredAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$McqAttemptLogTableOrderingComposer
    extends Composer<_$TusDatabase, $McqAttemptLogTable> {
  $$McqAttemptLogTableOrderingComposer({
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

  ColumnOrderings<String> get questionId => $composableBuilder(
    column: $table.questionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get selectedIndex => $composableBuilder(
    column: $table.selectedIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCorrect => $composableBuilder(
    column: $table.isCorrect,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get eliminatedCount => $composableBuilder(
    column: $table.eliminatedCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get secondsSpent => $composableBuilder(
    column: $table.secondsSpent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get answeredAt => $composableBuilder(
    column: $table.answeredAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$McqAttemptLogTableAnnotationComposer
    extends Composer<_$TusDatabase, $McqAttemptLogTable> {
  $$McqAttemptLogTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get questionId => $composableBuilder(
    column: $table.questionId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get selectedIndex => $composableBuilder(
    column: $table.selectedIndex,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCorrect =>
      $composableBuilder(column: $table.isCorrect, builder: (column) => column);

  GeneratedColumn<int> get eliminatedCount => $composableBuilder(
    column: $table.eliminatedCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get secondsSpent => $composableBuilder(
    column: $table.secondsSpent,
    builder: (column) => column,
  );

  GeneratedColumn<int> get answeredAt => $composableBuilder(
    column: $table.answeredAt,
    builder: (column) => column,
  );
}

class $$McqAttemptLogTableTableManager
    extends
        RootTableManager<
          _$TusDatabase,
          $McqAttemptLogTable,
          McqAttemptLogRow,
          $$McqAttemptLogTableFilterComposer,
          $$McqAttemptLogTableOrderingComposer,
          $$McqAttemptLogTableAnnotationComposer,
          $$McqAttemptLogTableCreateCompanionBuilder,
          $$McqAttemptLogTableUpdateCompanionBuilder,
          (
            McqAttemptLogRow,
            BaseReferences<
              _$TusDatabase,
              $McqAttemptLogTable,
              McqAttemptLogRow
            >,
          ),
          McqAttemptLogRow,
          PrefetchHooks Function()
        > {
  $$McqAttemptLogTableTableManager(_$TusDatabase db, $McqAttemptLogTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$McqAttemptLogTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$McqAttemptLogTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$McqAttemptLogTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> questionId = const Value.absent(),
                Value<int> selectedIndex = const Value.absent(),
                Value<bool> isCorrect = const Value.absent(),
                Value<int> eliminatedCount = const Value.absent(),
                Value<int> secondsSpent = const Value.absent(),
                Value<int> answeredAt = const Value.absent(),
              }) => McqAttemptLogCompanion(
                id: id,
                questionId: questionId,
                selectedIndex: selectedIndex,
                isCorrect: isCorrect,
                eliminatedCount: eliminatedCount,
                secondsSpent: secondsSpent,
                answeredAt: answeredAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String questionId,
                required int selectedIndex,
                required bool isCorrect,
                required int eliminatedCount,
                required int secondsSpent,
                required int answeredAt,
              }) => McqAttemptLogCompanion.insert(
                id: id,
                questionId: questionId,
                selectedIndex: selectedIndex,
                isCorrect: isCorrect,
                eliminatedCount: eliminatedCount,
                secondsSpent: secondsSpent,
                answeredAt: answeredAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$McqAttemptLogTable, McqAttemptLogRow>(table),
                  BaseReferences<
                    _$TusDatabase,
                    $McqAttemptLogTable,
                    McqAttemptLogRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$McqAttemptLogTableProcessedTableManager =
    ProcessedTableManager<
      _$TusDatabase,
      $McqAttemptLogTable,
      McqAttemptLogRow,
      $$McqAttemptLogTableFilterComposer,
      $$McqAttemptLogTableOrderingComposer,
      $$McqAttemptLogTableAnnotationComposer,
      $$McqAttemptLogTableCreateCompanionBuilder,
      $$McqAttemptLogTableUpdateCompanionBuilder,
      (
        McqAttemptLogRow,
        BaseReferences<_$TusDatabase, $McqAttemptLogTable, McqAttemptLogRow>,
      ),
      McqAttemptLogRow,
      PrefetchHooks Function()
    >;
typedef $$CardReviewsTableCreateCompanionBuilder =
    CardReviewsCompanion Function({
      required String cardId,
      required int reps,
      required double stabilityDays,
      required String lastRating,
      required int dueAt,
      required int reviewedAt,
      Value<int> rowid,
    });
typedef $$CardReviewsTableUpdateCompanionBuilder =
    CardReviewsCompanion Function({
      Value<String> cardId,
      Value<int> reps,
      Value<double> stabilityDays,
      Value<String> lastRating,
      Value<int> dueAt,
      Value<int> reviewedAt,
      Value<int> rowid,
    });

class $$CardReviewsTableFilterComposer
    extends Composer<_$TusDatabase, $CardReviewsTable> {
  $$CardReviewsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get cardId => $composableBuilder(
    column: $table.cardId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reps => $composableBuilder(
    column: $table.reps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get stabilityDays => $composableBuilder(
    column: $table.stabilityDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastRating => $composableBuilder(
    column: $table.lastRating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reviewedAt => $composableBuilder(
    column: $table.reviewedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CardReviewsTableOrderingComposer
    extends Composer<_$TusDatabase, $CardReviewsTable> {
  $$CardReviewsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get cardId => $composableBuilder(
    column: $table.cardId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reps => $composableBuilder(
    column: $table.reps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get stabilityDays => $composableBuilder(
    column: $table.stabilityDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastRating => $composableBuilder(
    column: $table.lastRating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reviewedAt => $composableBuilder(
    column: $table.reviewedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CardReviewsTableAnnotationComposer
    extends Composer<_$TusDatabase, $CardReviewsTable> {
  $$CardReviewsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get cardId =>
      $composableBuilder(column: $table.cardId, builder: (column) => column);

  GeneratedColumn<int> get reps =>
      $composableBuilder(column: $table.reps, builder: (column) => column);

  GeneratedColumn<double> get stabilityDays => $composableBuilder(
    column: $table.stabilityDays,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastRating => $composableBuilder(
    column: $table.lastRating,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dueAt =>
      $composableBuilder(column: $table.dueAt, builder: (column) => column);

  GeneratedColumn<int> get reviewedAt => $composableBuilder(
    column: $table.reviewedAt,
    builder: (column) => column,
  );
}

class $$CardReviewsTableTableManager
    extends
        RootTableManager<
          _$TusDatabase,
          $CardReviewsTable,
          CardReviewRow,
          $$CardReviewsTableFilterComposer,
          $$CardReviewsTableOrderingComposer,
          $$CardReviewsTableAnnotationComposer,
          $$CardReviewsTableCreateCompanionBuilder,
          $$CardReviewsTableUpdateCompanionBuilder,
          (
            CardReviewRow,
            BaseReferences<_$TusDatabase, $CardReviewsTable, CardReviewRow>,
          ),
          CardReviewRow,
          PrefetchHooks Function()
        > {
  $$CardReviewsTableTableManager(_$TusDatabase db, $CardReviewsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CardReviewsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CardReviewsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CardReviewsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> cardId = const Value.absent(),
                Value<int> reps = const Value.absent(),
                Value<double> stabilityDays = const Value.absent(),
                Value<String> lastRating = const Value.absent(),
                Value<int> dueAt = const Value.absent(),
                Value<int> reviewedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CardReviewsCompanion(
                cardId: cardId,
                reps: reps,
                stabilityDays: stabilityDays,
                lastRating: lastRating,
                dueAt: dueAt,
                reviewedAt: reviewedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String cardId,
                required int reps,
                required double stabilityDays,
                required String lastRating,
                required int dueAt,
                required int reviewedAt,
                Value<int> rowid = const Value.absent(),
              }) => CardReviewsCompanion.insert(
                cardId: cardId,
                reps: reps,
                stabilityDays: stabilityDays,
                lastRating: lastRating,
                dueAt: dueAt,
                reviewedAt: reviewedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CardReviewsTable, CardReviewRow>(table),
                  BaseReferences<
                    _$TusDatabase,
                    $CardReviewsTable,
                    CardReviewRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CardReviewsTableProcessedTableManager =
    ProcessedTableManager<
      _$TusDatabase,
      $CardReviewsTable,
      CardReviewRow,
      $$CardReviewsTableFilterComposer,
      $$CardReviewsTableOrderingComposer,
      $$CardReviewsTableAnnotationComposer,
      $$CardReviewsTableCreateCompanionBuilder,
      $$CardReviewsTableUpdateCompanionBuilder,
      (
        CardReviewRow,
        BaseReferences<_$TusDatabase, $CardReviewsTable, CardReviewRow>,
      ),
      CardReviewRow,
      PrefetchHooks Function()
    >;
typedef $$TfResultsTableCreateCompanionBuilder = TfResultsCompanion Function({
  required String itemId,
  required bool isCorrect,
  Value<int?> secondsSpent,
  required int answeredAt,
  Value<int> rowid,
});
typedef $$TfResultsTableUpdateCompanionBuilder = TfResultsCompanion Function({
  Value<String> itemId,
  Value<bool> isCorrect,
  Value<int?> secondsSpent,
  Value<int> answeredAt,
  Value<int> rowid,
});

class $$TfResultsTableFilterComposer
    extends Composer<_$TusDatabase, $TfResultsTable> {
  $$TfResultsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCorrect => $composableBuilder(
    column: $table.isCorrect,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get secondsSpent => $composableBuilder(
    column: $table.secondsSpent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get answeredAt => $composableBuilder(
    column: $table.answeredAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TfResultsTableOrderingComposer
    extends Composer<_$TusDatabase, $TfResultsTable> {
  $$TfResultsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCorrect => $composableBuilder(
    column: $table.isCorrect,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get secondsSpent => $composableBuilder(
    column: $table.secondsSpent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get answeredAt => $composableBuilder(
    column: $table.answeredAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TfResultsTableAnnotationComposer
    extends Composer<_$TusDatabase, $TfResultsTable> {
  $$TfResultsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<bool> get isCorrect =>
      $composableBuilder(column: $table.isCorrect, builder: (column) => column);

  GeneratedColumn<int> get secondsSpent => $composableBuilder(
    column: $table.secondsSpent,
    builder: (column) => column,
  );

  GeneratedColumn<int> get answeredAt => $composableBuilder(
    column: $table.answeredAt,
    builder: (column) => column,
  );
}

class $$TfResultsTableTableManager
    extends
        RootTableManager<
          _$TusDatabase,
          $TfResultsTable,
          TfResultRow,
          $$TfResultsTableFilterComposer,
          $$TfResultsTableOrderingComposer,
          $$TfResultsTableAnnotationComposer,
          $$TfResultsTableCreateCompanionBuilder,
          $$TfResultsTableUpdateCompanionBuilder,
          (
            TfResultRow,
            BaseReferences<_$TusDatabase, $TfResultsTable, TfResultRow>,
          ),
          TfResultRow,
          PrefetchHooks Function()
        > {
  $$TfResultsTableTableManager(_$TusDatabase db, $TfResultsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TfResultsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TfResultsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TfResultsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> itemId = const Value.absent(),
                Value<bool> isCorrect = const Value.absent(),
                Value<int?> secondsSpent = const Value.absent(),
                Value<int> answeredAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TfResultsCompanion(
                itemId: itemId,
                isCorrect: isCorrect,
                secondsSpent: secondsSpent,
                answeredAt: answeredAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String itemId,
                required bool isCorrect,
                Value<int?> secondsSpent = const Value.absent(),
                required int answeredAt,
                Value<int> rowid = const Value.absent(),
              }) => TfResultsCompanion.insert(
                itemId: itemId,
                isCorrect: isCorrect,
                secondsSpent: secondsSpent,
                answeredAt: answeredAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TfResultsTable, TfResultRow>(table),
                  BaseReferences<_$TusDatabase, $TfResultsTable, TfResultRow>(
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

typedef $$TfResultsTableProcessedTableManager =
    ProcessedTableManager<
      _$TusDatabase,
      $TfResultsTable,
      TfResultRow,
      $$TfResultsTableFilterComposer,
      $$TfResultsTableOrderingComposer,
      $$TfResultsTableAnnotationComposer,
      $$TfResultsTableCreateCompanionBuilder,
      $$TfResultsTableUpdateCompanionBuilder,
      (
        TfResultRow,
        BaseReferences<_$TusDatabase, $TfResultsTable, TfResultRow>,
      ),
      TfResultRow,
      PrefetchHooks Function()
    >;
typedef $$ReadNotesTableCreateCompanionBuilder = ReadNotesCompanion Function({
  required String noteId,
  required int readAt,
  Value<int> rowid,
});
typedef $$ReadNotesTableUpdateCompanionBuilder = ReadNotesCompanion Function({
  Value<String> noteId,
  Value<int> readAt,
  Value<int> rowid,
});

class $$ReadNotesTableFilterComposer
    extends Composer<_$TusDatabase, $ReadNotesTable> {
  $$ReadNotesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get noteId => $composableBuilder(
    column: $table.noteId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get readAt => $composableBuilder(
    column: $table.readAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReadNotesTableOrderingComposer
    extends Composer<_$TusDatabase, $ReadNotesTable> {
  $$ReadNotesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get noteId => $composableBuilder(
    column: $table.noteId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get readAt => $composableBuilder(
    column: $table.readAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReadNotesTableAnnotationComposer
    extends Composer<_$TusDatabase, $ReadNotesTable> {
  $$ReadNotesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get noteId =>
      $composableBuilder(column: $table.noteId, builder: (column) => column);

  GeneratedColumn<int> get readAt =>
      $composableBuilder(column: $table.readAt, builder: (column) => column);
}

class $$ReadNotesTableTableManager
    extends
        RootTableManager<
          _$TusDatabase,
          $ReadNotesTable,
          ReadNoteRow,
          $$ReadNotesTableFilterComposer,
          $$ReadNotesTableOrderingComposer,
          $$ReadNotesTableAnnotationComposer,
          $$ReadNotesTableCreateCompanionBuilder,
          $$ReadNotesTableUpdateCompanionBuilder,
          (
            ReadNoteRow,
            BaseReferences<_$TusDatabase, $ReadNotesTable, ReadNoteRow>,
          ),
          ReadNoteRow,
          PrefetchHooks Function()
        > {
  $$ReadNotesTableTableManager(_$TusDatabase db, $ReadNotesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReadNotesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReadNotesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReadNotesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> noteId = const Value.absent(),
                Value<int> readAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReadNotesCompanion(
                noteId: noteId,
                readAt: readAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String noteId,
                required int readAt,
                Value<int> rowid = const Value.absent(),
              }) => ReadNotesCompanion.insert(
                noteId: noteId,
                readAt: readAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReadNotesTable, ReadNoteRow>(table),
                  BaseReferences<_$TusDatabase, $ReadNotesTable, ReadNoteRow>(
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

typedef $$ReadNotesTableProcessedTableManager =
    ProcessedTableManager<
      _$TusDatabase,
      $ReadNotesTable,
      ReadNoteRow,
      $$ReadNotesTableFilterComposer,
      $$ReadNotesTableOrderingComposer,
      $$ReadNotesTableAnnotationComposer,
      $$ReadNotesTableCreateCompanionBuilder,
      $$ReadNotesTableUpdateCompanionBuilder,
      (
        ReadNoteRow,
        BaseReferences<_$TusDatabase, $ReadNotesTable, ReadNoteRow>,
      ),
      ReadNoteRow,
      PrefetchHooks Function()
    >;

class $TusDatabaseManager {
  final _$TusDatabase _db;
  $TusDatabaseManager(this._db);
  $$ContentMetaTableTableManager get contentMeta =>
      $$ContentMetaTableTableManager(_db, _db.contentMeta);
  $$McqQuestionsTableTableManager get mcqQuestions =>
      $$McqQuestionsTableTableManager(_db, _db.mcqQuestions);
  $$FlashcardsTableTableManager get flashcards =>
      $$FlashcardsTableTableManager(_db, _db.flashcards);
  $$TrueFalseItemsTableTableManager get trueFalseItems =>
      $$TrueFalseItemsTableTableManager(_db, _db.trueFalseItems);
  $$StudyNotesTableTableManager get studyNotes =>
      $$StudyNotesTableTableManager(_db, _db.studyNotes);
  $$McqAttemptsTableTableManager get mcqAttempts =>
      $$McqAttemptsTableTableManager(_db, _db.mcqAttempts);
  $$McqAttemptLogTableTableManager get mcqAttemptLog =>
      $$McqAttemptLogTableTableManager(_db, _db.mcqAttemptLog);
  $$CardReviewsTableTableManager get cardReviews =>
      $$CardReviewsTableTableManager(_db, _db.cardReviews);
  $$TfResultsTableTableManager get tfResults =>
      $$TfResultsTableTableManager(_db, _db.tfResults);
  $$ReadNotesTableTableManager get readNotes =>
      $$ReadNotesTableTableManager(_db, _db.readNotes);
}
