import 'dart:io';

import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:time_leak_flutter/core/storage/app_database.dart';
import 'package:time_leak_flutter/core/storage/base_repository.dart';
import 'package:time_leak_flutter/core/storage/media_paths.dart';
import 'package:time_leak_flutter/feature/calendar_page/data/models/calendar_entry_model.dart';
import 'package:time_leak_flutter/feature/notification/reminder_schedule.dart';

/// Локальная база заметок.
///
/// Одна заметка — одна строка. Циклическая заметка хранится один раз, со своей
/// исходной датой и правилом; её повторы на другие дни раскладываются при
/// чтении ([expandOccurrences]). Поэтому все методы чтения по дням и
/// диапазонам возвращают уже разложенные заметки, а правка, удаление и
/// напоминание по любой из них относятся ко всей серии.
class CalendarRepository {
  final BaseRepository<CalendarEntries, CalendarEntry> _baseRepo;
  final AppDatabase _db;

  CalendarRepository(this._baseRepo, this._db);

  /// Несколько записей одной транзакцией: подписчики (календарь, бейдж)
  /// получат одно обновление вместо десятков.
  Future<T> transaction<T>(Future<T> Function() action) => _db.transaction(action);

  // --- Get ---

  /// Строки, которые могут дать заметку в [start]…[end]: разовые с датой
  /// в диапазоне и циклические, начавшиеся не позже конца диапазона.
  SimpleSelectStatement<$CalendarEntriesTable, CalendarEntry> _selectTouching(DateTime start, DateTime end) {
    return _db.select(_db.calendarEntries)
      ..where(
        (t) =>
            t.date.isBetweenValues(start, end) |
            (t.lifecycle.equals('recurring') & t.recurrenceRule.isNotNull() & t.date.isSmallerOrEqualValue(end)),
      );
  }

  static List<CalendarEntryModel> _expand(List<CalendarEntry> rows, DateTime start, DateTime end) {
    return expandOccurrences(rows.map(CalendarEntryModel.fromEntity), from: start, until: end);
  }

  static (DateTime, DateTime) _dayBounds(DateTime date) {
    final startOfDay = DateTime(date.year, date.month, date.day);
    final endOfDay = startOfDay.add(const Duration(days: 1)).subtract(const Duration(microseconds: 1));
    return (startOfDay, endOfDay);
  }

  static List<CalendarEntryModel> _newestFirst(List<CalendarEntryModel> list) =>
      list..sort((a, b) => b.id.compareTo(a.id));

  Future<List<CalendarEntryModel>> getCalendarsByDate(DateTime date) async {
    final (start, end) = _dayBounds(date);
    return _newestFirst(_expand(await _selectTouching(start, end).get(), start, end));
  }

  Future<List<CalendarEntryModel>> getCalendarsByRange(DateTime start, DateTime end) async {
    return _expand(await _selectTouching(start, end).get(), start, end);
  }

  Stream<List<CalendarEntryModel>> watchCalendarsByDate(DateTime date) {
    final (start, end) = _dayBounds(date);
    return _selectTouching(start, end).watch().map((rows) => _newestFirst(_expand(rows, start, end)));
  }

  Stream<List<CalendarEntryModel>> watchCalendarsByRange(DateTime start, DateTime end) {
    return _selectTouching(start, end).watch().map((rows) => _expand(rows, start, end));
  }

  /// Есть ли хоть одна заметка (с учётом повторов) в [start]…[end].
  Future<bool> hasEntriesBetween(DateTime start, DateTime end) async {
    if (end.isBefore(start)) return false;
    final rows = await _selectTouching(start, end).get();
    return rows.any(
      (r) => occurrencesBetween(
        start: r.date,
        rule: r.lifecycle == 'recurring' ? r.recurrenceRule : null,
        from: start,
        until: end,
      ).isNotEmpty,
    );
  }

