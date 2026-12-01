// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CalendarEntriesTable extends CalendarEntries
    with TableInfo<$CalendarEntriesTable, CalendarEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CalendarEntriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _localPathMeta = const VerificationMeta(
    'localPath',
  );
  @override
  late final GeneratedColumn<String> localPath = GeneratedColumn<String>(
    'local_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _originalNameMeta = const VerificationMeta(
    'originalName',
  );
  @override
  late final GeneratedColumn<String> originalName = GeneratedColumn<String>(
    'original_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _extensionMeta = const VerificationMeta(
    'extension',
  );
  @override
  late final GeneratedColumn<String> extension = GeneratedColumn<String>(
    'extension',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reminderMinutesMeta = const VerificationMeta(
    'reminderMinutes',
  );
  @override
  late final GeneratedColumn<int> reminderMinutes = GeneratedColumn<int>(
    'reminder_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reminderAtMeta = const VerificationMeta(
    'reminderAt',
  );
  @override
  late final GeneratedColumn<DateTime> reminderAt = GeneratedColumn<DateTime>(
    'reminder_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _backendNoteIdMeta = const VerificationMeta(
    'backendNoteId',
  );
  @override
  late final GeneratedColumn<String> backendNoteId = GeneratedColumn<String>(
    'backend_note_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleAudioPathMeta = const VerificationMeta(
    'titleAudioPath',
  );
  @override
  late final GeneratedColumn<String> titleAudioPath = GeneratedColumn<String>(
    'title_audio_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lifecycleMeta = const VerificationMeta(
    'lifecycle',
  );
  @override
  late final GeneratedColumn<String> lifecycle = GeneratedColumn<String>(
    'lifecycle',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('one_time'),
  );
  static const VerificationMeta _recurrenceRuleMeta = const VerificationMeta(
    'recurrenceRule',
  );
  @override
  late final GeneratedColumn<String> recurrenceRule = GeneratedColumn<String>(
    'recurrence_rule',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isCompletedMeta = const VerificationMeta(
    'isCompleted',
  );
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
    'is_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _remoteConfirmedMeta = const VerificationMeta(
    'remoteConfirmed',
  );
  @override
  late final GeneratedColumn<bool> remoteConfirmed = GeneratedColumn<bool>(
    'remote_confirmed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("remote_confirmed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _pendingUploadMeta = const VerificationMeta(
    'pendingUpload',
  );
  @override
  late final GeneratedColumn<bool> pendingUpload = GeneratedColumn<bool>(
    'pending_upload',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pending_upload" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    localPath,
    originalName,
    extension,
    type,
    date,
    reminderMinutes,
    reminderAt,
    title,
    backendNoteId,
    titleAudioPath,
    lifecycle,
    recurrenceRule,
    isCompleted,
    remoteConfirmed,
    pendingUpload,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'calendar_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<CalendarEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('local_path')) {
      context.handle(
        _localPathMeta,
        localPath.isAcceptableOrUnknown(data['local_path']!, _localPathMeta),
      );
    } else if (isInserting) {
      context.missing(_localPathMeta);
    }
    if (data.containsKey('original_name')) {
      context.handle(
        _originalNameMeta,
        originalName.isAcceptableOrUnknown(
          data['original_name']!,
          _originalNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_originalNameMeta);
    }
    if (data.containsKey('extension')) {
      context.handle(
        _extensionMeta,
        extension.isAcceptableOrUnknown(data['extension']!, _extensionMeta),
      );
    } else if (isInserting) {
      context.missing(_extensionMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('reminder_minutes')) {
      context.handle(
        _reminderMinutesMeta,
        reminderMinutes.isAcceptableOrUnknown(
          data['reminder_minutes']!,
          _reminderMinutesMeta,
        ),
      );
    }
    if (data.containsKey('reminder_at')) {
      context.handle(
        _reminderAtMeta,
        reminderAt.isAcceptableOrUnknown(data['reminder_at']!, _reminderAtMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('backend_note_id')) {
      context.handle(
        _backendNoteIdMeta,
        backendNoteId.isAcceptableOrUnknown(
          data['backend_note_id']!,
          _backendNoteIdMeta,
        ),
      );
    }
    if (data.containsKey('title_audio_path')) {
      context.handle(
        _titleAudioPathMeta,
        titleAudioPath.isAcceptableOrUnknown(
          data['title_audio_path']!,
          _titleAudioPathMeta,
        ),
      );
    }
    if (data.containsKey('lifecycle')) {
      context.handle(
        _lifecycleMeta,
        lifecycle.isAcceptableOrUnknown(data['lifecycle']!, _lifecycleMeta),
      );
    }
    if (data.containsKey('recurrence_rule')) {
      context.handle(
        _recurrenceRuleMeta,
        recurrenceRule.isAcceptableOrUnknown(
          data['recurrence_rule']!,
          _recurrenceRuleMeta,
        ),
      );
    }
    if (data.containsKey('is_completed')) {
      context.handle(
        _isCompletedMeta,
        isCompleted.isAcceptableOrUnknown(
          data['is_completed']!,
          _isCompletedMeta,
        ),
      );
    }
    if (data.containsKey('remote_confirmed')) {
      context.handle(
        _remoteConfirmedMeta,
        remoteConfirmed.isAcceptableOrUnknown(
          data['remote_confirmed']!,
          _remoteConfirmedMeta,
        ),
      );
    }
    if (data.containsKey('pending_upload')) {
      context.handle(
        _pendingUploadMeta,
        pendingUpload.isAcceptableOrUnknown(
          data['pending_upload']!,
          _pendingUploadMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CalendarEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CalendarEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      localPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_path'],
      )!,
      originalName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}original_name'],
      )!,
      extension: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}extension'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      reminderMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_minutes'],
      ),
      reminderAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}reminder_at'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      ),
      backendNoteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}backend_note_id'],
      ),
      titleAudioPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_audio_path'],
      ),
      lifecycle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lifecycle'],
      )!,
      recurrenceRule: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recurrence_rule'],
      ),
      isCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_completed'],
      )!,
      remoteConfirmed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}remote_confirmed'],
      )!,
      pendingUpload: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pending_upload'],
      )!,
    );
  }

  @override
  $CalendarEntriesTable createAlias(String alias) {
    return $CalendarEntriesTable(attachedDatabase, alias);
  }
}

