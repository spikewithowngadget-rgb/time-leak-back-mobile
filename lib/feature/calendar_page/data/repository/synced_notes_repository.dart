import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:time_leak_flutter/core/storage/media_paths.dart';
import 'package:time_leak_flutter/feature/calendar_page/data/models/calendar_entry_model.dart';
import 'package:time_leak_flutter/feature/calendar_page/data/repository/calendar_repository.dart';
import 'package:time_leak_flutter/feature/core/data/model/note_model.dart';
import 'package:time_leak_flutter/feature/core/data/repository/notes_repository.dart';
import 'package:time_leak_flutter/feature/notification/reminder_schedule.dart';

/// Заметки: локальная база + сервер.
///
/// Всё, что делает пользователь, сначала пишется в локальную базу — календарь
/// и напоминания обновляются сразу, без ожидания сети. Повторы циклических
/// заметок считаются по правилу при чтении (см. [CalendarRepository]), поэтому
/// после сохранения «ежемесячно» все месяцы видны сразу.
///
/// Сервер — источник правды для заметок, которые уже на нём есть:
/// синхронизация приносит чужие правки, новые заметки с других устройств
/// и удаления.
class SyncedNotesRepository {
  final CalendarRepository _local;
  final NotesRepository _api;

  SyncedNotesRepository(this._local, this._api);

  /// Сколько лет вперёд запрашиваются метаданные.
  static const int syncYearsAhead = 10;

  /// Сколько пропавших из списка заметок проверять по одной за синхронизацию.
  static const int _maxMissingChecks = 20;

  /// Записи, которые прямо сейчас отправляются (POST): повторная отправка
  /// из синхронизации создала бы на сервере дубль.
  final Set<int> _uploading = {};

  /// Заметки, удалённые на этом телефоне за время работы приложения. Список
  /// метаданных, запрошенный до удаления, не должен вернуть их обратно.
  final Set<String> _deletedBackendIds = {};

  Future<void>? _syncRunning;
  bool _syncAgain = false;

  // --- Чтение ---

  Future<List<CalendarEntryModel>> getCalendarsByDate(DateTime date) => _local.getCalendarsByDate(date);

  Future<List<CalendarEntryModel>> getCalendarsByRange(DateTime start, DateTime end) =>
      _local.getCalendarsByRange(start, end);

  Future<bool> hasEntriesBetween(DateTime start, DateTime end) => _local.hasEntriesBetween(start, end);

  Stream<List<CalendarEntryModel>> watchCalendarsByDate(DateTime date) => _local.watchCalendarsByDate(date);

  Stream<List<CalendarEntryModel>> watchCalendarsByRange(DateTime start, DateTime end) =>
      _local.watchCalendarsByRange(start, end);

  Stream<int> watchUpcomingEntriesCount() => _local.watchUpcomingEntriesCount();

  Stream<int> watchEntriesCount() => _local.watchEntriesCount();

  Future<List<CalendarEntryModel>> getEntriesWithReminder() => _local.getEntriesWithReminder();

  Future<CalendarEntryModel?> getEntryById(int id) => _local.getEntryById(id);

  // --- Создание ---

  Future<({int id, String localPath})> putCalendar({
    required String pickedPath,
    required String type,
    required DateTime date,
    required String noteTitle,
    String? title,
    String lifecycle = 'one_time',
    String? recurrenceRule,
    String? titleAudioPath,
  }) async {
    final result = await _local.putCalendar(
      pickedPath: pickedPath,
      type: type,
      date: date,
      title: title ?? noteTitle,
      lifecycle: lifecycle,
      recurrenceRule: recurrenceRule,
      titleAudioPath: titleAudioPath,
    );
    unawaited(_upload(result.id));
    return result;
  }

