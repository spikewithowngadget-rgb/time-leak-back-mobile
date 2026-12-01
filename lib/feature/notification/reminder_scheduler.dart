import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:time_leak_flutter/core/dependencies/injection.dart';
import 'package:time_leak_flutter/feature/calendar_page/data/models/calendar_entry_model.dart';
import 'package:time_leak_flutter/feature/calendar_page/data/repository/synced_notes_repository.dart';
import 'package:time_leak_flutter/feature/locale/cubit/locale_cubit.dart';
import 'package:time_leak_flutter/feature/notification/notification_service.dart';
import 'package:time_leak_flutter/feature/notification/reminder_schedule.dart';
import 'package:time_leak_flutter/feature/notification/reminder_thumbnails.dart';
import 'package:time_leak_flutter/l10n/app_localizations.dart';
import 'package:time_leak_flutter/l10n/calendar_default_note_title.dart';

/// Держит системные уведомления в соответствии с напоминаниями в БД.
///
/// Каждая заметка с напоминанием «за N дней» даёт по показу в день
/// (D−N … D, 12:00 — см. [reminder_schedule.dart]). Все показы
/// пересчитываются целиком из БД: так не остаётся «висящих» уведомлений
/// от удалённых или изменённых заметок, а циклические заметки
/// автоматически переходят на следующий повтор.
///
/// iOS хранит не больше 64 отложенных уведомлений на приложение, поэтому
/// планируются только ближайшие [_maxPending] показов, а окно сдвигается
/// при каждом [rescheduleAll] — его вызывают на старте, при возврате
/// в приложение и после любых изменений заметок.
class ReminderScheduler {
  final SyncedNotesRepository _repo;
  final NotificationService _notifications;
  final ReminderThumbnails _thumbnails = ReminderThumbnails();

  ReminderScheduler(this._repo, this._notifications);

  /// Запас под лимит iOS в 64; на Android жёсткого лимита нет, но плагин
  /// перезаписывает весь список при каждом добавлении — не раздуваем.
  static int get _maxPending => Platform.isIOS ? 60 : 150;

  /// Насколько вперёд генерировать показы (дальше всё равно отрежет лимит).
  static const Duration _horizon = Duration(days: 62);

  Future<void>? _running;
  bool _dirty = false;

  /// Пересчитать и перепланировать все напоминания. Параллельные вызовы
  /// схлопываются: если пересчёт уже идёт, он повторится ещё раз по завершении.
  Future<void> rescheduleAll() {
    final running = _running;
    if (running != null) {
      _dirty = true;
      return running;
    }
    final future = _loop().whenComplete(() => _running = null);
    _running = future;
    return future;
  }

  Future<void> _loop() async {
    do {
      _dirty = false;
      try {
        await _rescheduleOnce();
      } catch (e, st) {
        debugPrint('ReminderScheduler: $e\n$st');
      }
    } while (_dirty);
  }

  Future<void> _rescheduleOnce() async {
    final now = DateTime.now();
    final entries = await _repo.getEntriesWithReminder();

    final byId = <int, CalendarEntryModel>{};
    final slots = <ReminderSlot>[];
    for (final entry in entries) {
      final days = reminderDaysFromMinutes(entry.reminderMinutes);
      if (days == null) continue;
      if (entry.isCompleted && !entry.isRecurring) continue;
      byId[entry.id] = entry;
      slots.addAll(reminderSlotsForEntry(
        entryId: entry.id,
        date: entry.date,
        days: days,
        isRecurring: entry.isRecurring,
        recurrenceRule: entry.recurrenceRule,
        now: now,
        horizon: _horizon,
      ));
    }
    slots.sort((a, b) => a.at.compareTo(b.at));
    final toSchedule = slots.take(_maxPending).toList();

    await _notifications.cancelAllPending();
    await _notifications.removeExpiredDelivered(reminderExpiresAt);
    if (toSchedule.isEmpty) {
      await _thumbnails.removeAllExcept(const {});
      return;
    }

    final l10n = lookupAppLocalizations(sl<LocaleCubit>().state);
    final dateFormat = DateFormat.MMMMd(l10n.localeName);
    final mode = await _notifications.androidScheduleMode();

    // Превью заметки вместо колокольчика — по одному на заметку.
    final thumbnails = <int, String?>{};
    for (final id in toSchedule.map((s) => s.entryId).toSet()) {
      thumbnails[id] = await _thumbnails.thumbnailFor(byId[id]!);
    }
    await _thumbnails.removeAllExcept(thumbnails.values.whereType<String>().toSet());

    for (final slot in toSchedule) {
      final entry = byId[slot.entryId]!;
      final title = displayNoteTitle(l10n, title: entry.title, date: entry.date);
      try {
        await _notifications.scheduleNotification(
          id: slot.notificationId,
          title: title,
          body: '${l10n.calendar_reminderNotificationBody} · ${dateFormat.format(slot.deadline)}',
          scheduledDate: slot.at,
          androidScheduleMode: mode,
          payload: NotificationService.payloadForEntry(slot.entryId, deadline: slot.deadline),
          imagePath: thumbnails[slot.entryId],
          expiresAt: reminderExpiresAt(slot.deadline),
        );
      } catch (e, st) {
        debugPrint('ReminderScheduler: schedule ${slot.notificationId} failed: $e\n$st');
      }
    }
  }
}