class CalendarEntry extends DataClass implements Insertable<CalendarEntry> {
  final int id;
  final String localPath;
  final String originalName;
  final String extension;
  final String type;
  final DateTime date;
  final int? reminderMinutes;

  /// Когда должно сработать напоминание (для цвета бейджа на календаре).
  final DateTime? reminderAt;
  final String? title;

  /// Id заметки на бэкенде (для синхронизации с API).
  final String? backendNoteId;

  /// Локальный путь к аудио-заголовку (title audio).
  final String? titleAudioPath;

  /// Жизненный цикл: 'one_time' | 'recurring'.
  final String lifecycle;

  /// Правило повторения: null | 'FREQ=YEARLY' | 'FREQ=MONTHLY' | 'FREQ=WEEKLY' | 'FREQ=MONTHLY;INTERVAL=3'.
  final String? recurrenceRule;

  /// Автоматически завершена (для one_time после даты).
  final bool isCompleted;

  /// Сервер подтвердил, что заметка [backendNoteId] есть в аккаунте: она
  /// пришла в синхронизации или создана этим телефоном. Удалять локально,
  /// когда заметка пропала с сервера, можно только такие записи — старые
  /// импорты по ссылке хранят id чужой заметки.
  final bool remoteConfirmed;

  /// Заметка создана на телефоне и ещё не дошла до сервера: отправка
  /// повторяется при каждой синхронизации.
  final bool pendingUpload;
  const CalendarEntry({
    required this.id,
    required this.localPath,
    required this.originalName,
    required this.extension,
    required this.type,
    required this.date,
    this.reminderMinutes,
    this.reminderAt,
    this.title,
    this.backendNoteId,
    this.titleAudioPath,
    required this.lifecycle,
    this.recurrenceRule,
    required this.isCompleted,
    required this.remoteConfirmed,
    required this.pendingUpload,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['local_path'] = Variable<String>(localPath);
    map['original_name'] = Variable<String>(originalName);
    map['extension'] = Variable<String>(extension);
    map['type'] = Variable<String>(type);
    map['date'] = Variable<DateTime>(date);
    if (!nullToAbsent || reminderMinutes != null) {
      map['reminder_minutes'] = Variable<int>(reminderMinutes);
    }
    if (!nullToAbsent || reminderAt != null) {
      map['reminder_at'] = Variable<DateTime>(reminderAt);
    }
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    if (!nullToAbsent || backendNoteId != null) {
      map['backend_note_id'] = Variable<String>(backendNoteId);
    }
    if (!nullToAbsent || titleAudioPath != null) {
      map['title_audio_path'] = Variable<String>(titleAudioPath);
    }
    map['lifecycle'] = Variable<String>(lifecycle);
    if (!nullToAbsent || recurrenceRule != null) {
      map['recurrence_rule'] = Variable<String>(recurrenceRule);
    }
    map['is_completed'] = Variable<bool>(isCompleted);
    map['remote_confirmed'] = Variable<bool>(remoteConfirmed);
    map['pending_upload'] = Variable<bool>(pendingUpload);
    return map;
  }

  CalendarEntriesCompanion toCompanion(bool nullToAbsent) {
    return CalendarEntriesCompanion(
      id: Value(id),
      localPath: Value(localPath),
      originalName: Value(originalName),
      extension: Value(extension),
      type: Value(type),
      date: Value(date),
      reminderMinutes: reminderMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(reminderMinutes),
      reminderAt: reminderAt == null && nullToAbsent
          ? const Value.absent()
          : Value(reminderAt),
      title: title == null && nullToAbsent
          ? const Value.absent()
          : Value(title),
      backendNoteId: backendNoteId == null && nullToAbsent
          ? const Value.absent()
          : Value(backendNoteId),
      titleAudioPath: titleAudioPath == null && nullToAbsent
          ? const Value.absent()
          : Value(titleAudioPath),
      lifecycle: Value(lifecycle),
      recurrenceRule: recurrenceRule == null && nullToAbsent
          ? const Value.absent()
          : Value(recurrenceRule),
      isCompleted: Value(isCompleted),
      remoteConfirmed: Value(remoteConfirmed),
      pendingUpload: Value(pendingUpload),
    );
  }

  factory CalendarEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CalendarEntry(
      id: serializer.fromJson<int>(json['id']),
      localPath: serializer.fromJson<String>(json['localPath']),
      originalName: serializer.fromJson<String>(json['originalName']),
      extension: serializer.fromJson<String>(json['extension']),
      type: serializer.fromJson<String>(json['type']),
      date: serializer.fromJson<DateTime>(json['date']),
      reminderMinutes: serializer.fromJson<int?>(json['reminderMinutes']),
      reminderAt: serializer.fromJson<DateTime?>(json['reminderAt']),
      title: serializer.fromJson<String?>(json['title']),
      backendNoteId: serializer.fromJson<String?>(json['backendNoteId']),
      titleAudioPath: serializer.fromJson<String?>(json['titleAudioPath']),
      lifecycle: serializer.fromJson<String>(json['lifecycle']),
      recurrenceRule: serializer.fromJson<String?>(json['recurrenceRule']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
      remoteConfirmed: serializer.fromJson<bool>(json['remoteConfirmed']),
      pendingUpload: serializer.fromJson<bool>(json['pendingUpload']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'localPath': serializer.toJson<String>(localPath),
      'originalName': serializer.toJson<String>(originalName),
      'extension': serializer.toJson<String>(extension),
      'type': serializer.toJson<String>(type),
      'date': serializer.toJson<DateTime>(date),
      'reminderMinutes': serializer.toJson<int?>(reminderMinutes),
      'reminderAt': serializer.toJson<DateTime?>(reminderAt),
      'title': serializer.toJson<String?>(title),
      'backendNoteId': serializer.toJson<String?>(backendNoteId),
      'titleAudioPath': serializer.toJson<String?>(titleAudioPath),
      'lifecycle': serializer.toJson<String>(lifecycle),
      'recurrenceRule': serializer.toJson<String?>(recurrenceRule),
      'isCompleted': serializer.toJson<bool>(isCompleted),
      'remoteConfirmed': serializer.toJson<bool>(remoteConfirmed),
      'pendingUpload': serializer.toJson<bool>(pendingUpload),
    };
  }

  CalendarEntry copyWith({
    int? id,
    String? localPath,
    String? originalName,
    String? extension,
    String? type,
    DateTime? date,
    Value<int?> reminderMinutes = const Value.absent(),
    Value<DateTime?> reminderAt = const Value.absent(),
    Value<String?> title = const Value.absent(),
    Value<String?> backendNoteId = const Value.absent(),
    Value<String?> titleAudioPath = const Value.absent(),
    String? lifecycle,
    Value<String?> recurrenceRule = const Value.absent(),
    bool? isCompleted,
    bool? remoteConfirmed,
    bool? pendingUpload,
  }) => CalendarEntry(
    id: id ?? this.id,
    localPath: localPath ?? this.localPath,
    originalName: originalName ?? this.originalName,
    extension: extension ?? this.extension,
    type: type ?? this.type,
    date: date ?? this.date,
    reminderMinutes: reminderMinutes.present
        ? reminderMinutes.value
        : this.reminderMinutes,
    reminderAt: reminderAt.present ? reminderAt.value : this.reminderAt,
    title: title.present ? title.value : this.title,
    backendNoteId: backendNoteId.present
        ? backendNoteId.value
        : this.backendNoteId,
    titleAudioPath: titleAudioPath.present
        ? titleAudioPath.value
        : this.titleAudioPath,
    lifecycle: lifecycle ?? this.lifecycle,
    recurrenceRule: recurrenceRule.present
        ? recurrenceRule.value
        : this.recurrenceRule,
    isCompleted: isCompleted ?? this.isCompleted,
    remoteConfirmed: remoteConfirmed ?? this.remoteConfirmed,
    pendingUpload: pendingUpload ?? this.pendingUpload,
  );
  CalendarEntry copyWithCompanion(CalendarEntriesCompanion data) {
    return CalendarEntry(
      id: data.id.present ? data.id.value : this.id,
      localPath: data.localPath.present ? data.localPath.value : this.localPath,
      originalName: data.originalName.present
          ? data.originalName.value
          : this.originalName,
      extension: data.extension.present ? data.extension.value : this.extension,
      type: data.type.present ? data.type.value : this.type,
      date: data.date.present ? data.date.value : this.date,
      reminderMinutes: data.reminderMinutes.present
          ? data.reminderMinutes.value
          : this.reminderMinutes,
      reminderAt: data.reminderAt.present
          ? data.reminderAt.value
          : this.reminderAt,
      title: data.title.present ? data.title.value : this.title,
      backendNoteId: data.backendNoteId.present
          ? data.backendNoteId.value
          : this.backendNoteId,
      titleAudioPath: data.titleAudioPath.present
          ? data.titleAudioPath.value
          : this.titleAudioPath,
      lifecycle: data.lifecycle.present ? data.lifecycle.value : this.lifecycle,
      recurrenceRule: data.recurrenceRule.present
          ? data.recurrenceRule.value
          : this.recurrenceRule,
      isCompleted: data.isCompleted.present
          ? data.isCompleted.value
          : this.isCompleted,
      remoteConfirmed: data.remoteConfirmed.present
          ? data.remoteConfirmed.value
          : this.remoteConfirmed,
      pendingUpload: data.pendingUpload.present
          ? data.pendingUpload.value
          : this.pendingUpload,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CalendarEntry(')
          ..write('id: $id, ')
          ..write('localPath: $localPath, ')
          ..write('originalName: $originalName, ')
          ..write('extension: $extension, ')
          ..write('type: $type, ')
          ..write('date: $date, ')
          ..write('reminderMinutes: $reminderMinutes, ')
          ..write('reminderAt: $reminderAt, ')
          ..write('title: $title, ')
          ..write('backendNoteId: $backendNoteId, ')
          ..write('titleAudioPath: $titleAudioPath, ')
          ..write('lifecycle: $lifecycle, ')
          ..write('recurrenceRule: $recurrenceRule, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('remoteConfirmed: $remoteConfirmed, ')
          ..write('pendingUpload: $pendingUpload')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    localPath,
    originalName,
    extension,
    type,
    date,
    reminderMinutes,
    reminderAt,
    title,
    backendNoteId,
    titleAudioPath,
    lifecycle,
    recurrenceRule,
    isCompleted,
    remoteConfirmed,
    pendingUpload,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CalendarEntry &&
          other.id == this.id &&
          other.localPath == this.localPath &&
          other.originalName == this.originalName &&
          other.extension == this.extension &&
          other.type == this.type &&
          other.date == this.date &&
          other.reminderMinutes == this.reminderMinutes &&
          other.reminderAt == this.reminderAt &&
          other.title == this.title &&
          other.backendNoteId == this.backendNoteId &&
          other.titleAudioPath == this.titleAudioPath &&
          other.lifecycle == this.lifecycle &&
          other.recurrenceRule == this.recurrenceRule &&
          other.isCompleted == this.isCompleted &&
          other.remoteConfirmed == this.remoteConfirmed &&
          other.pendingUpload == this.pendingUpload);
}

class CalendarEntriesCompanion extends UpdateCompanion<CalendarEntry> {
  final Value<int> id;
  final Value<String> localPath;
  final Value<String> originalName;
  final Value<String> extension;
  final Value<String> type;
  final Value<DateTime> date;
  final Value<int?> reminderMinutes;
  final Value<DateTime?> reminderAt;
  final Value<String?> title;
  final Value<String?> backendNoteId;
  final Value<String?> titleAudioPath;
  final Value<String> lifecycle;
  final Value<String?> recurrenceRule;
  final Value<bool> isCompleted;
  final Value<bool> remoteConfirmed;
  final Value<bool> pendingUpload;
  const CalendarEntriesCompanion({
    this.id = const Value.absent(),
    this.localPath = const Value.absent(),
    this.originalName = const Value.absent(),
    this.extension = const Value.absent(),
    this.type = const Value.absent(),
    this.date = const Value.absent(),
    this.reminderMinutes = const Value.absent(),
    this.reminderAt = const Value.absent(),
    this.title = const Value.absent(),
    this.backendNoteId = const Value.absent(),
    this.titleAudioPath = const Value.absent(),
    this.lifecycle = const Value.absent(),
    this.recurrenceRule = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.remoteConfirmed = const Value.absent(),
    this.pendingUpload = const Value.absent(),
  });
  CalendarEntriesCompanion.insert({
    this.id = const Value.absent(),
    required String localPath,
    required String originalName,
    required String extension,
    required String type,
    required DateTime date,
    this.reminderMinutes = const Value.absent(),
    this.reminderAt = const Value.absent(),
    this.title = const Value.absent(),
    this.backendNoteId = const Value.absent(),
    this.titleAudioPath = const Value.absent(),
    this.lifecycle = const Value.absent(),
    this.recurrenceRule = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.remoteConfirmed = const Value.absent(),
    this.pendingUpload = const Value.absent(),
  }) : localPath = Value(localPath),
       originalName = Value(originalName),
       extension = Value(extension),
       type = Value(type),
       date = Value(date);
  static Insertable<CalendarEntry> custom({
    Expression<int>? id,
    Expression<String>? localPath,
    Expression<String>? originalName,
    Expression<String>? extension,
    Expression<String>? type,
    Expression<DateTime>? date,
    Expression<int>? reminderMinutes,
    Expression<DateTime>? reminderAt,
    Expression<String>? title,
    Expression<String>? backendNoteId,
    Expression<String>? titleAudioPath,
    Expression<String>? lifecycle,
    Expression<String>? recurrenceRule,
    Expression<bool>? isCompleted,
    Expression<bool>? remoteConfirmed,
    Expression<bool>? pendingUpload,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (localPath != null) 'local_path': localPath,
      if (originalName != null) 'original_name': originalName,
      if (extension != null) 'extension': extension,
      if (type != null) 'type': type,
      if (date != null) 'date': date,
      if (reminderMinutes != null) 'reminder_minutes': reminderMinutes,
      if (reminderAt != null) 'reminder_at': reminderAt,
      if (title != null) 'title': title,
      if (backendNoteId != null) 'backend_note_id': backendNoteId,
      if (titleAudioPath != null) 'title_audio_path': titleAudioPath,
      if (lifecycle != null) 'lifecycle': lifecycle,
      if (recurrenceRule != null) 'recurrence_rule': recurrenceRule,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (remoteConfirmed != null) 'remote_confirmed': remoteConfirmed,
      if (pendingUpload != null) 'pending_upload': pendingUpload,
    });
  }

  CalendarEntriesCompanion copyWith({
    Value<int>? id,
    Value<String>? localPath,
    Value<String>? originalName,
    Value<String>? extension,
    Value<String>? type,
    Value<DateTime>? date,
    Value<int?>? reminderMinutes,
    Value<DateTime?>? reminderAt,
    Value<String?>? title,
    Value<String?>? backendNoteId,
    Value<String?>? titleAudioPath,
    Value<String>? lifecycle,
    Value<String?>? recurrenceRule,
    Value<bool>? isCompleted,
    Value<bool>? remoteConfirmed,
    Value<bool>? pendingUpload,
  }) {
    return CalendarEntriesCompanion(
      id: id ?? this.id,
      localPath: localPath ?? this.localPath,
      originalName: originalName ?? this.originalName,
      extension: extension ?? this.extension,
      type: type ?? this.type,
      date: date ?? this.date,
      reminderMinutes: reminderMinutes ?? this.reminderMinutes,
      reminderAt: reminderAt ?? this.reminderAt,
      title: title ?? this.title,
      backendNoteId: backendNoteId ?? this.backendNoteId,
      titleAudioPath: titleAudioPath ?? this.titleAudioPath,
      lifecycle: lifecycle ?? this.lifecycle,
      recurrenceRule: recurrenceRule ?? this.recurrenceRule,
      isCompleted: isCompleted ?? this.isCompleted,
      remoteConfirmed: remoteConfirmed ?? this.remoteConfirmed,
      pendingUpload: pendingUpload ?? this.pendingUpload,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (localPath.present) {
      map['local_path'] = Variable<String>(localPath.value);
    }
    if (originalName.present) {
      map['original_name'] = Variable<String>(originalName.value);
    }
    if (extension.present) {
      map['extension'] = Variable<String>(extension.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (reminderMinutes.present) {
      map['reminder_minutes'] = Variable<int>(reminderMinutes.value);
    }
    if (reminderAt.present) {
      map['reminder_at'] = Variable<DateTime>(reminderAt.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (backendNoteId.present) {
      map['backend_note_id'] = Variable<String>(backendNoteId.value);
    }
    if (titleAudioPath.present) {
      map['title_audio_path'] = Variable<String>(titleAudioPath.value);
    }
    if (lifecycle.present) {
      map['lifecycle'] = Variable<String>(lifecycle.value);
    }
    if (recurrenceRule.present) {
      map['recurrence_rule'] = Variable<String>(recurrenceRule.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (remoteConfirmed.present) {
      map['remote_confirmed'] = Variable<bool>(remoteConfirmed.value);
    }
    if (pendingUpload.present) {
      map['pending_upload'] = Variable<bool>(pendingUpload.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CalendarEntriesCompanion(')
          ..write('id: $id, ')
          ..write('localPath: $localPath, ')
          ..write('originalName: $originalName, ')
          ..write('extension: $extension, ')
          ..write('type: $type, ')
          ..write('date: $date, ')
          ..write('reminderMinutes: $reminderMinutes, ')
          ..write('reminderAt: $reminderAt, ')
          ..write('title: $title, ')
          ..write('backendNoteId: $backendNoteId, ')
          ..write('titleAudioPath: $titleAudioPath, ')
          ..write('lifecycle: $lifecycle, ')
          ..write('recurrenceRule: $recurrenceRule, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('remoteConfirmed: $remoteConfirmed, ')
          ..write('pendingUpload: $pendingUpload')
          ..write(')'))
        .toString();
  }
}

class $AuthTokensTable extends AuthTokens
    with TableInfo<$AuthTokensTable, AuthToken> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AuthTokensTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _accessTokenMeta = const VerificationMeta(
    'accessToken',
  );
  @override
  late final GeneratedColumn<String> accessToken = GeneratedColumn<String>(
    'access_token',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _refreshTokenMeta = const VerificationMeta(
    'refreshToken',
  );
  @override
  late final GeneratedColumn<String> refreshToken = GeneratedColumn<String>(
    'refresh_token',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [accessToken, refreshToken];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'auth_tokens';
  @override
  VerificationContext validateIntegrity(
    Insertable<AuthToken> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('access_token')) {
      context.handle(
        _accessTokenMeta,
        accessToken.isAcceptableOrUnknown(
          data['access_token']!,
          _accessTokenMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_accessTokenMeta);
    }
    if (data.containsKey('refresh_token')) {
      context.handle(
        _refreshTokenMeta,
        refreshToken.isAcceptableOrUnknown(
          data['refresh_token']!,
          _refreshTokenMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_refreshTokenMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {accessToken};
  @override
  AuthToken map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AuthToken(
      accessToken: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}access_token'],
      )!,
      refreshToken: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}refresh_token'],
      )!,
    );
  }

  @override
  $AuthTokensTable createAlias(String alias) {
    return $AuthTokensTable(attachedDatabase, alias);
  }
}

class AuthToken extends DataClass implements Insertable<AuthToken> {
  final String accessToken;
  final String refreshToken;
  const AuthToken({required this.accessToken, required this.refreshToken});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['access_token'] = Variable<String>(accessToken);
    map['refresh_token'] = Variable<String>(refreshToken);
    return map;
  }

  AuthTokensCompanion toCompanion(bool nullToAbsent) {
    return AuthTokensCompanion(
      accessToken: Value(accessToken),
      refreshToken: Value(refreshToken),
    );
  }

  factory AuthToken.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AuthToken(
      accessToken: serializer.fromJson<String>(json['accessToken']),
      refreshToken: serializer.fromJson<String>(json['refreshToken']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'accessToken': serializer.toJson<String>(accessToken),
      'refreshToken': serializer.toJson<String>(refreshToken),
    };
  }

  AuthToken copyWith({String? accessToken, String? refreshToken}) => AuthToken(
    accessToken: accessToken ?? this.accessToken,
    refreshToken: refreshToken ?? this.refreshToken,
  );
  AuthToken copyWithCompanion(AuthTokensCompanion data) {
    return AuthToken(
      accessToken: data.accessToken.present
          ? data.accessToken.value
          : this.accessToken,
      refreshToken: data.refreshToken.present
          ? data.refreshToken.value
          : this.refreshToken,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AuthToken(')
          ..write('accessToken: $accessToken, ')
          ..write('refreshToken: $refreshToken')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(accessToken, refreshToken);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuthToken &&
          other.accessToken == this.accessToken &&
          other.refreshToken == this.refreshToken);
}

class AuthTokensCompanion extends UpdateCompanion<AuthToken> {
  final Value<String> accessToken;
  final Value<String> refreshToken;
  final Value<int> rowid;
  const AuthTokensCompanion({
    this.accessToken = const Value.absent(),
    this.refreshToken = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AuthTokensCompanion.insert({
    required String accessToken,
    required String refreshToken,
    this.rowid = const Value.absent(),
  }) : accessToken = Value(accessToken),
       refreshToken = Value(refreshToken);
  static Insertable<AuthToken> custom({
    Expression<String>? accessToken,
    Expression<String>? refreshToken,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (accessToken != null) 'access_token': accessToken,
      if (refreshToken != null) 'refresh_token': refreshToken,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AuthTokensCompanion copyWith({
    Value<String>? accessToken,
    Value<String>? refreshToken,
    Value<int>? rowid,
  }) {
    return AuthTokensCompanion(
      accessToken: accessToken ?? this.accessToken,
      refreshToken: refreshToken ?? this.refreshToken,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (accessToken.present) {
      map['access_token'] = Variable<String>(accessToken.value);
    }
    if (refreshToken.present) {
      map['refresh_token'] = Variable<String>(refreshToken.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AuthTokensCompanion(')
          ..write('accessToken: $accessToken, ')
          ..write('refreshToken: $refreshToken, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SecuritySettingsTable extends SecuritySettings
    with TableInfo<$SecuritySettingsTable, SecuritySetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SecuritySettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pinHashMeta = const VerificationMeta(
    'pinHash',
  );
  @override
  late final GeneratedColumn<String> pinHash = GeneratedColumn<String>(
    'pin_hash',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, pinHash];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'security_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<SecuritySetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('pin_hash')) {
      context.handle(
        _pinHashMeta,
        pinHash.isAcceptableOrUnknown(data['pin_hash']!, _pinHashMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SecuritySetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SecuritySetting(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      pinHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pin_hash'],
      ),
    );
  }

  @override
  $SecuritySettingsTable createAlias(String alias) {
    return $SecuritySettingsTable(attachedDatabase, alias);
  }
}

class SecuritySetting extends DataClass implements Insertable<SecuritySetting> {
  final int id;
  final String? pinHash;
  const SecuritySetting({required this.id, this.pinHash});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || pinHash != null) {
      map['pin_hash'] = Variable<String>(pinHash);
    }
    return map;
  }

  SecuritySettingsCompanion toCompanion(bool nullToAbsent) {
    return SecuritySettingsCompanion(
      id: Value(id),
      pinHash: pinHash == null && nullToAbsent
          ? const Value.absent()
          : Value(pinHash),
    );
  }

  factory SecuritySetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SecuritySetting(
      id: serializer.fromJson<int>(json['id']),
      pinHash: serializer.fromJson<String?>(json['pinHash']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'pinHash': serializer.toJson<String?>(pinHash),
    };
  }

  SecuritySetting copyWith({
    int? id,
    Value<String?> pinHash = const Value.absent(),
  }) => SecuritySetting(
    id: id ?? this.id,
    pinHash: pinHash.present ? pinHash.value : this.pinHash,
  );
  SecuritySetting copyWithCompanion(SecuritySettingsCompanion data) {
    return SecuritySetting(
      id: data.id.present ? data.id.value : this.id,
      pinHash: data.pinHash.present ? data.pinHash.value : this.pinHash,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SecuritySetting(')
          ..write('id: $id, ')
          ..write('pinHash: $pinHash')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, pinHash);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SecuritySetting &&
          other.id == this.id &&
          other.pinHash == this.pinHash);
}

class SecuritySettingsCompanion extends UpdateCompanion<SecuritySetting> {
  final Value<int> id;
  final Value<String?> pinHash;
  const SecuritySettingsCompanion({
    this.id = const Value.absent(),
    this.pinHash = const Value.absent(),
  });
  SecuritySettingsCompanion.insert({
    this.id = const Value.absent(),
    this.pinHash = const Value.absent(),
  });
  static Insertable<SecuritySetting> custom({
    Expression<int>? id,
    Expression<String>? pinHash,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (pinHash != null) 'pin_hash': pinHash,
    });
  }

  SecuritySettingsCompanion copyWith({
    Value<int>? id,
    Value<String?>? pinHash,
  }) {
    return SecuritySettingsCompanion(
      id: id ?? this.id,
      pinHash: pinHash ?? this.pinHash,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (pinHash.present) {
      map['pin_hash'] = Variable<String>(pinHash.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SecuritySettingsCompanion(')
          ..write('id: $id, ')
          ..write('pinHash: $pinHash')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CalendarEntriesTable calendarEntries = $CalendarEntriesTable(
    this,
  );
  late final $AuthTokensTable authTokens = $AuthTokensTable(this);
  late final $SecuritySettingsTable securitySettings = $SecuritySettingsTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    calendarEntries,
    authTokens,
    securitySettings,
  ];
}

typedef $$CalendarEntriesTableCreateCompanionBuilder =
    CalendarEntriesCompanion Function({
      Value<int> id,
      required String localPath,
      required String originalName,
      required String extension,
      required String type,
      required DateTime date,
      Value<int?> reminderMinutes,
      Value<DateTime?> reminderAt,
      Value<String?> title,
      Value<String?> backendNoteId,
      Value<String?> titleAudioPath,
      Value<String> lifecycle,
      Value<String?> recurrenceRule,
      Value<bool> isCompleted,
      Value<bool> remoteConfirmed,
      Value<bool> pendingUpload,
    });
typedef $$CalendarEntriesTableUpdateCompanionBuilder =
    CalendarEntriesCompanion Function({
      Value<int> id,
      Value<String> localPath,
      Value<String> originalName,
      Value<String> extension,
      Value<String> type,
      Value<DateTime> date,
      Value<int?> reminderMinutes,
      Value<DateTime?> reminderAt,
      Value<String?> title,
      Value<String?> backendNoteId,
      Value<String?> titleAudioPath,
      Value<String> lifecycle,
      Value<String?> recurrenceRule,
      Value<bool> isCompleted,
      Value<bool> remoteConfirmed,
      Value<bool> pendingUpload,
    });

class $$CalendarEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $CalendarEntriesTable> {
  $$CalendarEntriesTableFilterComposer({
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

  ColumnFilters<String> get localPath => $composableBuilder(
    column: $table.localPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get originalName => $composableBuilder(
    column: $table.originalName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get extension => $composableBuilder(
    column: $table.extension,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderMinutes => $composableBuilder(
    column: $table.reminderMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get reminderAt => $composableBuilder(
    column: $table.reminderAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get backendNoteId => $composableBuilder(
    column: $table.backendNoteId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titleAudioPath => $composableBuilder(
    column: $table.titleAudioPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lifecycle => $composableBuilder(
    column: $table.lifecycle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recurrenceRule => $composableBuilder(
    column: $table.recurrenceRule,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get remoteConfirmed => $composableBuilder(
    column: $table.remoteConfirmed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pendingUpload => $composableBuilder(
    column: $table.pendingUpload,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CalendarEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $CalendarEntriesTable> {
  $$CalendarEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get localPath => $composableBuilder(
    column: $table.localPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get originalName => $composableBuilder(
    column: $table.originalName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get extension => $composableBuilder(
    column: $table.extension,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderMinutes => $composableBuilder(
    column: $table.reminderMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get reminderAt => $composableBuilder(
    column: $table.reminderAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get backendNoteId => $composableBuilder(
    column: $table.backendNoteId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titleAudioPath => $composableBuilder(
    column: $table.titleAudioPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lifecycle => $composableBuilder(
    column: $table.lifecycle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recurrenceRule => $composableBuilder(
    column: $table.recurrenceRule,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get remoteConfirmed => $composableBuilder(
    column: $table.remoteConfirmed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pendingUpload => $composableBuilder(
    column: $table.pendingUpload,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CalendarEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CalendarEntriesTable> {
  $$CalendarEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get localPath =>
      $composableBuilder(column: $table.localPath, builder: (column) => column);

  GeneratedColumn<String> get originalName => $composableBuilder(
    column: $table.originalName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get extension =>
      $composableBuilder(column: $table.extension, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<int> get reminderMinutes => $composableBuilder(
    column: $table.reminderMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get reminderAt => $composableBuilder(
    column: $table.reminderAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get backendNoteId => $composableBuilder(
    column: $table.backendNoteId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get titleAudioPath => $composableBuilder(
    column: $table.titleAudioPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lifecycle =>
      $composableBuilder(column: $table.lifecycle, builder: (column) => column);

  GeneratedColumn<String> get recurrenceRule => $composableBuilder(
    column: $table.recurrenceRule,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get remoteConfirmed => $composableBuilder(
    column: $table.remoteConfirmed,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get pendingUpload => $composableBuilder(
    column: $table.pendingUpload,
    builder: (column) => column,
  );
}

class $$CalendarEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CalendarEntriesTable,
          CalendarEntry,
          $$CalendarEntriesTableFilterComposer,
          $$CalendarEntriesTableOrderingComposer,
          $$CalendarEntriesTableAnnotationComposer,
          $$CalendarEntriesTableCreateCompanionBuilder,
          $$CalendarEntriesTableUpdateCompanionBuilder,
          (
            CalendarEntry,
            BaseReferences<_$AppDatabase, $CalendarEntriesTable, CalendarEntry>,
          ),
          CalendarEntry,
          PrefetchHooks Function()
        > {
  $$CalendarEntriesTableTableManager(
    _$AppDatabase db,
    $CalendarEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CalendarEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CalendarEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CalendarEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> localPath = const Value.absent(),
                Value<String> originalName = const Value.absent(),
                Value<String> extension = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<int?> reminderMinutes = const Value.absent(),
                Value<DateTime?> reminderAt = const Value.absent(),
                Value<String?> title = const Value.absent(),
                Value<String?> backendNoteId = const Value.absent(),
                Value<String?> titleAudioPath = const Value.absent(),
                Value<String> lifecycle = const Value.absent(),
                Value<String?> recurrenceRule = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<bool> remoteConfirmed = const Value.absent(),
                Value<bool> pendingUpload = const Value.absent(),
              }) => CalendarEntriesCompanion(
                id: id,
                localPath: localPath,
                originalName: originalName,
                extension: extension,
                type: type,
                date: date,
                reminderMinutes: reminderMinutes,
                reminderAt: reminderAt,
                title: title,
                backendNoteId: backendNoteId,
                titleAudioPath: titleAudioPath,
                lifecycle: lifecycle,
                recurrenceRule: recurrenceRule,
                isCompleted: isCompleted,
                remoteConfirmed: remoteConfirmed,
                pendingUpload: pendingUpload,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String localPath,
                required String originalName,
                required String extension,
                required String type,
                required DateTime date,
                Value<int?> reminderMinutes = const Value.absent(),
                Value<DateTime?> reminderAt = const Value.absent(),
                Value<String?> title = const Value.absent(),
                Value<String?> backendNoteId = const Value.absent(),
                Value<String?> titleAudioPath = const Value.absent(),
                Value<String> lifecycle = const Value.absent(),
                Value<String?> recurrenceRule = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<bool> remoteConfirmed = const Value.absent(),
                Value<bool> pendingUpload = const Value.absent(),
              }) => CalendarEntriesCompanion.insert(
                id: id,
                localPath: localPath,
                originalName: originalName,
                extension: extension,
                type: type,
                date: date,
                reminderMinutes: reminderMinutes,
                reminderAt: reminderAt,
                title: title,
                backendNoteId: backendNoteId,
                titleAudioPath: titleAudioPath,
                lifecycle: lifecycle,
                recurrenceRule: recurrenceRule,
                isCompleted: isCompleted,
                remoteConfirmed: remoteConfirmed,
                pendingUpload: pendingUpload,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CalendarEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CalendarEntriesTable,
      CalendarEntry,
      $$CalendarEntriesTableFilterComposer,
      $$CalendarEntriesTableOrderingComposer,
      $$CalendarEntriesTableAnnotationComposer,
      $$CalendarEntriesTableCreateCompanionBuilder,
      $$CalendarEntriesTableUpdateCompanionBuilder,
      (
        CalendarEntry,
        BaseReferences<_$AppDatabase, $CalendarEntriesTable, CalendarEntry>,
      ),
      CalendarEntry,
      PrefetchHooks Function()
    >;
typedef $$AuthTokensTableCreateCompanionBuilder =
    AuthTokensCompanion Function({
      required String accessToken,
      required String refreshToken,
      Value<int> rowid,
    });
typedef $$AuthTokensTableUpdateCompanionBuilder =
    AuthTokensCompanion Function({
      Value<String> accessToken,
      Value<String> refreshToken,
      Value<int> rowid,
    });

class $$AuthTokensTableFilterComposer
    extends Composer<_$AppDatabase, $AuthTokensTable> {
  $$AuthTokensTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get accessToken => $composableBuilder(
    column: $table.accessToken,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get refreshToken => $composableBuilder(
    column: $table.refreshToken,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AuthTokensTableOrderingComposer
    extends Composer<_$AppDatabase, $AuthTokensTable> {
  $$AuthTokensTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get accessToken => $composableBuilder(
    column: $table.accessToken,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get refreshToken => $composableBuilder(
    column: $table.refreshToken,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AuthTokensTableAnnotationComposer
    extends Composer<_$AppDatabase, $AuthTokensTable> {
  $$AuthTokensTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get accessToken => $composableBuilder(
    column: $table.accessToken,
    builder: (column) => column,
  );

  GeneratedColumn<String> get refreshToken => $composableBuilder(
    column: $table.refreshToken,
    builder: (column) => column,
  );
}

class $$AuthTokensTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AuthTokensTable,
          AuthToken,
          $$AuthTokensTableFilterComposer,
          $$AuthTokensTableOrderingComposer,
          $$AuthTokensTableAnnotationComposer,
          $$AuthTokensTableCreateCompanionBuilder,
          $$AuthTokensTableUpdateCompanionBuilder,
          (
            AuthToken,
            BaseReferences<_$AppDatabase, $AuthTokensTable, AuthToken>,
          ),
          AuthToken,
          PrefetchHooks Function()
        > {
  $$AuthTokensTableTableManager(_$AppDatabase db, $AuthTokensTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AuthTokensTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AuthTokensTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AuthTokensTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> accessToken = const Value.absent(),
                Value<String> refreshToken = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AuthTokensCompanion(
                accessToken: accessToken,
                refreshToken: refreshToken,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String accessToken,
                required String refreshToken,
                Value<int> rowid = const Value.absent(),
              }) => AuthTokensCompanion.insert(
                accessToken: accessToken,
                refreshToken: refreshToken,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AuthTokensTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AuthTokensTable,
      AuthToken,
      $$AuthTokensTableFilterComposer,
      $$AuthTokensTableOrderingComposer,
      $$AuthTokensTableAnnotationComposer,
      $$AuthTokensTableCreateCompanionBuilder,
      $$AuthTokensTableUpdateCompanionBuilder,
      (AuthToken, BaseReferences<_$AppDatabase, $AuthTokensTable, AuthToken>),
      AuthToken,
      PrefetchHooks Function()
    >;
typedef $$SecuritySettingsTableCreateCompanionBuilder =
    SecuritySettingsCompanion Function({Value<int> id, Value<String?> pinHash});
typedef $$SecuritySettingsTableUpdateCompanionBuilder =
    SecuritySettingsCompanion Function({Value<int> id, Value<String?> pinHash});

class $$SecuritySettingsTableFilterComposer
    extends Composer<_$AppDatabase, $SecuritySettingsTable> {
  $$SecuritySettingsTableFilterComposer({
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

  ColumnFilters<String> get pinHash => $composableBuilder(
    column: $table.pinHash,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SecuritySettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $SecuritySettingsTable> {
  $$SecuritySettingsTableOrderingComposer({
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

  ColumnOrderings<String> get pinHash => $composableBuilder(
    column: $table.pinHash,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SecuritySettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SecuritySettingsTable> {
  $$SecuritySettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get pinHash =>
      $composableBuilder(column: $table.pinHash, builder: (column) => column);
}

class $$SecuritySettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SecuritySettingsTable,
          SecuritySetting,
          $$SecuritySettingsTableFilterComposer,
          $$SecuritySettingsTableOrderingComposer,
          $$SecuritySettingsTableAnnotationComposer,
          $$SecuritySettingsTableCreateCompanionBuilder,
          $$SecuritySettingsTableUpdateCompanionBuilder,
          (
            SecuritySetting,
            BaseReferences<
              _$AppDatabase,
              $SecuritySettingsTable,
              SecuritySetting
            >,
          ),
          SecuritySetting,
          PrefetchHooks Function()
        > {
  $$SecuritySettingsTableTableManager(
    _$AppDatabase db,
    $SecuritySettingsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SecuritySettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SecuritySettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SecuritySettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> pinHash = const Value.absent(),
              }) => SecuritySettingsCompanion(id: id, pinHash: pinHash),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> pinHash = const Value.absent(),
              }) => SecuritySettingsCompanion.insert(id: id, pinHash: pinHash),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SecuritySettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SecuritySettingsTable,
      SecuritySetting,
      $$SecuritySettingsTableFilterComposer,
      $$SecuritySettingsTableOrderingComposer,
      $$SecuritySettingsTableAnnotationComposer,
      $$SecuritySettingsTableCreateCompanionBuilder,
      $$SecuritySettingsTableUpdateCompanionBuilder,
      (
        SecuritySetting,
        BaseReferences<_$AppDatabase, $SecuritySettingsTable, SecuritySetting>,
      ),
      SecuritySetting,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CalendarEntriesTableTableManager get calendarEntries =>
      $$CalendarEntriesTableTableManager(_db, _db.calendarEntries);
  $$AuthTokensTableTableManager get authTokens =>
      $$AuthTokensTableTableManager(_db, _db.authTokens);
  $$SecuritySettingsTableTableManager get securitySettings =>
      $$SecuritySettingsTableTableManager(_db, _db.securitySettings);
}