  /// Отправить созданную на телефоне заметку на сервер. Берутся текущие поля
  /// записи, поэтому правки, сделанные до отправки, уходят вместе с ней.
  /// Если не получилось (нет сети), запись остаётся с `pendingUpload` и уйдёт
  /// при следующей синхронизации.
  Future<void> _upload(int entryId) async {
    if (!_uploading.add(entryId)) return;
    try {
      final entry = await _local.getEntryById(entryId);
      if (entry == null || (entry.backendNoteId?.isNotEmpty ?? false)) return;
      if (!entry.isFileDownloaded || !await File(entry.localPath).exists()) return;
      final audio = entry.hasTitleAudio && await File(entry.titleAudioPath!).exists() ? entry.titleAudioPath : null;

      final note = await _api.createNote(
        noteType: _apiNoteType(entry.type),
        noteDate: formatNoteDate(entry.seriesStart),
        title: entry.title,
        lifecycle: entry.lifecycle,
        recurrenceRule: entry.isRecurring ? entry.recurrenceRule : null,
        filePaths: [entry.localPath],
        titleAudioPath: audio,
      );

      final current = await _local.getEntryById(entryId);
      if (current == null) {
        // Заметку удалили, пока она отправлялась, — убираем и с сервера.
        _deletedBackendIds.add(note.id);
        try {
          await _api.deleteNote(note.id);
        } catch (_) {}
        return;
      }
      await _local.markUploaded(entryId, note.id);
      await _sendEditsMadeDuringUpload(note.id, sent: entry, current: current);
    } catch (e) {
      debugPrint('SyncedNotesRepository: заметка $entryId не отправлена, повторим при синхронизации: $e');
    } finally {
      _uploading.remove(entryId);
    }
  }

  /// Пока шёл POST, заметку могли отредактировать — досылаем разницу.
  Future<void> _sendEditsMadeDuringUpload(
    String backendId, {
    required CalendarEntryModel sent,
    required CalendarEntryModel current,
  }) async {
    final titleChanged = current.title != sent.title;
    final typeChanged = current.lifecycle != sent.lifecycle || current.recurrenceRule != sent.recurrenceRule;
    final audioChanged = current.titleAudioPath != sent.titleAudioPath;
    if (!titleChanged && !typeChanged && !audioChanged) return;
    try {
      if (audioChanged && !current.hasTitleAudio) await _api.deleteTitleAudio(backendId);
      await _api.updateNote(
        id: backendId,
        noteType: _apiNoteType(current.type),
        title: titleChanged ? current.title : null,
        lifecycle: typeChanged ? current.lifecycle : null,
        recurrenceRule: typeChanged && current.isRecurring ? current.recurrenceRule : null,
        titleAudioPath: audioChanged && current.hasTitleAudio ? current.titleAudioPath : null,
      );
    } catch (e) {
      debugPrint('SyncedNotesRepository: правка заметки $backendId во время отправки не дошла: $e');
    }
  }

  Future<void> _uploadPending() async {
    try {
      for (final entry in await _local.getPendingUploads()) {
        await _upload(entry.id);
      }
    } catch (e) {
      debugPrint('SyncedNotesRepository: повторная отправка: $e');
    }
  }

  // --- Правка ---