  /// Число заметок на ближайшие [upcomingCountDays] дней — для бейджа на иконке.
  Stream<int> watchUpcomingEntriesCount() {
    return _db.select(_db.calendarEntries).watch().map((rows) {
      final now = DateTime.now();
      return rows
          .where((e) => isUpcomingForCount(
                date: e.date,
                isRecurring: e.lifecycle == 'recurring',
                recurrenceRule: e.recurrenceRule,
                isCompleted: e.isCompleted,
                now: now,
              ))
          .length;
    });
  }

  /// Заметки с заданным напоминанием — источник для [ReminderScheduler].
  Future<List<CalendarEntryModel>> getEntriesWithReminder() async {
    final list = await (_db.select(
      _db.calendarEntries,
    )..where((t) => t.reminderMinutes.isBiggerThanValue(0))).get();
    return list.map((e) => CalendarEntryModel.fromEntity(e)).toList();
  }

  Stream<int> watchEntriesCount() {
    return _db.select(_db.calendarEntries).watch().map((rows) => rows.length);
  }

  /// Заметки, которые сервер уже подтвердил — кандидаты на удаление, если
  /// пропадут с сервера.
  Future<List<CalendarEntryModel>> getConfirmedRemoteEntries() async {
    final list = await (_db.select(_db.calendarEntries)
          ..where((t) => t.backendNoteId.isNotNull() & t.remoteConfirmed.equals(true)))
        .get();
    return list.map(CalendarEntryModel.fromEntity).toList();
  }

  /// Созданные на телефоне заметки, которые ещё не дошли до сервера.
  Future<List<CalendarEntryModel>> getPendingUploads() async {
    final list = await (_db.select(_db.calendarEntries)
          ..where((t) => t.pendingUpload.equals(true) & t.backendNoteId.isNull())
          ..orderBy([(t) => OrderingTerm.asc(t.id)]))
        .get();
    return list.map(CalendarEntryModel.fromEntity).toList();
  }

  Future<String> generateStoredPath(String extension) async {
    return _baseRepo.generateLocalPath('sync.$extension');
  }

  /// Добавить заметку, пришедшую с сервера (или импортированную по ссылке).
  /// Для заметки с [backendNoteId] строка не дублируется: если она уже есть
  /// (например, её параллельно добавила загрузка дня), возвращается
  /// существующая с `inserted: false`.
  Future<({int id, bool inserted})> insertSyncedEntry({
    required String localPath,
    required String originalName,
    required String extension,
    required String type,
    required DateTime date,
    required String title,
    String? backendNoteId,
    String lifecycle = 'one_time',
    String? recurrenceRule,
    bool isCompleted = false,
    String? titleAudioPath,
    bool remoteConfirmed = false,
    bool pendingUpload = false,
  }) {
    return _db.transaction(() async {
      if (backendNoteId != null) {
        final existing = await _rowByBackendNoteId(backendNoteId);
        if (existing != null) return (id: existing.id, inserted: false);
      }
      final id = await _db
          .into(_db.calendarEntries)
          .insert(
            CalendarEntriesCompanion.insert(
              localPath: MediaPaths.toStored(localPath),
              originalName: originalName,
              extension: extension,
              type: type,
              date: DateTime(date.year, date.month, date.day),
              title: Value(title),
              backendNoteId: Value(backendNoteId),
              lifecycle: Value(lifecycle),
              recurrenceRule: Value(lifecycle == 'recurring' ? recurrenceRule : null),
              isCompleted: Value(isCompleted),
              titleAudioPath: Value(titleAudioPath == null ? null : MediaPaths.toStored(titleAudioPath)),
              remoteConfirmed: Value(remoteConfirmed),
              pendingUpload: Value(pendingUpload),
            ),
          );
      return (id: id, inserted: true);
    });
  }

  // --- Put ---

