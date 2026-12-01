import 'dart:async';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';
import 'package:time_leak_flutter/core/dependencies/injection.dart';
import 'package:time_leak_flutter/core/storage/media_paths.dart';
import 'package:time_leak_flutter/feature/calendar_page/data/models/calendar_entry_model.dart';
import 'package:time_leak_flutter/feature/calendar_page/data/repository/synced_notes_repository.dart';
import 'package:time_leak_flutter/feature/calendar_page/presentation/widget/calendar_day_badge.dart';
import 'package:time_leak_flutter/feature/locale/cubit/locale_cubit.dart';
import 'package:time_leak_flutter/feature/notification/app_icon_badge_service.dart';
import 'package:time_leak_flutter/feature/notification/notification_service.dart';
import 'package:time_leak_flutter/feature/notification/reminder_scheduler.dart';
import 'package:time_leak_flutter/l10n/app_localizations.dart';
import 'package:time_leak_flutter/l10n/calendar_default_note_title.dart';

/// Запрос показать заметки дня во всплывающем окне.
class NotesPopupRequest {
  /// С какой заметки открыть; null — с первой.
  final int? entryId;

  const NotesPopupRequest({this.entryId});
}

class CalendarState {
  final DateTime selectedDate;
  final DateTime? clickedDate;
  final List<CalendarEntryModel> savedData;
  final bool isRecording;
  final String recordDuration;
  final String? message;
  final List<DateTime> markedDates;
  final List<CalendarEntryModel> monthEntries;
  final Set<int> yearsWithNotes;
  final Map<int, Color> yearBadgeColors;
  final bool hasNotesInPrevMonth;
  final bool hasNotesInNextMonth;
  final CalendarEntryModel? entryPendingReminder;
  /// Путь к файлу, ожидающему ввода заголовка (bottom sheet flow).
  final String? pendingFilePath;
  /// Тип файла, ожидающего ввода заголовка.
  final String? pendingFileType;
  final NotesPopupRequest? notesPopupRequest;

  CalendarState({
    required this.selectedDate,
    this.clickedDate,
    this.savedData = const [],
    this.isRecording = false,
    this.recordDuration = "00:00",
    this.message,
    this.markedDates = const [],
    this.monthEntries = const [],
    this.yearsWithNotes = const {},
    this.yearBadgeColors = const {},
    this.hasNotesInPrevMonth = false,
    this.hasNotesInNextMonth = false,
    this.entryPendingReminder,
    this.pendingFilePath,
    this.pendingFileType,
    this.notesPopupRequest,
  });

  CalendarState copyWith({
    DateTime? selectedDate,
    DateTime? clickedDate,
    List<CalendarEntryModel>? savedData,
    bool? isRecording,
    String? recordDuration,
    String? message,
    bool clearMessage = false,
    List<DateTime>? markedDates,
    List<CalendarEntryModel>? monthEntries,
    Set<int>? yearsWithNotes,
    Map<int, Color>? yearBadgeColors,
    bool? hasNotesInPrevMonth,
    bool? hasNotesInNextMonth,
    CalendarEntryModel? entryPendingReminder,
    bool clearPendingReminder = false,
    String? pendingFilePath,
    String? pendingFileType,
    bool clearPendingFile = false,
    NotesPopupRequest? notesPopupRequest,
    bool clearNotesPopupRequest = false,
  }) {
    return CalendarState(
      selectedDate: selectedDate ?? this.selectedDate,
      clickedDate: clickedDate ?? this.clickedDate,
      savedData: savedData ?? this.savedData,
      isRecording: isRecording ?? this.isRecording,
      recordDuration: recordDuration ?? this.recordDuration,
      message: clearMessage ? null : (message ?? this.message),
      markedDates: markedDates ?? this.markedDates,
      monthEntries: monthEntries ?? this.monthEntries,
      yearsWithNotes: yearsWithNotes ?? this.yearsWithNotes,
      yearBadgeColors: yearBadgeColors ?? this.yearBadgeColors,
      hasNotesInPrevMonth: hasNotesInPrevMonth ?? this.hasNotesInPrevMonth,
      hasNotesInNextMonth: hasNotesInNextMonth ?? this.hasNotesInNextMonth,
      entryPendingReminder: clearPendingReminder ? null : (entryPendingReminder ?? this.entryPendingReminder),
      pendingFilePath: clearPendingFile ? null : (pendingFilePath ?? this.pendingFilePath),
      pendingFileType: clearPendingFile ? null : (pendingFileType ?? this.pendingFileType),
      notesPopupRequest: clearNotesPopupRequest ? null : (notesPopupRequest ?? this.notesPopupRequest),
    );
  }
}