  /// Правка заметки пользователем. Локально применяется сразу; если сервер
  /// её не принял (ошибка запроса, нет сети), заметка возвращается как была
  /// и ошибка пробрасывается — иначе следующая синхронизация молча откатила
  /// бы правку, а пользователь думал бы, что всё сохранилось.
  Future<void> updateCalendar(
    CalendarEntryModel model, {
    String? title,
    String? lifecycle,
    String? recurrenceRule,
    String? titleAudioPath,
    bool removeTitleAudio = false,
  }) async {
    final before = await _local.getEntryById(model.id) ?? model;

    await _local.updateCalendar(model, title: title, lifecycle: lifecycle, recurrenceRule: recurrenceRule);

    // Старый файл аудио удаляется только после того, как правка принята.
    final String? previousAudio = before.titleAudioPath;
    String? storedAudio;
    if (titleAudioPath != null && titleAudioPath.isNotEmpty) {
      storedAudio = await _local.storeTitleAudio(model.id, titleAudioPath);
    } else if (removeTitleAudio) {
      await _local.updateTitleAudioPath(model.id, null);
    }
    final bool audioReplaced = storedAudio != null || removeTitleAudio;

    Future<void> dropPreviousAudio() async {
      if (audioReplaced && previousAudio != null && previousAudio != storedAudio) {
        await _deleteFileQuietly(previousAudio);
      }
    }

    final backendId = before.backendNoteId;
    if (backendId == null || backendId.isEmpty) {
      // Заметка ещё не на сервере — уйдёт целиком при отправке.
      await dropPreviousAudio();
      return;
    }

    try {
      if (removeTitleAudio && storedAudio == null && previousAudio != null) {
        await _api.deleteTitleAudio(backendId);
      }
      await _api.updateNote(
        id: backendId,
        noteType: _apiNoteType(before.type),
        title: title,
        lifecycle: lifecycle,
        recurrenceRule: recurrenceRule,
        titleAudioPath: storedAudio,
      );
    } catch (e) {
      final code = e is DioException ? (e.response?.statusCode ?? 0) : 0;
      // 404 — заметки на сервере уже нет (синхронизация уберёт её), 403 —
      // чужая заметка из старого импорта по ссылке. Сервер такую правку не
      // примет никогда, а для пользователя заметка локальная: правку оставляем.
      if (code != 404 && code != 403) {
        await _local.restoreEditableFields(before);
        if (storedAudio != null) await _deleteFileQuietly(storedAudio);
        rethrow;
      }
    }
    await dropPreviousAudio();
  }

  Future<void> updateReminder(int entryId, int? minutes) => _local.updateReminder(entryId, minutes);

  // --- Удаление ---

  /// Удаляет заметку целиком — для циклической это вся серия, и на телефоне,
  /// и на сервере. Если сервер недоступен, заметка не удаляется: иначе
  /// следующая синхронизация вернула бы её.
  Future<void> deleteCalendar(CalendarEntryModel model) async {
    final fresh = await _local.getEntryById(model.id) ?? model;
    final backendId = fresh.backendNoteId;
    if (backendId != null && backendId.isNotEmpty) {
      try {
        await _api.deleteNote(backendId);
      } on DioException catch (e) {
        final code = e.response?.statusCode ?? 0;
        // 404/410 — на сервере её уже нет, 403 — чужая заметка (старый импорт).
        if (code != 404 && code != 410 && code != 403) rethrow;
      }
      _deletedBackendIds.add(backendId);
    }
    await _local.deleteCalendar(fresh);
  }

  Future<void> downloadCalendar(CalendarEntryModel model) => _local.downloadCalendar(model);

  // --- Share ---

  Future<ShareResponse> shareNote(String backendNoteId, {int? expiresIn}) {
    return _api.shareNote(backendNoteId, expiresIn: expiresIn);
  }

  Future<SharedNoteModel> getSharedNote(String token) {
    return _api.getSharedNote(token);
  }

  // --- Импорт по ссылке ---

  /// Сохраняет чужую заметку из ссылки к себе. На сервере создаётся своя
  /// копия (как в вебе): иначе заметку нельзя было бы ни изменить, ни
  /// удалить, ни увидеть на другом устройстве.
  Future<void> importSharedNote(SharedNoteModel shared) async {
    if (shared.noteFiles.isEmpty) return;

    final firstUrl = shared.noteFiles.first;
    final (type, extension, name) = _parseNoteFileUrl(firstUrl);
    final savePath = await _local.generateStoredPath(extension);
    await _api.downloadToPath(firstUrl, savePath);
    if (!await File(savePath).exists()) throw const FileSystemException('Файл заметки не скачался');

    final audioUrl = shared.titleAudioUrl;
    final String? audioPath = audioUrl != null ? await _downloadAudioFile(audioUrl, 'shared') : null;

    final result = await _local.insertSyncedEntry(
      localPath: savePath,
      originalName: name,
      extension: extension,
      type: type,
      date: parseNoteDay(shared.noteDate) ?? DateTime.now(),
      title: shared.title ?? shared.noteType,
      lifecycle: shared.lifecycle,
      recurrenceRule: shared.recurrenceRule,
      isCompleted: shared.isCompleted,
      titleAudioPath: audioPath,
      pendingUpload: true,
    );
    unawaited(_upload(result.id));
  }

