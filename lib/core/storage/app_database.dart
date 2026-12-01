import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

class CalendarEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get localPath => text()();
  TextColumn get originalName => text()();
  TextColumn get extension => text()();
  TextColumn get type => text()();
  DateTimeColumn get date => dateTime()();
  IntColumn get reminderMinutes => integer().nullable()();
  /// Когда должно сработать напоминание (для цвета бейджа на календаре).
  DateTimeColumn get reminderAt => dateTime().nullable()();
  TextColumn get title => text().nullable()();
  /// Id заметки на бэкенде (для синхронизации с API).
  TextColumn get backendNoteId => text().nullable()();
  /// Локальный путь к аудио-заголовку (title audio).
  TextColumn get titleAudioPath => text().nullable()();
  /// Жизненный цикл: 'one_time' | 'recurring'.
  TextColumn get lifecycle => text().withDefault(const Constant('one_time'))();
  /// Правило повторения: null | 'FREQ=YEARLY' | 'FREQ=MONTHLY' | 'FREQ=WEEKLY' | 'FREQ=MONTHLY;INTERVAL=3'.
  TextColumn get recurrenceRule => text().nullable()();
  /// Автоматически завершена (для one_time после даты).
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
  /// Сервер подтвердил, что заметка [backendNoteId] есть в аккаунте: она
  /// пришла в синхронизации или создана этим телефоном. Удалять локально,
  /// когда заметка пропала с сервера, можно только такие записи — старые
  /// импорты по ссылке хранят id чужой заметки.
  BoolColumn get remoteConfirmed => boolean().withDefault(const Constant(false))();
  /// Заметка создана на телефоне и ещё не дошла до сервера: отправка
  /// повторяется при каждой синхронизации.
  BoolColumn get pendingUpload => boolean().withDefault(const Constant(false))();
}

class AuthTokens extends Table {
  TextColumn get accessToken => text()();
  TextColumn get refreshToken => text()();

  @override
  Set<Column> get primaryKey => {accessToken};
}

/// Одна строка (id = 1): локальный PIN для экрана календаря.
class SecuritySettings extends Table {
  IntColumn get id => integer()();
  TextColumn get pinHash => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [CalendarEntries, AuthTokens, SecuritySettings])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  /// База в памяти для тестов.
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 11;
  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (m) async {
        await m.createAll();
      },
      onUpgrade: (m, from, to) async {
        if (from < 3) {
          await m.createTable(authTokens);
        }
        if (from < 5) {
          await m.addColumn(calendarEntries, calendarEntries.reminderMinutes);
        }
        if (from < 6) {
          await m.addColumn(calendarEntries, calendarEntries.title);
        }
        if (from < 7) {
          await m.addColumn(calendarEntries, calendarEntries.backendNoteId);
        }
        if (from < 8) {
          await m.createTable(securitySettings);
        }
        if (from < 9) {
          await m.addColumn(calendarEntries, calendarEntries.reminderAt);
        }
        if (from < 10) {
          await m.addColumn(calendarEntries, calendarEntries.titleAudioPath);
          await m.addColumn(calendarEntries, calendarEntries.lifecycle);
          await m.addColumn(calendarEntries, calendarEntries.recurrenceRule);
          await m.addColumn(calendarEntries, calendarEntries.isCompleted);
        }
        if (from < 11) {
          await m.addColumn(calendarEntries, calendarEntries.remoteConfirmed);
          await m.addColumn(calendarEntries, calendarEntries.pendingUpload);
          await collapseLegacyOccurrenceRows();
        }
      },
    );
  }

  /// До версии 11 синхронизация писала каждый повтор циклической заметки
  /// отдельной строкой с тем же backend_note_id. Теперь повторы считаются по
  /// правилу, поэтому на заметку остаётся одна строка — самая ранняя, то есть
  /// исходная (повторы добавлялись только к уже существующей записи).
  /// Напоминание, заданное на одном из повторов, переносится на неё. Файл
  /// у повторов был общий с исходной строкой, поэтому файлы не трогаем.
  @visibleForTesting
  Future<void> collapseLegacyOccurrenceRows() async {
    await customStatement('''
      UPDATE calendar_entries
      SET reminder_minutes = (
        SELECT MAX(d.reminder_minutes) FROM calendar_entries d
        WHERE d.backend_note_id = calendar_entries.backend_note_id AND d.reminder_minutes > 0
      )
      WHERE (reminder_minutes IS NULL OR reminder_minutes <= 0)
        AND backend_note_id IS NOT NULL
        AND id IN (
          SELECT MIN(id) FROM calendar_entries WHERE backend_note_id IS NOT NULL GROUP BY backend_note_id
        )
    ''');
    await customStatement('''
      DELETE FROM calendar_entries
      WHERE backend_note_id IS NOT NULL
        AND id NOT IN (
          SELECT MIN(id) FROM calendar_entries WHERE backend_note_id IS NOT NULL GROUP BY backend_note_id
        )
    ''');
  }

  // Метод сохранения: удаляем всё старое и записываем новое
  Future<void> updateTokens(String access, String refresh) async {
    await transaction(() async {
      await delete(authTokens).go();
      await into(authTokens).insert(AuthTokensCompanion.insert(accessToken: access, refreshToken: refresh));
    });
  }

  // Получаем единственную запись
  Future<AuthToken?> getTokens() => select(authTokens).getSingleOrNull();

  Future<void> deleteTokens() => delete(authTokens).go();

  Future<String?> getPinHash() async {
    final row = await (select(securitySettings)..where((t) => t.id.equals(1))).getSingleOrNull();
    return row?.pinHash;
  }

  Future<void> setPinHash(String hash) async {
    await into(securitySettings).insert(
      SecuritySettingsCompanion.insert(id: Value(1), pinHash: Value(hash)),
      mode: InsertMode.replace,
    );
  }

  /// Сбрасывает сохранённый PIN (например, при выходе из аккаунта).
  Future<void> clearPinHash() async {
    await (delete(securitySettings)..where((t) => t.id.equals(1))).go();
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'db.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
