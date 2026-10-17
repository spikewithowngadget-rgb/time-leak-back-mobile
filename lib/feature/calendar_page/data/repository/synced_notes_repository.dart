import 'dart:async';

import 'package:time_leak_flutter/core/dependencies/injection.dart';
import 'package:time_leak_flutter/feature/calendar_page/data/models/calendar_entry_model.dart';
import 'package:time_leak_flutter/feature/calendar_page/data/repository/calendar_repository.dart';
import 'package:time_leak_flutter/feature/core/data/model/note_model.dart';
import 'package:time_leak_flutter/feature/core/data/repository/notes_repository.dart';
import 'package:time_leak_flutter/feature/locale/cubit/locale_cubit.dart';
import 'package:time_leak_flutter/l10n/app_localizations.dart';
import 'package:time_leak_flutter/l10n/calendar_default_note_title.dart';

/// Единый репозиторий: локальный календарь (CalendarRepository) + API заметок (NotesRepository).
/// Все записи хранятся локально с привязкой к id бэкенда (backend_note_id); создание/обновление/удаление синхронно с API.
class SyncedNotesRepository {
  final CalendarRepository _local;
  final NotesRepository _api;

  SyncedNotesRepository(this._local, this._api);

  // --- Чтение: только локальный источник ---

  Future<List<CalendarEntryModel>> getCalendarsByDate(DateTime date) => _local.getCalendarsByDate(date);

  Future<List<CalendarEntryModel>> getCalendarsByRange(DateTime start, DateTime end) =>
      _local.getCalendarsByRange(start, end);

  Stream<List<CalendarEntryModel>> watchCalendarsByDate(DateTime date) => _local.watchCalendarsByDate(date);

  Stream<List<CalendarEntryModel>> watchCalendarsByRange(DateTime start, DateTime end) =>
      _local.watchCalendarsByRange(start, end);

  /// Число записей с сегодня и дальше (локальные + с бэка) — для бейджа на иконке.
  Stream<int> watchUpcomingEntriesCount() => _local.watchUpcomingEntriesCount();

  /// Общее число записей (то же, что сумма красных бейджей по всем дням).
  Stream<int> watchEntriesCount() => _local.watchEntriesCount();

  // --- Запись: локально + синхронизация с API ---

  /// Добавить запись: сохраняем локально, затем создаём заметку на бэке и сохраняем backend id.
  Future<({int id, String localPath})> putCalendar({
    required String pickedPath,
    required String type,
    required DateTime date,
    required String noteTitle,
  }) async {
    final result = await _local.putCalendar(pickedPath: pickedPath, type: type, date: date, title: noteTitle);

    unawaited(() async {
      try {
        final note = await _api.createNote(
          noteType: noteTitle,
          noteDate: formatNoteDate(date),
          filePaths: [result.localPath],
        );
        await _local.setBackendNoteId(result.id, note.id);
      } catch (_) {}
    }());

    return result;
  }

  /// Обновить запись: локально и на бэке (если есть backendNoteId).
  Future<void> updateCalendar(
    CalendarEntryModel model, {
    String? originalName,
    DateTime? date,
    int? reminderMinutes,
    String? title,
  }) async {
    await _local.updateCalendar(
      model,
      originalName: originalName,
      date: date,
      reminderMinutes: reminderMinutes,
      title: title,
    );
    final backendId = model.backendNoteId;
    if (backendId != null && backendId.isNotEmpty) {
      try {
        await _api.updateNote(
          id: backendId,
          noteType:
              title ??
              model.title ??
              calendarDefaultNoteTitle(lookupAppLocalizations(sl<LocaleCubit>().state), model.date),
          noteDate: date != null ? formatNoteDate(date) : null,
        );
      } catch (_) {}
    }
  }

  /// Обновить только напоминание (только локально).
  Future<void> updateReminder(int entryId, int? minutes) => _local.updateReminder(entryId, minutes);

  /// Привязать локальную запись к id бэка (внутренний метод).
  Future<void> setBackendNoteId(int entryId, String backendNoteId) =>
      _local.setBackendNoteId(entryId, backendNoteId);

  /// Удалить запись: сначала на бэке (если есть backendNoteId), затем локально и файл.
  Future<void> deleteCalendar(CalendarEntryModel model) async {
    final backendId = model.backendNoteId;
    if (backendId != null && backendId.isNotEmpty) {
      try {
        await _api.deleteNote(backendId);
      } catch (_) {}
    }
    await _local.deleteCalendar(model);
  }

  /// Скачать файл в папку «Загрузки».
  Future<void> downloadCalendar(CalendarEntryModel model) => _local.downloadCalendar(model);

  // --- Синхронизация метаданных (для бейджей на календаре) ---

  /// Синхронизация с бэком: загрузить **метаданные** заметок и создать записи-заглушки в БД.
  /// Файлы НЕ скачиваются — только бейджи на календаре.
  Future<void> syncFromBackend() async {
    final now = DateTime.now();
    final from = formatNoteDate(DateTime(now.year, now.month, 1));
    final to = formatNoteDate(DateTime(now.year + 10, 12, 31));

    final metadata = await _api.getAllMetadata(from: from, to: to);
    for (final meta in metadata) {
      final alreadyExists = await _local.hasEntryWithBackendNoteId(meta.id);
      if (alreadyExists) continue;

      final type = _mapFileType(meta.fileType);
      await _local.insertSyncedEntry(
        localPath: '',
        originalName: meta.noteType,
        extension: _extensionForType(meta.fileType),
        type: type,
        date: meta.calendarDate,
        title: meta.noteType,
        backendNoteId: meta.id,
      );
    }
  }

  // --- Lazy-загрузка файлов для конкретного дня ---

  /// Загрузить полные заметки за день с API и скачать файлы.
  /// Вызывается при тапе на день в календаре.
  Future<void> loadDayFromBackend(DateTime date) async {
    final dateStr = formatNoteDate(date);
    final response = await _api.getNotesByDate(dateStr);

    for (final note in response.data) {
      final existing = await _local.getEntryByBackendNoteId(note.id);

      if (existing != null && existing.isFileDownloaded) continue;

      if (note.noteFiles.isEmpty) continue;

      final firstUrl = note.noteFiles.first;
      final (type, extension, name) = _parseNoteFileUrl(firstUrl);
      final savePath = await _local.generateStoredPath(extension);

      try {
        await _api.downloadToPath(firstUrl, savePath);
      } catch (_) {
        continue;
      }

      if (existing != null) {
        await _local.updateEntryFile(
          existing.id,
          localPath: savePath,
          originalName: name,
          extension: extension,
          type: type,
        );
      } else {
        await _local.insertSyncedEntry(
          localPath: savePath,
          originalName: name,
          extension: extension,
          type: type,
          date: note.calendarDate,
          title: note.noteType,
          backendNoteId: note.id,
        );
      }
    }
  }

  // --- Вспомогательные методы ---

  /// Из URL вида .../note-files/document/uuid.pdf извлечь type, extension, name.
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