  // --- Синхронизация метаданных ---

  /// Привести локальную базу к серверу. Параллельные вызовы схлопываются:
  /// если синхронизация уже идёт, она повторится ещё раз по завершении.
  /// Ошибка последнего прохода пробрасывается.
  Future<void> syncFromBackend() {
    final running = _syncRunning;
    if (running != null) {
      _syncAgain = true;
      return running;
    }
    final future = _syncLoop().whenComplete(() => _syncRunning = null);
    _syncRunning = future;
    return future;
  }

  Future<void> _syncLoop() async {
    Object? error;
    StackTrace? stack;
    do {
      _syncAgain = false;
      try {
        await _syncOnce();
        error = null;
      } catch (e, st) {
        error = e;
        stack = st;
      }
    } while (_syncAgain);
    if (error != null) Error.throwWithStackTrace(error, stack!);
  }

  Future<void> _syncOnce() async {
    // Заметки, не дошедшие до сервера, отправляются параллельно: большой
    // файл не должен задерживать обновление календаря.
    unawaited(_uploadPending());

    final now = DateTime.now();
    final windowStart = DateTime(now.year, now.month, 1);
    final windowEnd = DateTime(now.year + syncYearsAhead, 12, 31);

    // Снимок до запроса: заметка, созданная во время синхронизации, в него не
    // попадёт и не будет сочтена удалённой.
    final known = await _local.getConfirmedRemoteEntries();

    final metadata = await _api.getAllMetadata(from: formatNoteDate(windowStart), to: formatNoteDate(windowEnd));

    // Сначала всё, что требует сети, потом все записи одной транзакцией —
    // и только то, что действительно изменилось: обычная синхронизация без
    // изменений не трогает базу и не перерисовывает календарь.
    final seen = <String>{};
    final writes = <Future<void> Function()>[];
    for (final meta in metadata) {
      seen.add(meta.id);
      if (_deletedBackendIds.contains(meta.id)) continue;
      final write = await _planMetadata(meta);
      if (write != null) writes.add(write);
    }
    if (writes.isNotEmpty) {
      await _local.transaction(() async {
        for (final write in writes) {
          await write();
        }
      });
    }

    await _reconcileMissing(known, seen, windowStart, windowEnd);
  }

  /// Что записать в базу по метаданным [meta]; null — ничего не изменилось.
  Future<Future<void> Function()?> _planMetadata(NoteMetadataModel meta) async {
    final existing = await _local.getEntryByBackendNoteId(meta.id);
    final recurring = meta.lifecycle == 'recurring';
    final start = meta.noteDay ?? existing?.seriesStart ?? meta.calendarDate;
    final title = meta.title ?? meta.noteType;

    String? rule;
    if (recurring) {
      rule = meta.recurrenceRule;
      if (rule == null) {
        // В `fields=meta` правила может не быть. Своё правило оставляем,
        // если оно даёт те же даты, что сервер; иначе (правило сменили на
        // другом устройстве или его ещё нет) берём полную заметку.
        final localRule = existing?.recurrenceRule;
        final matches = localRule != null &&
            occurrencesMatchRule(start: start, rule: localRule, serverDates: meta.occurrenceDays);
        rule = matches ? localRule : (await _fetchNote(meta.id))?.recurrenceRule ?? localRule;
      }
    }

    if (existing == null) {
      return () => _local.insertSyncedEntry(
            localPath: '',
            originalName: meta.noteType,
            extension: _extensionForType(meta.fileType),
            type: _mapFileType(meta.fileType),
            date: start,
            title: title,
            backendNoteId: meta.id,
            lifecycle: meta.lifecycle,
            recurrenceRule: rule,
            isCompleted: meta.isCompleted,
            remoteConfirmed: true,
          );
    }

    return _planRemoteUpdate(
      existing,
      title: title,
      lifecycle: meta.lifecycle,
      recurrenceRule: rule,
      isCompleted: meta.isCompleted,
      date: meta.noteDay,
    );
  }

