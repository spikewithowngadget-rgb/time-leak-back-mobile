import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:time_leak_flutter/core/storage/app_database.dart';
import 'package:time_leak_flutter/core/storage/base_repository.dart';
import 'package:time_leak_flutter/core/storage/media_paths.dart';
import 'package:time_leak_flutter/feature/calendar_page/data/repository/calendar_repository.dart';
import 'package:time_leak_flutter/feature/calendar_page/data/repository/synced_notes_repository.dart';
import 'package:time_leak_flutter/feature/core/data/model/note_model.dart';
import 'package:time_leak_flutter/feature/core/data/repository/notes_repository.dart';

DioException _http(int code) {
  final options = RequestOptions(path: '/api/v1/auth/notes');
  return DioException(
    requestOptions: options,
    response: Response(requestOptions: options, statusCode: code),
    type: DioExceptionType.badResponse,
  );
}

DioException _offline() =>
    DioException(requestOptions: RequestOptions(path: '/api/v1/auth/notes'), type: DioExceptionType.connectionError);

NoteModel _note(String id, {String? date, String lifecycle = 'one_time', String? rule, String? title}) => NoteModel(
      id: id,
      userId: 'u',
      noteType: 'image',
      noteFiles: const [],
      noteDate: date,
      createdAt: DateTime(2026, 12, 1),
      title: title,
      lifecycle: lifecycle,
      recurrenceRule: rule,
    );

NoteMetadataModel _meta(
  String id, {
  required String date,
  String lifecycle = 'one_time',
  String? rule,
  List<String> occurrences = const [],
  String title = 'T',
}) =>
    NoteMetadataModel(
      id: id,
      noteType: 'image',
      noteDate: date,
      createdAt: DateTime(2026, 12, 1),
      title: title,
      lifecycle: lifecycle,
      recurrenceRule: rule,
      occurrences: occurrences,
      fileType: 'image',
    );

/// Сервер в памяти: отвечает так, как описано в контракте API.
class FakeNotesApi extends NotesRepository {
  FakeNotesApi() : super(Dio());

  List<NoteMetadataModel> meta = [];
  final Map<String, NoteModel> notes = {};
  Future<void>? createGate;
  Object? createError;
  Object? updateError;
  Object? deleteError;
  final created = <Map<String, String?>>[];
  final updated = <Map<String, String?>>[];
  final deleted = <String>[];
  final fetched = <String>[];
  int _nextId = 1;

  @override
  Future<List<NoteMetadataModel>> getAllMetadata({required String from, required String to}) async => meta;

  @override
  Future<NoteModel> getNoteById(String id) async {
    fetched.add(id);
    final note = notes[id];
    if (note == null) throw _http(404);
    return note;
  }

  @override
  Future<NotesByDateResponse> getNotesByDate(String date) async => NotesByDateResponse(data: const [], total: 0);

  @override
  Future<NoteModel> createNote({
    required String noteType,
    String? noteDate,
    String? title,
    String? lifecycle,
    String? recurrenceRule,
    List<String>? filePaths,
    String? titleAudioPath,
  }) async {
    if (createGate != null) await createGate;
    if (createError != null) throw createError!;
    created.add({'note_date': noteDate, 'title': title, 'lifecycle': lifecycle, 'recurrence_rule': recurrenceRule});
    final note = _note('srv-${_nextId++}', date: noteDate, lifecycle: lifecycle ?? 'one_time', rule: recurrenceRule);
    notes[note.id] = note;
    return note;
  }

  @override
  Future<NoteModel> updateNote({
    required String id,
    String? noteType,
    String? noteDate,
    String? title,
    String? lifecycle,
    String? recurrenceRule,
    List<String>? filePaths,
    String? titleAudioPath,
  }) async {
    if (updateError != null) throw updateError!;
    updated.add({'id': id, 'title': title, 'lifecycle': lifecycle, 'recurrence_rule': recurrenceRule});
    return _note(id);
  }

  @override
  Future<void> deleteNote(String id) async {
    if (deleteError != null) throw deleteError!;
    deleted.add(id);
  }
}

Future<void> _eventually(Future<bool> Function() check) async {
  for (var i = 0; i < 200; i++) {
    if (await check()) return;
    await Future<void>.delayed(const Duration(milliseconds: 10));
  }
  fail('условие не выполнилось');
}

