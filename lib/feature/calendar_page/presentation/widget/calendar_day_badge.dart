import 'package:flutter/material.dart';
import 'package:time_leak_flutter/core/resources/colors.dart';
import 'package:time_leak_flutter/feature/calendar_page/data/models/calendar_entry_model.dart';
import 'package:time_leak_flutter/feature/notification/reminder_schedule.dart';

/// Цвет бейджа с числом на ячейке календаря.
/// Красный ([AppColors.badgeToday]) — сегодня, или до срока с напоминанием
/// осталось 5 дней и меньше (см. [isReminderUrgent]).
/// Оранжевый (цвет календаря) — до срока больше 5 дней, срок прошёл
/// или напоминания нет.
/// [AppColors.red] на самом деле оранжевый, поэтому здесь не используется.
Color calendarDayBadgeColor(Iterable<CalendarEntryModel> entries, {DateTime? day}) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);

  if (day != null) {
    final cellDay = DateTime(day.year, day.month, day.day);
    if (cellDay == today) return AppColors.badgeToday;
  }

  for (final entry in entries) {
    final days = reminderDaysFromMinutes(entry.reminderMinutes);
    if (days == null) continue;
    if (isReminderUrgent(deadline: day ?? entry.date, days: days, today: today)) {
      return AppColors.badgeToday;
    }
  }

  return AppColors.buttonColor;
}