  Future<({int id, String localPath})> putCalendar({
    required String pickedPath,
    required String type,
    required DateTime date,
    required String title,
    String lifecycle = 'one_time',
    String? recurrenceRule,
    String? titleAudioPath,
  }) async {
    final String localPath = await _baseRepo.generateLocalPath(pickedPath);
    final String ext = p.extension(pickedPath).replaceFirst('.', '');
    final String nameWithoutExt = p.basenameWithoutExtension(pickedPath);

    // Аудио заголовка пишется во временную папку, которую система может
    // очистить — переносим его в постоянное хранилище.
    String? storedTitleAudioPath;
    if (titleAudioPath != null && titleAudioPath.isNotEmpty) {
      final String titleAudioTarget = await _baseRepo.generateLocalPath(titleAudioPath);
      await _baseRepo.copyToStorage(titleAudioPath, titleAudioTarget);
      storedTitleAudioPath = MediaPaths.toStored(titleAudioTarget);
    }

    final id = await _baseRepo.saveFilePermanently(
      originalPath: pickedPath,
      newPath: localPath,
      entry: CalendarEntriesCompanion.insert(
        localPath: MediaPaths.toStored(localPath),
        originalName: nameWithoutExt,
        extension: ext,
        type: type,
        date: DateTime(date.year, date.month, date.day),
        title: Value(title),
        lifecycle: Value(lifecycle),
        recurrenceRule: Value(lifecycle == 'recurring' ? recurrenceRule : null),
        titleAudioPath: Value(storedTitleAudioPath),
        pendingUpload: const Value(true),
      ),
    );
    return (id: id, localPath: localPath);
  }

  // --- Update ---

  /// Правка пользователя. null — поле не меняется; перевод в разовую
  /// стирает правило повторения.
  Future<void> updateCalendar(
    CalendarEntryModel model, {
    String? title,
    String? lifecycle,
    String? recurrenceRule,
  }) async {
    await (_db.update(_db.calendarEntries)..where((t) => t.id.equals(model.id))).write(
      CalendarEntriesCompanion(
        title: title != null ? Value(title) : const Value.absent(),
        lifecycle: lifecycle != null ? Value(lifecycle) : const Value.absent(),
        // Заметку перевели в одноразовую — правило повторения больше не
        // действует, иначе в базе останется мусор от прежнего режима.
        recurrenceRule: recurrenceRule != null
            ? Value(recurrenceRule)
            : (lifecycle == 'one_time' ? const Value(null) : const Value.absent()),
      ),
    );
  }

  /// Вернуть заголовок, тип, правило и аудио заголовка как в [model] —
  /// откат правки, которую не принял сервер.
  Future<void> restoreEditableFields(CalendarEntryModel model) async {
    final audio = model.titleAudioPath;
    await (_db.update(_db.calendarEntries)..where((t) => t.id.equals(model.id))).write(
      CalendarEntriesCompanion(
        title: Value(model.title),
        lifecycle: Value(model.lifecycle),
        recurrenceRule: Value(model.recurrenceRule),
        titleAudioPath: Value(audio == null || audio.isEmpty ? null : MediaPaths.toStored(audio)),
      ),
    );
  }

  /// Заметка дошла до сервера: запоминаем её id и больше не отправляем.
  Future<void> markUploaded(int entryId, String backendNoteId) async {
    await (_db.update(_db.calendarEntries)..where((t) => t.id.equals(entryId))).write(
      CalendarEntriesCompanion(
        backendNoteId: Value(backendNoteId),
        pendingUpload: const Value(false),
        remoteConfirmed: const Value(true),
      ),
    );
  }

  /// [reminderAt] — первый момент срабатывания (срок − N дней, 12:00),
  /// от него считается цвет бейджа на ячейке календаря.
  Future<void> updateReminder(int entryId, int? minutes) async {
    final days = reminderDaysFromMinutes(minutes);
    DateTime? reminderAt;
    if (days != null) {
      final entry = await getEntryById(entryId);
      if (entry != null) reminderAt = reminderStart(entry.seriesStart, days);
    }
    await (_db.update(_db.calendarEntries)..where((t) => t.id.equals(entryId))).write(
      CalendarEntriesCompanion(
        reminderMinutes: minutes != null ? Value(minutes) : const Value(null),
        reminderAt: reminderAt != null ? Value(reminderAt) : const Value(null),
      ),
    );
  }

