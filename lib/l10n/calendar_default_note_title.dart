import 'dart:ui' show Locale;

import 'package:intl/intl.dart';
import 'package:time_leak_flutter/feature/locale/cubit/locale_cubit.dart';
import 'package:time_leak_flutter/l10n/app_localizations.dart';

/// Шаблон заголовка заметки по умолчанию; дата форматируется под текущую локаль.
String calendarDefaultNoteTitle(AppLocalizations l10n, DateTime date) {
  final dateStr = DateFormat.MMMMd(l10n.localeName).format(date);
  return l10n.calendar_defaultNoteTitle(dateStr);
}

/// Заголовок, который показываем пользователю. Заголовок по умолчанию
/// сохраняется в БД на языке, выбранном при создании заметки; если язык потом
/// сменили, он перестраивается на текущем языке — иначе уведомления и карточки
/// остаются, например, на английском. Свои заголовки пользователя не трогаем.
String displayNoteTitle(AppLocalizations l10n, {required String? title, required DateTime date, String? fallback}) {
  final trimmed = title?.trim() ?? '';
  if (trimmed.isEmpty) return fallback ?? calendarDefaultNoteTitle(l10n, date);
  if (isDefaultNoteTitle(trimmed)) return calendarDefaultNoteTitle(l10n, date);
  return trimmed;
}

/// Заголовок совпадает с шаблоном по умолчанию на любом из языков приложения
/// (дата внутри может быть в любом формате). Достаточно начала шаблона
/// («Reminder from TimeLeak: …»): так узнаются и обрезанные заголовки,
/// и заголовки старых версий без хвоста «— you have a note».
bool isDefaultNoteTitle(String title) {
  for (final (prefix, _) in _defaultTitleAffixes) {
    if (prefix.trim().length >= 10 && title.length > prefix.length && title.startsWith(prefix)) {
      return true;
    }
  }
  return false;
}

const String _datePlaceholder = '\u0000';

final List<(String, String)> _defaultTitleAffixes = [
  for (final language in AppLanguage.values)
    if (lookupAppLocalizations(Locale(language.code)).calendar_defaultNoteTitle(_datePlaceholder).split(_datePlaceholder)
        case [final prefix, final suffix])
      (prefix, suffix),
];