  /// Запись состояния с сервера в [existing]; null — оно уже такое же.
  Future<void> Function()? _planRemoteUpdate(
    CalendarEntryModel existing, {
    required String title,
    required String lifecycle,
    required String? recurrenceRule,
    required bool isCompleted,
    DateTime? date,
  }) {
    final rule = lifecycle == 'recurring' ? recurrenceRule : null;
    final start = existing.seriesStart;
    final sameDate = date == null || (date.year == start.year && date.month == start.month && date.day == start.day);
    final unchanged = existing.remoteConfirmed &&
        existing.title == title &&
        existing.lifecycle == lifecycle &&
        existing.recurrenceRule == rule &&
        existing.isCompleted == isCompleted &&
        sameDate;
    if (unchanged) return null;
    return () => _local.updateFromRemote(
          existing.id,
          title: title,
          lifecycle: lifecycle,
          recurrenceRule: rule,
          isCompleted: isCompleted,
          date: date,
        );
  }

  /// Заметки, которые сервер раньше подтверждал, но которых нет в ответе.
  /// Каждую проверяем отдельным запросом и удаляем, только если сервер прямо
  /// ответил «нет такой» (404/410): сбой или неполный список не должен
  /// стоить пользователю заметки.
  Future<void> _reconcileMissing(
    List<CalendarEntryModel> known,
    Set<String> seen,
    DateTime windowStart,
    DateTime windowEnd,
  ) async {
    var checks = 0;
    for (final entry in known) {
      final backendId = entry.backendNoteId!;
      if (seen.contains(backendId) || _deletedBackendIds.contains(backendId)) continue;

      // Даты заметки вне окна запроса — её и не должно было быть в ответе.
      final inWindow = occurrencesBetween(
        start: entry.seriesStart,
        rule: entry.isRecurring ? entry.recurrenceRule : null,
        from: windowStart,
        until: windowEnd,
      ).isNotEmpty;
      if (!inWindow) continue;

      if (checks++ >= _maxMissingChecks) break;
      try {
        final note = await _api.getNoteById(backendId);
        await _applyFullNote(entry, note);
      } on DioException catch (e) {
        final code = e.response?.statusCode;
        if (code == 404 || code == 410) {
          debugPrint('SyncedNotesRepository: заметки $backendId больше нет на сервере — удаляем локально');
          await _local.deleteEntryById(entry.id);
        }
      } catch (e) {
        debugPrint('SyncedNotesRepository: проверка заметки $backendId: $e');
      }
    }
  }

  Future<NoteModel?> _fetchNote(String id) async {
    try {
      return await _api.getNoteById(id);
    } catch (e) {
      debugPrint('SyncedNotesRepository: не удалось получить заметку $id: $e');
      return null;
    }
  }

  /// Поля полной заметки с сервера → локальная запись [existing].
  Future<void> _applyFullNote(CalendarEntryModel existing, NoteModel note) async {
    final recurring = note.lifecycle == 'recurring';
    final write = _planRemoteUpdate(
      existing,
      title: note.title ?? note.noteType,
      lifecycle: note.lifecycle,
      // Сервер обязан вернуть правило; если не вернул — своё не теряем,
      // иначе напоминания перестали бы повторяться.
      recurrenceRule: recurring ? (note.recurrenceRule ?? existing.recurrenceRule) : null,
      isCompleted: note.isCompleted,
      date: note.noteDay,
    );
    if (write != null) await write();
  }

  // --- Загрузка дня (файлы) ---

