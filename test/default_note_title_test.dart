import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:time_leak_flutter/l10n/app_localizations.dart';
import 'package:time_leak_flutter/l10n/calendar_default_note_title.dart';

void main() {
  setUpAll(() => initializeDateFormatting());

  final ru = lookupAppLocalizations(const Locale('ru'));
  final date = DateTime(2026, 11, 11);

  test('английский заголовок по умолчанию перестраивается на текущем языке', () {
    expect(
      displayNoteTitle(ru, title: 'Reminder from TimeLeak: November 11 — you have a note', date: date),
      calendarDefaultNoteTitle(ru, date),
    );
  });

  test('старый английский заголовок без хвоста тоже переводится', () {
    expect(displayNoteTitle(ru, title: 'Reminder from TimeLeak: 16 November', date: date), calendarDefaultNoteTitle(ru, date));
  });

  test('свой заголовок пользователя не меняется', () {
    expect(displayNoteTitle(ru, title: '  Паспорт  ', date: date), 'Паспорт');
  });

  test('пустой заголовок — запасной или шаблон', () {
    expect(displayNoteTitle(ru, title: null, date: date, fallback: 'file'), 'file');
    expect(displayNoteTitle(ru, title: '', date: date), calendarDefaultNoteTitle(ru, date));
  });
}
