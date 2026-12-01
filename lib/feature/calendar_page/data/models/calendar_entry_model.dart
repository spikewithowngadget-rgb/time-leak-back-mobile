import 'package:time_leak_flutter/core/storage/app_database.dart';
import 'package:time_leak_flutter/core/storage/media_paths.dart';
import 'package:time_leak_flutter/feature/notification/reminder_schedule.dart';

class CalendarEntryModel {
  final int id;
  final String localPath;
  final String name;
  final String extension;
  final String type;

  /// День, на котором заметка показана. У повтора циклической заметки это
  /// дата повтора, а исходная дата лежит в [seriesStart].
  final DateTime date;

  /// Дата заметки в базе (для циклической — начало серии). Все повторы
  /// считаются от неё.
  final DateTime seriesStart;
  final int? reminderMinutes;
  final DateTime? reminderAt;
  final String? title;
  final String? backendNoteId;
  final String? titleAudioPath;
  final String lifecycle;
  final String? recurrenceRule;
  final bool isCompleted;

  /// Сервер подтвердил, что заметка есть в аккаунте (см. таблицу).
  final bool remoteConfirmed;

  CalendarEntryModel({
    required this.id,
    required this.localPath,
    required this.name,
    required this.extension,
    required this.type,
    required this.date,
    DateTime? seriesStart,
    this.reminderMinutes,
    this.reminderAt,
    this.title,
    this.backendNoteId,
    this.titleAudioPath,
    this.lifecycle = 'one_time',
    this.recurrenceRule,
    this.isCompleted = false,
    this.remoteConfirmed = false,
  }) : seriesStart = seriesStart ?? date;

  String get fullName => '$name.$extension';

  bool get isFileDownloaded => localPath.isNotEmpty;

  bool get isRecurring => lifecycle == 'recurring';

  bool get hasTitleAudio => titleAudioPath != null && titleAudioPath!.isNotEmpty;

  /// Та же заметка, показанная на дне повтора [day]. Id и все поля общие:
  /// правка, удаление и напоминание относятся ко всей серии.
  CalendarEntryModel atOccurrence(DateTime day) {
    return CalendarEntryModel(
      id: id,
      localPath: localPath,
      name: name,
      extension: extension,
      type: type,
      date: DateTime(day.year, day.month, day.day),
      seriesStart: seriesStart,
      reminderMinutes: reminderMinutes,
      reminderAt: reminderAt,
      title: title,
      backendNoteId: backendNoteId,
      titleAudioPath: titleAudioPath,
      lifecycle: lifecycle,
      recurrenceRule: recurrenceRule,
      isCompleted: isCompleted,
      remoteConfirmed: remoteConfirmed,
    );
  }

  /// В базе путь лежит относительно папки документов, наружу модель отдаёт
  /// абсолютный путь — см. [MediaPaths].
  factory CalendarEntryModel.fromEntity(CalendarEntry entity) {
    final String? titleAudioPath = entity.titleAudioPath;
    return CalendarEntryModel(
      id: entity.id,
      localPath: MediaPaths.resolve(entity.localPath),
      name: entity.originalName,
      extension: entity.extension,
      type: entity.type,
      date: entity.date,
      reminderMinutes: entity.reminderMinutes,
      reminderAt: entity.reminderAt,
      title: entity.title,
      backendNoteId: entity.backendNoteId,
      titleAudioPath: titleAudioPath == null ? null : MediaPaths.resolve(titleAudioPath),
      lifecycle: entity.lifecycle,
      recurrenceRule: entity.recurrenceRule,
      isCompleted: entity.isCompleted,
      remoteConfirmed: entity.remoteConfirmed,
    );
  }
}

/// Заметки, разложенные по дням с [from] по [until] (по дню, включительно).
/// Разовая заметка попадает один раз, если её дата в диапазоне. Циклическая —
/// на каждый свой повтор: даты считаются по правилу так же, как для
/// уведомлений ([occurrencesBetween]), поэтому календарь и напоминания
/// всегда показывают одни и те же дни — сразу после сохранения, без сети.
List<CalendarEntryModel> expandOccurrences(
  Iterable<CalendarEntryModel> entries, {
  required DateTime from,
  required DateTime until,
}) {
  final result = <CalendarEntryModel>[];
  for (final entry in entries) {
    final start = DateTime(entry.seriesStart.year, entry.seriesStart.month, entry.seriesStart.day);
    final days = occurrencesBetween(
      start: start,
      rule: entry.isRecurring ? entry.recurrenceRule : null,
      from: from,
      until: until,
    );
    for (final day in days) {
      result.add(day == start ? entry : entry.atOccurrence(day));
    }
  }
  return result;
}