  Future<void> loadDayFromBackend(DateTime date) async {
    final response = await _api.getNotesByDate(formatNoteDate(date));

    for (final note in response.data) {
      if (_deletedBackendIds.contains(note.id)) continue;
      final existing = await _local.getEntryByBackendNoteId(note.id);

      if (existing != null) {
        await _applyFullNote(existing, note);
        if (note.titleAudioUrl != null && !existing.hasTitleAudio) {
          unawaited(_downloadTitleAudio(existing.id, note.titleAudioUrl!));
        }
        if (existing.isFileDownloaded && await File(existing.localPath).exists()) continue;
      }

      if (note.noteFiles.isEmpty) continue;

      final firstUrl = note.noteFiles.first;
      final (type, extension, name) = _parseNoteFileUrl(firstUrl);
      final savePath = await _local.generateStoredPath(extension);

      try {
        await _api.downloadToPath(firstUrl, savePath);
      } catch (_) {
        continue;
      }
      if (!await File(savePath).exists()) continue;

      if (existing != null) {
        await _local.updateEntryFile(existing.id, localPath: savePath, originalName: name, extension: extension, type: type);
        continue;
      }

      final result = await _local.insertSyncedEntry(
        localPath: savePath,
        originalName: name,
        extension: extension,
        type: type,
        date: note.calendarDate,
        title: note.title ?? note.noteType,
        backendNoteId: note.id,
        lifecycle: note.lifecycle,
        recurrenceRule: note.recurrenceRule,
        isCompleted: note.isCompleted,
        remoteConfirmed: true,
      );
      if (!result.inserted) {
        // Пока качался файл, заметку добавила синхронизация (без файла).
        final row = await _local.getEntryById(result.id);
        if (row != null && !row.isFileDownloaded) {
          await _local.updateEntryFile(row.id, localPath: savePath, originalName: name, extension: extension, type: type);
        } else {
          await _deleteFileQuietly(savePath);
        }
      }
      if (note.titleAudioUrl != null) {
        unawaited(_downloadTitleAudio(result.id, note.titleAudioUrl!));
      }
    }
  }

  Future<void> _downloadTitleAudio(int entryId, String audioUrl) async {
    final path = await _downloadAudioFile(audioUrl, '$entryId');
    if (path == null) return;
    final entry = await _local.getEntryById(entryId);
    if (entry == null || entry.hasTitleAudio) {
      // Заметку удалили или аудио уже есть — лишний файл не храним.
      await _deleteFileQuietly(path);
      return;
    }
    await _local.updateTitleAudioPath(entryId, path);
  }

  /// Скачать аудио заголовка в постоянное хранилище. null — не получилось.
  Future<String?> _downloadAudioFile(String audioUrl, String prefix) async {
    try {
      final audioDir = Directory(MediaPaths.folder);
      if (!await audioDir.exists()) await audioDir.create(recursive: true);
      final savePath = p.join(audioDir.path, '${prefix}_${DateTime.now().millisecondsSinceEpoch}.m4a');
      await _api.downloadToPath(audioUrl, savePath);
      return await File(savePath).exists() ? savePath : null;
    } catch (_) {
      return null;
    }
  }

  // --- Вспомогательные ---

  static String _apiNoteType(String type) => type == 'doc' ? 'document' : type;

  static Future<void> _deleteFileQuietly(String path) async {
    try {
      final file = File(path);
      if (await file.exists()) await file.delete();
    } catch (_) {}
  }

  static (String type, String extension, String name) _parseNoteFileUrl(String url) {
    final uri = Uri.parse(url);
    final segments = uri.pathSegments;
    String type = 'document';
    String extension = 'bin';
    String name = 'file';
    if (segments.length >= 2) {
      type = segments[segments.length - 2];
      final last = segments.last;
      final dot = last.lastIndexOf('.');
      if (dot > 0) {
        extension = last.substring(dot + 1);
        name = last.substring(0, dot);
      } else {
        name = last;
      }
    }
    return (type, extension, name);
  }

  static String _mapFileType(String apiFileType) {
    return switch (apiFileType) {
      'document' => 'doc',
      '' => 'doc',
      _ => apiFileType,
    };
  }

  static String _extensionForType(String apiFileType) {
    return switch (apiFileType) {
      'image' => 'jpg',
      'video' => 'mp4',
      'audio' => 'm4a',
      'document' => 'pdf',
      _ => 'bin',
    };
  }
}