class CalendarCubit extends Cubit<CalendarState> {
  static const yearsAhead = 10;

  final _repo = sl<SyncedNotesRepository>();

  final ImagePicker _picker = ImagePicker();
  final AudioRecorder _audioRecorder = AudioRecorder();

  StreamSubscription? _dataSubscription;
  StreamSubscription? _markedDatesSubscription;
  StreamSubscription? _yearsSubscription;
  Timer? _recordTimer;
  int _recordSeconds = 0;

  CalendarCubit()
    : super(CalendarState(selectedDate: DateTime(DateTime.now().year, DateTime.now().month, 1))) {
    loadMarkedDates();
    _watchYearsWithNotes();
  }

  /// Как часто можно синхронизироваться при возврате в приложение.
  static const _resumeSyncInterval = Duration(seconds: 30);
  DateTime? _lastSyncAt;

  /// Подтянуть изменения с сервера. Календарь подписан на базу, поэтому
  /// обновится сам; здесь остаётся пересчитать бейдж и напоминания.
  Future<void> syncFromBackend() async {
    _lastSyncAt = DateTime.now();
    try {
      await _repo.syncFromBackend();
    } catch (e) {
      debugPrint('CalendarCubit: синхронизация не удалась: $e');
    }
    unawaited(sl<AppIconBadgeService>().refresh());
    unawaited(sl<ReminderScheduler>().rescheduleAll());
  }

  /// Приложение вернулось из фона: подтягиваем правки с других устройств,
  /// но не чаще раза в [_resumeSyncInterval].
  void syncOnResume() {
    final last = _lastSyncAt;
    if (last != null && DateTime.now().difference(last) < _resumeSyncInterval) return;
    syncFromBackend();
  }

