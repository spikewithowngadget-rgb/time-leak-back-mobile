import 'package:flutter_test/flutter_test.dart';
import 'package:time_leak_flutter/feature/calendar_page/data/models/calendar_entry_model.dart';
import 'package:time_leak_flutter/feature/core/data/model/note_model.dart';
import 'package:time_leak_flutter/feature/notification/reminder_schedule.dart';

CalendarEntryModel _entry({
  int id = 1,
  required DateTime date,
  String lifecycle = 'one_time',
  String? rule,
}) {
  return CalendarEntryModel(
    id: id,
    localPath: '',
    name: 'n',
    extension: 'jpg',
    type: 'image',
    date: date,
    lifecycle: lifecycle,
    recurrenceRule: rule,
  );
}

void main() {
  group('expandOccurrences', () {
    test('ежемесячная с 31-го: в коротком месяце — последний день, потом снова 31-е', () {
      final entry = _entry(date: DateTime(2027, 1, 31), lifecycle: 'recurring', rule: 'FREQ=MONTHLY');
      final days = expandOccurrences([entry], from: DateTime(2027, 1, 1), until: DateTime(2027, 5, 31))
          .map((e) => e.date)
          .toList();
      expect(days, [
        DateTime(2027, 1, 31),
        DateTime(2027, 2, 28),
        DateTime(2027, 3, 31),
        DateTime(2027, 4, 30),
        DateTime(2027, 5, 31),
      ]);
    });

    test('повтор — та же заметка: id, исходная дата и напоминание общие', () {
      final entry = CalendarEntryModel(
        id: 7,
        localPath: '/f.jpg',
        name: 'n',
        extension: 'jpg',
        type: 'image',
        date: DateTime(2026, 12, 23),
        lifecycle: 'recurring',
        recurrenceRule: 'FREQ=MONTHLY',
        reminderMinutes: 3 * 24 * 60,
        title: 'Аренда',
      );
      final jan = expandOccurrences([entry], from: DateTime(2027, 1, 1), until: DateTime(2027, 1, 31)).single;
      expect(jan.id, 7);
      expect(jan.date, DateTime(2027, 1, 23));
      expect(jan.seriesStart, DateTime(2026, 12, 23));
      expect(jan.reminderMinutes, 3 * 24 * 60);
      expect(jan.title, 'Аренда');
      expect(jan.localPath, '/f.jpg');
    });

    test('еженедельная: все недели месяца', () {
      final entry = _entry(date: DateTime(2026, 12, 1), lifecycle: 'recurring', rule: 'FREQ=WEEKLY');
      final days = expandOccurrences([entry], from: DateTime(2026, 12, 1), until: DateTime(2026, 12, 31))
          .map((e) => e.date.day)
          .toList();
      expect(days, [1, 8, 15, 22, 29]);
    });

    test('ежеквартальная', () {
      final entry = _entry(date: DateTime(2026, 11, 30), lifecycle: 'recurring', rule: quarterlyRule);
      final days = expandOccurrences([entry], from: DateTime(2026, 11, 1), until: DateTime(2027, 8, 31))
          .map((e) => e.date)
          .toList();
      expect(days, [DateTime(2026, 11, 30), DateTime(2027, 2, 28), DateTime(2027, 5, 30), DateTime(2027, 8, 30)]);
    });

    test('разовая — только на свою дату', () {
      final entry = _entry(date: DateTime(2026, 12, 23));
      expect(expandOccurrences([entry], from: DateTime(2027, 1, 1), until: DateTime(2027, 12, 31)), isEmpty);
      expect(expandOccurrences([entry], from: DateTime(2026, 12, 1), until: DateTime(2026, 12, 31)), [entry]);
    });

    test('циклическая без правила ведёт себя как разовая', () {
      final entry = _entry(date: DateTime(2026, 12, 23), lifecycle: 'recurring');
      expect(expandOccurrences([entry], from: DateTime(2027, 1, 1), until: DateTime(2027, 12, 31)), isEmpty);
    });

    test('повторы до начала серии не появляются', () {
      final entry = _entry(date: DateTime(2027, 3, 10), lifecycle: 'recurring', rule: 'FREQ=MONTHLY');
      expect(expandOccurrences([entry], from: DateTime(2027, 1, 1), until: DateTime(2027, 2, 28)), isEmpty);
    });
  });

  group('occurrencesMatchRule', () {
    test('совпадает, включает сервер исходную дату или нет', () {
      final start = DateTime(2026, 12, 23);
      expect(
        occurrencesMatchRule(
          start: start,
          rule: 'FREQ=MONTHLY',
          serverDates: [DateTime(2027, 1, 23), DateTime(2027, 2, 23), DateTime(2027, 3, 23)],
        ),
        isTrue,
      );
      expect(
        occurrencesMatchRule(
          start: start,
          rule: 'FREQ=MONTHLY',
          serverDates: [start, DateTime(2027, 1, 23), DateTime(2027, 2, 23)],
        ),
        isTrue,
      );
    });

    test('правило сменили на другом устройстве — не совпадает', () {
      expect(
        occurrencesMatchRule(
          start: DateTime(2026, 12, 23),
          rule: 'FREQ=MONTHLY',
          serverDates: [DateTime(2026, 12, 30), DateTime(2027, 1, 6), DateTime(2027, 1, 13)],
        ),
        isFalse,
      );
    });

    test('пустой список с сервера проверить нечем — считаем, что совпадает', () {
      expect(occurrencesMatchRule(start: DateTime(2026, 12, 23), rule: 'FREQ=YEARLY', serverDates: []), isTrue);
    });
  });

  group('parseNoteDay', () {
    test('берёт дату так, как она записана, без сдвига часового пояса', () {
      expect(parseNoteDay('2027-01-23'), DateTime(2027, 1, 23));
      expect(parseNoteDay('2027-01-23T00:00:00+05:00'), DateTime(2027, 1, 23));
      expect(parseNoteDay('2027-01-23T23:30:00Z'), DateTime(2027, 1, 23));
    });

    test('мусор и пустое — null', () {
      expect(parseNoteDay(null), isNull);
      expect(parseNoteDay(''), isNull);
      expect(parseNoteDay('23.01.2027'), isNull);
    });
  });

  test('битый элемент метаданных пропускается, остальные читаются', () {
    final response = NotesMetadataResponse.fromJson({
      'data': [
        {'id': 'a', 'note_type': 'image', 'createdAt': '2026-12-01T00:00:00Z', 'recurrence_rule': 'FREQ=WEEKLY'},
        {'id': 42, 'note_type': 'image'},
      ],
      'has_more': false,
    });
    expect(response.data.map((e) => e.id), ['a']);
    expect(response.data.single.recurrenceRule, 'FREQ=WEEKLY');
  });
}