  Future<void> updateEntryFile(
    int entryId, {
    required String localPath,
    required String originalName,
    required String extension,
    required String type,
  }) async {
    await (_db.update(_db.calendarEntries)..where((t) => t.id.equals(entryId))).write(
      CalendarEntriesCompanion(
        localPath: Value(MediaPaths.toStored(localPath)),
        originalName: Value(originalName),
        extension: Value(extension),
        type: Value(type),
      ),
    );
  }

  /// Переносит только что записанное аудио из временной папки в постоянное
  /// хранилище и прописывает путь заметке. Возвращает абсолютный путь.
  Future<String> storeTitleAudio(int entryId, String tempPath) async {
    final String target = await _baseRepo.generateLocalPath(tempPath);
    await _baseRepo.copyToStorage(tempPath, target);
    await updateTitleAudioPath(entryId, target);
    return target;
  }

  Future<void> updateTitleAudioPath(int entryId, String? path) async {
    await (_db.update(_db.calendarEntries)..where((t) => t.id.equals(entryId))).write(
      CalendarEntriesCompanion(titleAudioPath: Value(path == null ? null : MediaPaths.toStored(path))),
    );
  }

  /// Состояние заметки с сервера. [date] — исходная дата заметки (`note_date`);
  /// null — дату не трогаем. Правило записывается как передано: решение,
  /// какое правило верное, принимает вызывающий.
  Future<void> updateFromRemote(
    int entryId, {
    required String title,
    required String lifecycle,
    required String? recurrenceRule,
    required bool isCompleted,
    DateTime? date,
  }) async {
    await (_db.update(_db.calendarEntries)..where((t) => t.id.equals(entryId))).write(
      CalendarEntriesCompanion(
        title: Value(title),
        lifecycle: Value(lifecycle),
        recurrenceRule: Value(lifecycle == 'recurring' ? recurrenceRule : null),
        isCompleted: Value(isCompleted),
        date: date != null ? Value(DateTime(date.year, date.month, date.day)) : const Value.absent(),
        remoteConfirmed: const Value(true),
      ),
    );
  }

  Future<CalendarEntryModel?> getEntryById(int id) async {
    final list = await (_db.select(
      _db.calendarEntries,
    )..where((t) => t.id.equals(id))).get();
    if (list.isEmpty) return null;
    return CalendarEntryModel.fromEntity(list.first);
  }

  Future<CalendarEntry?> _rowByBackendNoteId(String backendNoteId) {
    return (_db.select(_db.calendarEntries)
          ..where((t) => t.backendNoteId.equals(backendNoteId))
          ..orderBy([(t) => OrderingTerm.asc(t.id)])
          ..limit(1))
        .getSingleOrNull();
  }

  Future<CalendarEntryModel?> getEntryByBackendNoteId(String backendNoteId) async {
    final row = await _rowByBackendNoteId(backendNoteId);
    return row == null ? null : CalendarEntryModel.fromEntity(row);
  }

  // --- Delete ---

  Future<void> deleteCalendar(CalendarEntryModel model) async {
    await _deleteFileQuietly(model.localPath);
    final audio = model.titleAudioPath;
    if (audio != null) await _deleteFileQuietly(audio);
    await (_db.delete(_db.calendarEntries)..where((t) => t.id.equals(model.id))).go();
  }

  /// Удалить запись вместе с файлами по id (если её уже нет — ничего не делает).
  Future<void> deleteEntryById(int id) async {
    final entry = await getEntryById(id);
    if (entry != null) await deleteCalendar(entry);
  }

  static Future<void> _deleteFileQuietly(String path) async {
    if (path.isEmpty) return;
    try {
      final file = File(path);
      if (await file.exists()) await file.delete();
    } catch (_) {}
  }

  // --- Download ---

  Future<void> downloadCalendar(CalendarEntryModel model) async {
    final file = File(model.localPath);
    if (!await file.exists()) return;
    final Directory downloadsDir = Platform.isAndroid
        ? Directory('/storage/emulated/0/Download')
        : await getApplicationDocumentsDirectory();
    final String newPath = p.join(downloadsDir.path, '${model.name}.${model.extension}');
    await file.copy(newPath);
  }
}