  // --- ИНДИКАТОРЫ ---
  static DateTime get _today {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  static bool _isPastDay(DateTime date) {
    final day = DateTime(date.year, date.month, date.day);
    return day.isBefore(_today);
  }

  static List<CalendarEntryModel> _futureEntries(Iterable<CalendarEntryModel> entries) {
    return entries.where((e) => !_isPastDay(e.date)).toList();
  }

  /// Заметки месяца (с повторами циклических) — из базы, с подпиской: любое
  /// сохранение, правка, удаление или синхронизация сразу видны в сетке.
  void loadMarkedDates() {
    final startOfMonth = DateTime(state.selectedDate.year, state.selectedDate.month, 1);
    final endOfMonth = DateTime(state.selectedDate.year, state.selectedDate.month + 1, 0, 23, 59, 59);

    _markedDatesSubscription?.cancel();
    _markedDatesSubscription = _repo.watchCalendarsByRange(startOfMonth, endOfMonth).listen((entries) {
      if (isClosed) return;
      final dates = entries.map((e) => DateTime(e.date.year, e.date.month, e.date.day)).toList();
      emit(state.copyWith(markedDates: dates, monthEntries: entries));
      // Новая заметка могла появиться и в соседнем месяце — стрелки тоже обновляем.
      _loadAdjacentMonthsHints();
    });
  }

  void _watchYearsWithNotes() {
    final startYear = DateTime.now().year;
    final start = DateTime(startYear, 1, 1);
    final end = DateTime(startYear + yearsAhead, 12, 31, 23, 59, 59);

    _yearsSubscription?.cancel();
    _yearsSubscription = _repo.watchCalendarsByRange(start, end).listen((entries) {
      final futureEntries = _futureEntries(entries);
      final byYear = <int, List<CalendarEntryModel>>{};
      for (final entry in futureEntries) {
        byYear.putIfAbsent(entry.date.year, () => []).add(entry);
      }
      final colors = <int, Color>{for (final year in byYear.keys) year: calendarDayBadgeColor(byYear[year]!)};
      if (!isClosed) {
        emit(state.copyWith(yearsWithNotes: byYear.keys.toSet(), yearBadgeColors: colors));
      }
    });
  }

  /// Есть ли не прошедшие заметки в прошлом месяце и где-то дальше текущего.
  void _loadAdjacentMonthsHints() async {
    final current = state.selectedDate;
    final today = _today;
    DateTime laterOf(DateTime a, DateTime b) => a.isAfter(b) ? a : b;

    final startOfCurrentMonth = DateTime(current.year, current.month, 1);
    final endOfPrevMonth = startOfCurrentMonth.subtract(const Duration(microseconds: 1));
    final startOfPrevMonth = DateTime(current.year, current.month - 1, 1);
    final startOfNextMonth = DateTime(current.year, current.month + 1, 1);
    final futureEnd = DateTime(today.year + yearsAhead, 12, 31, 23, 59, 59);

    try {
      final hasPrev = await _repo.hasEntriesBetween(laterOf(startOfPrevMonth, today), endOfPrevMonth);
      final hasNext = await _repo.hasEntriesBetween(laterOf(startOfNextMonth, today), futureEnd);
      if (!isClosed && state.selectedDate == current) {
        emit(state.copyWith(hasNotesInPrevMonth: hasPrev, hasNotesInNextMonth: hasNext));
      }
    } catch (_) {}
  }

  // --- НАВИГАЦИЯ ---
  void selectYear(int year) {
    emit(state.copyWith(selectedDate: DateTime(year, state.selectedDate.month, 1)));
    loadMarkedDates();
  }

  void nextMonth() {
    emit(state.copyWith(selectedDate: DateTime(state.selectedDate.year, state.selectedDate.month + 1, 1)));
    loadMarkedDates();
  }

  void prevMonth() {
    emit(state.copyWith(selectedDate: DateTime(state.selectedDate.year, state.selectedDate.month - 1, 1)));
    loadMarkedDates();
  }

  void goToMonth(DateTime month) {
    emit(state.copyWith(selectedDate: DateTime(month.year, month.month, 1)));
    loadMarkedDates();
  }

  /// Выбрать день. Future завершается, когда файлы дня догружены с бэка.
  Future<void> clickDate(DateTime date) {
    final cleanDate = DateTime(date.year, date.month, date.day);
    emit(state.copyWith(clickedDate: cleanDate, clearPendingReminder: true));

    _dataSubscription?.cancel();
    _dataSubscription = _repo.watchCalendarsByDate(cleanDate).listen((models) {
      emit(state.copyWith(savedData: models));
    });

    return _loadDayFiles(cleanDate);
  }

  /// Выбрать день и показать его заметки поверх календаря. На пустой дате окна
  /// нет: она просто выделяется, чтобы можно было добавить заметку.
  Future<void> openDay(DateTime date, {int? entryId}) async {
    final loaded = clickDate(date);
    final cleanDate = state.clickedDate!;

    var entries = await _repo.getCalendarsByDate(cleanDate);
    // Заметка могла быть только на бэке, если синхронизация ещё не прошла.
    if (entries.isEmpty) {
      await loaded;
      entries = await _repo.getCalendarsByDate(cleanDate);
    }

    final isStale = isClosed || state.clickedDate != cleanDate;
    if (isStale || entries.isEmpty || state.isRecording) return;
    emit(state.copyWith(savedData: entries, notesPopupRequest: NotesPopupRequest(entryId: entryId)));
  }

  /// Открыть заметку из нажатого уведомления. Заметки уже может не быть.
  /// [date] — срок, о котором напоминало уведомление: у циклической заметки
  /// это день повтора, а не исходная дата.
  Future<void> openEntry(int entryId, {DateTime? date}) async {
    final entry = await _repo.getEntryById(entryId);
    if (entry == null || isClosed) return;
    var day = entry.seriesStart;
    if (date != null && (await _repo.getCalendarsByDate(date)).any((e) => e.id == entryId)) {
      day = date;
    }
    if (isClosed) return;
    goToMonth(day);
    await openDay(day, entryId: entryId);
  }

  void clearNotesPopupRequest() {
    emit(state.copyWith(clearNotesPopupRequest: true));
  }

  Future<void> _loadDayFiles(DateTime date) async {
    try {
      await _repo.loadDayFromBackend(date);
    } catch (_) {}
  }

  void clearPendingReminder() {
    emit(state.copyWith(clearPendingReminder: true));
  }

  void clearSelectedDate() {
    if (state.isRecording) {
      stopRecording();
      return;
    }
    _dataSubscription?.cancel();
    emit(state.copyWith(
      clickedDate: null,
      savedData: const [],
      clearPendingReminder: true,
    ));
  }

  // --- МЕДИА: теперь пикеры возвращают путь для bottom sheet ---
  Future<void> pickImageFromCamera() async {
    final XFile? photo = await _picker.pickImage(source: ImageSource.camera);
    if (photo != null) _setPendingFile(photo.path, 'image');
  }

  Future<void> pickVideoFromCamera() async {
    final XFile? video = await _picker.pickVideo(source: ImageSource.camera);
    if (video != null) _setPendingFile(video.path, 'video');
  }

  Future<void> pickImageFromGallery() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) _setPendingFile(image.path, 'image');
  }

  Future<void> pickDocument() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(type: FileType.any);
    if (result?.files.single.path != null) {
      _setPendingFile(result!.files.single.path!, 'doc');
    }
  }

  void _setPendingFile(String path, String type) {
    emit(state.copyWith(pendingFilePath: path, pendingFileType: type));
  }

  void clearPendingFile() {
    emit(state.copyWith(clearPendingFile: true));
  }

  /// Сохранить запись с данными из bottom sheet.
  Future<void> saveEntryWithTitle({
    required String title,
    String lifecycle = 'one_time',
    String? recurrenceRule,
    String? titleAudioPath,
    int? reminderDays,
  }) async {
    final filePath = state.pendingFilePath;
    final fileType = state.pendingFileType;
    if (filePath == null || fileType == null || state.clickedDate == null) return;

    emit(state.copyWith(clearPendingFile: true));

    final l10n = lookupAppLocalizations(sl<LocaleCubit>().state);
    try {
      final result = await _repo.putCalendar(
        pickedPath: filePath,
        type: fileType,
        date: state.clickedDate!,
        noteTitle: title,
        title: title,
        lifecycle: lifecycle,
        recurrenceRule: recurrenceRule,
        titleAudioPath: titleAudioPath,
      );
      final fileName = result.localPath.split('/').last;
      final dotIndex = fileName.lastIndexOf('.');
      final savedEntry = CalendarEntryModel(
        id: result.id,
        localPath: result.localPath,
        name: dotIndex > 0 ? fileName.substring(0, dotIndex) : fileName,
        extension: dotIndex > 0 ? fileName.substring(dotIndex + 1) : '',
        type: fileType,
        date: state.clickedDate!,
        title: title,
        lifecycle: lifecycle,
        recurrenceRule: recurrenceRule,
        titleAudioPath: titleAudioPath,
      );
      if (reminderDays != null) {
        final reminderMinutes = reminderDays * 24 * 60;
        await _repo.updateReminder(result.id, reminderMinutes);
        await sl<NotificationService>().ensureAndroidNotificationsEnabled();
        unawaited(sl<ReminderScheduler>().rescheduleAll());
        emit(state.copyWith(message: l10n.calendar_status_fileSaved));
      } else {
        emit(state.copyWith(
          message: l10n.calendar_status_fileSaved,
          entryPendingReminder: savedEntry,
        ));
      }
      _clearMessage();
    } catch (e) {
      emit(state.copyWith(message: l10n.calendar_status_saveError));
      _clearMessage();
    }
  }

  /// Для обратной совместимости — быстрое сохранение без bottom sheet.
  Future<void> saveEntry(String pickedPath, String type) async {
    if (state.clickedDate == null) return;
    final l10n = lookupAppLocalizations(sl<LocaleCubit>().state);
    try {
      final noteTitle = calendarDefaultNoteTitle(l10n, state.clickedDate!);
      final result = await _repo.putCalendar(
        pickedPath: pickedPath,
        type: type,
        date: state.clickedDate!,
        noteTitle: noteTitle,
      );
      final fileName = result.localPath.split('/').last;
      final dotIndex = fileName.lastIndexOf('.');
      final savedEntry = CalendarEntryModel(
        id: result.id,
        localPath: result.localPath,
        name: dotIndex > 0 ? fileName.substring(0, dotIndex) : fileName,
        extension: dotIndex > 0 ? fileName.substring(dotIndex + 1) : '',
        type: type,
        date: state.clickedDate!,
        title: noteTitle,
      );
      emit(state.copyWith(
        message: l10n.calendar_status_fileSaved,
        entryPendingReminder: savedEntry,
      ));
      _clearMessage();
    } catch (e) {
      emit(state.copyWith(message: l10n.calendar_status_saveError));
      _clearMessage();
    }
  }

  // --- ЗАПИСЬ АУДИО ---
  Future<void> startRecording() async {
    final l10n = lookupAppLocalizations(sl<LocaleCubit>().state);

    final status = await Permission.microphone.request();
    if (!status.isGranted) {
      if (status.isPermanentlyDenied) {
        await openAppSettings();
      }
      emit(state.copyWith(message: l10n.calendar_status_saveError));
      _clearMessage();
      return;
    }

    try {
      final directory = await getTemporaryDirectory();
      final path = '${directory.path}/temp_record_${DateTime.now().millisecondsSinceEpoch}.m4a';

      await _audioRecorder.start(
        const RecordConfig(
          encoder: AudioEncoder.aacLc,
          bitRate: 128000,
          sampleRate: 44100,
        ),
        path: path,
      );
      _recordSeconds = 0;
      emit(state.copyWith(isRecording: true, recordDuration: "00:00"));

      _recordTimer?.cancel();
      _recordTimer = Timer.periodic(const Duration(seconds: 1), (t) {
        _recordSeconds++;
        emit(state.copyWith(recordDuration: _formatSeconds(_recordSeconds)));
      });
    } catch (e) {
      debugPrint('startRecording error: $e');
      emit(state.copyWith(message: l10n.calendar_status_saveError));
      _clearMessage();
    }
  }

  Future<void> stopRecording() async {
    final path = await _audioRecorder.stop();
    _recordTimer?.cancel();
    emit(state.copyWith(isRecording: false));
    if (path == null) return;

    // Запись могла оборваться (например, на устройстве нет места) — тогда в
    // файле остался только заголовок. Не даём такому пути попасть в базу.
    if (!await MediaPaths.hasPlayableSize(path)) {
      final file = File(path);
      final int size = await file.exists() ? await file.length() : -1;
      debugPrint('stopRecording: запись непригодна, $size байт (нужно от '
          '${MediaPaths.minPlayableBytes}), длительность $_recordSeconds с: $path');
      try {
        await File(path).delete();
      } catch (_) {}
      final l10n = lookupAppLocalizations(sl<LocaleCubit>().state);
      emit(state.copyWith(message: l10n.calendar_status_saveError));
      _clearMessage();
      return;
    }

    _setPendingFile(path, 'audio');
  }

  // --- УДАЛЕНИЕ И ЭКСПОРТ ---
  Future<void> deleteEntry(CalendarEntryModel model) async {
    final l10n = lookupAppLocalizations(sl<LocaleCubit>().state);
    try {
      await _repo.deleteCalendar(model);
      unawaited(sl<ReminderScheduler>().rescheduleAll());
      emit(state.copyWith(message: l10n.calendar_status_fileDeleted));
      _clearMessage();
    } catch (e) {
      emit(state.copyWith(message: l10n.calendar_status_deleteError));
      _clearMessage();
    }
  }

  Future<void> downloadEntry(CalendarEntryModel model) async {
    final l10n = lookupAppLocalizations(sl<LocaleCubit>().state);
    try {
      await _repo.downloadCalendar(model);
      emit(state.copyWith(message: l10n.calendar_status_fileExportedToDownloads));
      _clearMessage();
    } catch (e) {
      emit(state.copyWith(message: l10n.calendar_status_exportError));
      _clearMessage();
    }
  }

  // --- ШЕРИНГ ---
  Future<String?> getShareUrl(CalendarEntryModel model) async {
    final l10n = lookupAppLocalizations(sl<LocaleCubit>().state);
    var backendId = model.backendNoteId;
    if (backendId == null || backendId.isEmpty) {
      final fresh = await _repo.getEntryById(model.id);
      backendId = fresh?.backendNoteId;
    }
    if (backendId == null || backendId.isEmpty) {
      emit(state.copyWith(message: l10n.share_errorNotSynced));
      _clearMessage();
      return null;
    }
    try {
      final shareResponse = await _repo.shareNote(backendId);
      return l10n.share_message(model.title ?? l10n.calendar_defaultNoteTitle(''), shareResponse.shareUrl);
    } catch (e) {
      emit(state.copyWith(message: l10n.share_errorCreateLink));
      _clearMessage();
      return null;
    }
  }

  // --- ОБНОВЛЕНИЕ ЗАГОЛОВКА ---
  Future<void> updateEntryTitle(CalendarEntryModel model, String newTitle) async {
    try {
      await _repo.updateCalendar(model, title: newTitle);
      unawaited(sl<ReminderScheduler>().rescheduleAll());
    } catch (_) {}
  }

  /// Редактирование существующей заметки: заголовок, тип и аудио-заголовок.
  /// [newTitleAudioPath] — только что записанный временный файл,
  /// [removeTitleAudio] — пользователь удалил прежнюю запись.
  Future<void> editEntry(
    CalendarEntryModel model, {
    required String title,
    required String lifecycle,
    String? recurrenceRule,
    String? newTitleAudioPath,
    bool removeTitleAudio = false,
  }) async {
    final l10n = lookupAppLocalizations(sl<LocaleCubit>().state);
    try {
      await _repo.updateCalendar(
        model,
        title: title,
        lifecycle: lifecycle,
        recurrenceRule: recurrenceRule,
        titleAudioPath: newTitleAudioPath,
        removeTitleAudio: removeTitleAudio,
      );
      // Смена типа / правила повторения меняет даты напоминаний, заголовок — их текст.
      unawaited(sl<ReminderScheduler>().rescheduleAll());
      emit(state.copyWith(message: l10n.calendar_status_fileSaved));
      _clearMessage();
    } catch (e) {
      debugPrint('editEntry error: $e');
      emit(state.copyWith(message: l10n.calendar_status_saveError));
      _clearMessage();
    }
  }

  void _clearMessage() {
    Future.delayed(const Duration(milliseconds: 500), () {
      if (!isClosed) emit(state.copyWith(clearMessage: true));
    });
  }

  String _formatSeconds(int s) =>
      "${(s ~/ 60).toString().padLeft(2, '0')}:${(s % 60).toString().padLeft(2, '0')}";

  @override
  Future<void> close() async {
    if (state.isRecording) {
      await _audioRecorder.stop();
    }
    _dataSubscription?.cancel();
    _markedDatesSubscription?.cancel();
    _yearsSubscription?.cancel();
    _recordTimer?.cancel();
    _audioRecorder.dispose();
    return super.close();
  }
}