void main() {
  // В тесте миграции открывается вторая, независимая база в памяти.
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  late Directory tmp;
  late AppDatabase db;
  late CalendarRepository local;
  late FakeNotesApi api;
  late SyncedNotesRepository repo;

  setUp(() async {
    tmp = await Directory.systemTemp.createTemp('timeleak_test');
    await MediaPaths.initForTesting(tmp.path);
    db = AppDatabase.forTesting(NativeDatabase.memory());
    local = CalendarRepository(BaseRepository(db, db.calendarEntries), db);
    api = FakeNotesApi();
    repo = SyncedNotesRepository(local, api);
  });

  tearDown(() async {
    await db.close();
    await tmp.delete(recursive: true);
  });

  Future<String> pickedFile() async {
    final file = File('${tmp.path}/picked_${DateTime.now().microsecondsSinceEpoch}.jpg');
    await file.writeAsBytes(List.filled(2048, 1));
    return file.path;
  }

  Future<int> syncedRow(String backendId, DateTime date, {String lifecycle = 'one_time', String? rule}) async {
    final result = await local.insertSyncedEntry(
      localPath: '',
      originalName: 'image',
      extension: 'jpg',
      type: 'image',
      date: date,
      title: 'T',
      backendNoteId: backendId,
      lifecycle: lifecycle,
      recurrenceRule: rule,
      remoteConfirmed: true,
    );
    return result.id;
  }

  group('создание циклической заметки', () {
    test('все повторы видны в календаре сразу после сохранения, без синхронизации', () async {
      api.createError = _offline(); // даже без сети

      final saved = await repo.putCalendar(
        pickedPath: await pickedFile(),
        type: 'image',
        date: DateTime(2026, 12, 23),
        noteTitle: 'Аренда',
        lifecycle: 'recurring',
        recurrenceRule: 'FREQ=MONTHLY',
      );

      final year = await repo.getCalendarsByRange(DateTime(2027, 1, 1), DateTime(2027, 12, 31, 23, 59, 59));
      expect(year.map((e) => e.date.month), [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12]);
      expect(year.every((e) => e.id == saved.id && e.date.day == 23), isTrue);

      final march = await repo.watchCalendarsByDate(DateTime(2027, 3, 23)).first;
      expect(march.single.id, saved.id);
      expect(march.single.seriesStart, DateTime(2026, 12, 23));
    });

    test('перевод разовой в ежемесячную и обратно сразу меняет календарь', () async {
      api.createError = _offline();
      final saved = await repo.putCalendar(
        pickedPath: await pickedFile(),
        type: 'image',
        date: DateTime(2026, 12, 23),
        noteTitle: 'T',
      );
      final entry = (await repo.getEntryById(saved.id))!;
      final feb = (DateTime(2027, 2, 1), DateTime(2027, 2, 28, 23, 59, 59));

      expect(await repo.getCalendarsByRange(feb.$1, feb.$2), isEmpty);
      await repo.updateCalendar(entry, title: 'T', lifecycle: 'recurring', recurrenceRule: 'FREQ=MONTHLY');
      expect((await repo.getCalendarsByRange(feb.$1, feb.$2)).single.date, DateTime(2027, 2, 23));
      await repo.updateCalendar(entry, title: 'T', lifecycle: 'one_time');
      expect(await repo.getCalendarsByRange(feb.$1, feb.$2), isEmpty);
    });

    test('правка, сделанная пока заметка отправлялась, досылается', () async {
      final gate = Completer<void>();
      api.createGate = gate.future;
      final saved = await repo.putCalendar(
        pickedPath: await pickedFile(),
        type: 'image',
        date: DateTime(2026, 12, 23),
        noteTitle: 'Старое',
      );
      await repo.updateCalendar((await repo.getEntryById(saved.id))!, title: 'Новое', lifecycle: 'recurring', recurrenceRule: 'FREQ=YEARLY');
      gate.complete();

      await _eventually(() async => api.updated.isNotEmpty);
      expect(api.created.single['title'], 'Старое');
      expect(api.updated.single, {'id': 'srv-1', 'title': 'Новое', 'lifecycle': 'recurring', 'recurrence_rule': 'FREQ=YEARLY'});
    });

    test('уходит на сервер с правилом', () async {
      final saved = await repo.putCalendar(
        pickedPath: await pickedFile(),
        type: 'image',
        date: DateTime(2026, 12, 23),
        noteTitle: 'Аренда',
        lifecycle: 'recurring',
        recurrenceRule: 'FREQ=MONTHLY',
      );
      await _eventually(() async => (await repo.getEntryById(saved.id))!.backendNoteId == 'srv-1');
      expect(api.created.single, {
        'note_date': '2026-12-23',
        'title': 'Аренда',
        'lifecycle': 'recurring',
        'recurrence_rule': 'FREQ=MONTHLY',
      });
      expect((await repo.getEntryById(saved.id))!.remoteConfirmed, isTrue);
    });

    test('не дошла до сервера — уходит при следующей синхронизации, один раз', () async {
      api.createError = _offline();
      final saved = await repo.putCalendar(
        pickedPath: await pickedFile(),
        type: 'image',
        date: DateTime(2026, 12, 23),
        noteTitle: 'T',
      );
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect((await repo.getEntryById(saved.id))!.backendNoteId, isNull);

      api.createError = null;
      await Future.wait([repo.syncFromBackend(), repo.syncFromBackend()]);
      await _eventually(() async => (await repo.getEntryById(saved.id))!.backendNoteId != null);
      await repo.syncFromBackend();
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(api.created, hasLength(1));
    });
  });

  group('синхронизация', () {
    test('новая циклическая заметка с сервера: правило берётся из полной заметки, повторы видны сразу', () async {
      api.meta = [
        _meta('n1', date: '2026-12-23', lifecycle: 'recurring', occurrences: ['2027-01-23', '2027-02-23']),
      ];
      api.notes['n1'] = _note('n1', date: '2026-12-23', lifecycle: 'recurring', rule: 'FREQ=MONTHLY', title: 'T');

      await repo.syncFromBackend();

      final feb = await repo.getCalendarsByDate(DateTime(2027, 2, 23));
      expect(feb.single.backendNoteId, 'n1');
      expect(feb.single.recurrenceRule, 'FREQ=MONTHLY');
      // Одна строка на заметку, а не по строке на повтор.
      expect(await db.select(db.calendarEntries).get(), hasLength(1));
    });

    test('правило есть в fields=meta — полная заметка не запрашивается', () async {
      api.meta = [_meta('n1', date: '2026-12-23', lifecycle: 'recurring', rule: 'FREQ=WEEKLY')];
      await repo.syncFromBackend();
      expect(api.fetched, isEmpty);
      expect((await repo.getCalendarsByDate(DateTime(2026, 12, 30))).single.backendNoteId, 'n1');
    });

    test('правило сменили на другом устройстве — подтягивается', () async {
      final id = await syncedRow('n1', DateTime(2026, 12, 23), lifecycle: 'recurring', rule: 'FREQ=MONTHLY');
      api.meta = [
        _meta('n1', date: '2026-12-23', lifecycle: 'recurring', occurrences: ['2026-12-30', '2027-01-06']),
      ];
      api.notes['n1'] = _note('n1', date: '2026-12-23', lifecycle: 'recurring', rule: 'FREQ=WEEKLY', title: 'T');

      await repo.syncFromBackend();
      expect((await repo.getEntryById(id))!.recurrenceRule, 'FREQ=WEEKLY');
    });

    test('своё правило совпадает с датами сервера — лишних запросов нет', () async {
      await syncedRow('n1', DateTime(2026, 12, 23), lifecycle: 'recurring', rule: 'FREQ=MONTHLY');
      api.meta = [
        _meta('n1', date: '2026-12-23', lifecycle: 'recurring', occurrences: ['2027-01-23', '2027-02-23']),
      ];
      await repo.syncFromBackend();
      expect(api.fetched, isEmpty);
    });

    test('заметку удалили на сервере — исчезает с телефона', () async {
      final now = DateTime.now();
      final id = await syncedRow('gone', DateTime(now.year, now.month + 1, 5));
      api.meta = [];

      await repo.syncFromBackend();
      expect(await repo.getEntryById(id), isNull);
    });

    test('пропала из списка, но на сервере есть — остаётся', () async {
      final now = DateTime.now();
      final id = await syncedRow('n1', DateTime(now.year, now.month + 1, 5));
      api.notes['n1'] = _note('n1', title: 'T');
      api.meta = [];

      await repo.syncFromBackend();
      expect(await repo.getEntryById(id), isNotNull);
    });

    test('старый импорт по ссылке (сервер его не подтверждал) не удаляется', () async {
      final now = DateTime.now();
      final result = await local.insertSyncedEntry(
        localPath: '',
        originalName: 'image',
        extension: 'jpg',
        type: 'image',
        date: DateTime(now.year, now.month + 1, 5),
        title: 'чужая',
        backendNoteId: 'foreign',
      );
      api.meta = [];

      await repo.syncFromBackend();
      expect(await repo.getEntryById(result.id), isNotNull);
      expect(api.fetched, isEmpty);
    });

    test('ошибка сети при синхронизации ничего не удаляет', () async {
      final now = DateTime.now();
      final id = await syncedRow('n1', DateTime(now.year, now.month + 1, 5));
      final failing = SyncedNotesRepository(local, _OfflineApi());

      await expectLater(failing.syncFromBackend(), throwsA(isA<DioException>()));
      expect(await repo.getEntryById(id), isNotNull);
    });
  });

  group('удаление', () {
    test('циклическая удаляется целиком, на телефоне и на сервере', () async {
      final id = await syncedRow('n1', DateTime(2026, 12, 23), lifecycle: 'recurring', rule: 'FREQ=MONTHLY');
      final occurrence = (await repo.getCalendarsByDate(DateTime(2027, 4, 23))).single;

      await repo.deleteCalendar(occurrence);
      expect(api.deleted, ['n1']);
      expect(await repo.getEntryById(id), isNull);
      expect(await repo.getCalendarsByRange(DateTime(2027, 1, 1), DateTime(2027, 12, 31)), isEmpty);
    });

    test('нет сети — заметка остаётся, ошибка видна', () async {
      final id = await syncedRow('n1', DateTime(2026, 12, 23));
      api.deleteError = _offline();

      await expectLater(repo.deleteCalendar((await repo.getEntryById(id))!), throwsA(isA<DioException>()));
      expect(await repo.getEntryById(id), isNotNull);
    });

    test('на сервере её уже нет (404) — удаляется локально', () async {
      final id = await syncedRow('n1', DateTime(2026, 12, 23));
      api.deleteError = _http(404);

      await repo.deleteCalendar((await repo.getEntryById(id))!);
      expect(await repo.getEntryById(id), isNull);
    });

    test('удалённая заметка не возвращается из списка, запрошенного до удаления', () async {
      final id = await syncedRow('n1', DateTime(2026, 12, 23));
      await repo.deleteCalendar((await repo.getEntryById(id))!);
      api.meta = [_meta('n1', date: '2026-12-23')];

      await repo.syncFromBackend();
      expect(await db.select(db.calendarEntries).get(), isEmpty);
    });
  });

  group('правка', () {
    test('сервер отклонил (400) — заметка возвращается как была', () async {
      final id = await syncedRow('n1', DateTime(2026, 12, 23));
      api.updateError = _http(400);

      await expectLater(
        repo.updateCalendar((await repo.getEntryById(id))!, title: 'Новое', lifecycle: 'recurring', recurrenceRule: 'FREQ=WEEKLY'),
        throwsA(isA<DioException>()),
      );
      final entry = (await repo.getEntryById(id))!;
      expect(entry.title, 'T');
      expect(entry.lifecycle, 'one_time');
      expect(entry.recurrenceRule, isNull);
    });

    test('нет сети — тоже откат: иначе синхронизация молча вернула бы старое', () async {
      final id = await syncedRow('n1', DateTime(2026, 12, 23), lifecycle: 'recurring', rule: 'FREQ=MONTHLY');
      api.updateError = _offline();

      await expectLater(
        repo.updateCalendar((await repo.getEntryById(id))!, title: 'T', lifecycle: 'one_time'),
        throwsA(isA<DioException>()),
      );
      expect((await repo.getEntryById(id))!.recurrenceRule, 'FREQ=MONTHLY');
    });

    test('правка с повтора меняет всю серию; перевод в разовую уходит без правила', () async {
      final id = await syncedRow('n1', DateTime(2026, 12, 23), lifecycle: 'recurring', rule: 'FREQ=MONTHLY');
      final occurrence = (await repo.getCalendarsByDate(DateTime(2027, 5, 23))).single;

      await repo.updateCalendar(occurrence, title: 'T', lifecycle: 'one_time');
      expect(api.updated.single, {'id': 'n1', 'title': 'T', 'lifecycle': 'one_time', 'recurrence_rule': null});
      final entry = (await repo.getEntryById(id))!;
      expect(entry.date, DateTime(2026, 12, 23));
      expect(entry.recurrenceRule, isNull);
    });
  });

  group('база', () {
    test('старые строки-повторы схлопываются в одну, напоминание переносится', () async {
      Future<int> row(DateTime date, {int? reminder, String? backendId = 'n1', String? rule}) {
        return db.into(db.calendarEntries).insert(CalendarEntriesCompanion.insert(
              localPath: 'stored_media/a.jpg',
              originalName: 'a',
              extension: 'jpg',
              type: 'image',
              date: date,
              backendNoteId: Value(backendId),
              lifecycle: const Value('recurring'),
              recurrenceRule: Value(rule),
              reminderMinutes: Value(reminder),
            ));
      }

      final master = await row(DateTime(2026, 12, 23), rule: 'FREQ=MONTHLY');
      await row(DateTime(2027, 1, 23));
      await row(DateTime(2027, 2, 23), reminder: 3 * 24 * 60);
      await row(DateTime(2027, 3, 23));
      final localOnly = await row(DateTime(2027, 1, 5), backendId: null);

      await db.collapseLegacyOccurrenceRows();

      final rows = await db.select(db.calendarEntries).get();
      expect(rows.map((r) => r.id).toSet(), {master, localOnly});
      expect(rows.firstWhere((r) => r.id == master).reminderMinutes, 3 * 24 * 60);
    });

    test('обновление с версии 10: дубли-повторы убираются, новые поля появляются', () async {
      final old = AppDatabase.forTesting(NativeDatabase.memory(setup: (raw) {
        raw.execute('''
          CREATE TABLE calendar_entries (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT, local_path TEXT NOT NULL,
            original_name TEXT NOT NULL, extension TEXT NOT NULL, type TEXT NOT NULL,
            date INTEGER NOT NULL, reminder_minutes INTEGER NULL, reminder_at INTEGER NULL,
            title TEXT NULL, backend_note_id TEXT NULL, title_audio_path TEXT NULL,
            lifecycle TEXT NOT NULL DEFAULT 'one_time', recurrence_rule TEXT NULL,
            is_completed INTEGER NOT NULL DEFAULT 0)
        ''');
        raw.execute('CREATE TABLE auth_tokens (access_token TEXT NOT NULL PRIMARY KEY, refresh_token TEXT NOT NULL)');
        raw.execute('CREATE TABLE security_settings (id INTEGER NOT NULL PRIMARY KEY, pin_hash TEXT NULL)');
        final dec23 = DateTime(2026, 12, 23).millisecondsSinceEpoch ~/ 1000;
        final jan23 = DateTime(2027, 1, 23).millisecondsSinceEpoch ~/ 1000;
        raw.execute(
          "INSERT INTO calendar_entries (local_path, original_name, extension, type, date, backend_note_id, lifecycle, recurrence_rule) "
          "VALUES ('', 'a', 'jpg', 'image', $dec23, 'n1', 'recurring', 'FREQ=MONTHLY'), "
          "('', 'a', 'jpg', 'image', $jan23, 'n1', 'recurring', NULL)",
        );
        raw.execute('PRAGMA user_version = 10');
      }));
      addTearDown(old.close);

      final rows = await old.select(old.calendarEntries).get();
      expect(rows, hasLength(1));
      expect(rows.single.recurrenceRule, 'FREQ=MONTHLY');
      expect(rows.single.remoteConfirmed, isFalse);
      expect(rows.single.pendingUpload, isFalse);
    });

    test('заметка с сервера не дублируется при параллельной вставке', () async {
      final results = await Future.wait([
        syncedRow('n1', DateTime(2026, 12, 23)),
        syncedRow('n1', DateTime(2026, 12, 23)),
      ]);
      expect(results[0], results[1]);
      expect(await db.select(db.calendarEntries).get(), hasLength(1));
    });

    test('есть ли заметки дальше — учитывает повторы', () async {
      await syncedRow('n1', DateTime(2026, 12, 23), lifecycle: 'recurring', rule: 'FREQ=YEARLY');
      expect(await local.hasEntriesBetween(DateTime(2030, 1, 1), DateTime(2030, 12, 31)), isTrue);
      expect(await local.hasEntriesBetween(DateTime(2030, 1, 1), DateTime(2030, 11, 30)), isFalse);
    });
  });
}

class _OfflineApi extends FakeNotesApi {
  @override
  Future<List<NoteMetadataModel>> getAllMetadata({required String from, required String to}) async => throw _offline();
}
