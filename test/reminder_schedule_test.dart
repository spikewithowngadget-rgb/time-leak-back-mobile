import 'package:flutter_test/flutter_test.dart';
import 'package:time_leak_flutter/feature/notification/reminder_schedule.dart';

void main() {
  group('reminderTimesForDeadline', () {
    test('за 5 дней до 15.11 — с 10 по 15 ноября включительно в 12:00', () {
      final times = reminderTimesForDeadline(
        deadline: DateTime(2026, 11, 15),
        days: 5,
        now: DateTime(2026, 11, 1, 9),
      );
      expect(times, [
        DateTime(2026, 11, 10, 12),
        DateTime(2026, 11, 11, 12),
        DateTime(2026, 11, 12, 12),
        DateTime(2026, 11, 13, 12),
        DateTime(2026, 11, 14, 12),
        DateTime(2026, 11, 15, 12),
      ]);
    });

    test('срок ближе N дней — начинаем с ближайшего 12:00', () {
      final before = reminderTimesForDeadline(
        deadline: DateTime(2026, 11, 15),
        days: 5,
        now: DateTime(2026, 11, 12, 11, 59),
      );
      expect(before.first, DateTime(2026, 11, 12, 12));
      expect(before, hasLength(4));

      final after = reminderTimesForDeadline(
        deadline: DateTime(2026, 11, 15),
        days: 5,
        now: DateTime(2026, 11, 12, 12, 0),
      );
      expect(after.first, DateTime(2026, 11, 13, 12));
      expect(after, hasLength(3));
    });

    test('переход через границу месяца', () {
      final times = reminderTimesForDeadline(deadline: DateTime(2026, 12, 2), days: 3, now: DateTime(2026, 11, 1));
      expect(times, [
        DateTime(2026, 11, 29, 12),
        DateTime(2026, 11, 30, 12),
        DateTime(2026, 12, 1, 12),
        DateTime(2026, 12, 2, 12),
      ]);
    });
  });

  group('reminderDaysFromMinutes', () {
    test('минуты → дни с ограничением 1…15', () {
      expect(reminderDaysFromMinutes(null), isNull);
      expect(reminderDaysFromMinutes(0), isNull);
      expect(reminderDaysFromMinutes(60), 1);
      expect(reminderDaysFromMinutes(5 * 24 * 60), 5);
      expect(reminderDaysFromMinutes(30 * 24 * 60), 15);
      expect(reminderDaysFromMinutes(91 * 24 * 60), 15);
    });
  });

  group('isInReminderWindow', () {
    final deadline = DateTime(2026, 11, 15);

    test('красный круг все дни с D−5 по сам D', () {
      for (var d = 10; d <= 15; d++) {
        expect(isInReminderWindow(deadline: deadline, days: 5, today: DateTime(2026, 11, d, 18)), isTrue);
      }
    });

    test('до начала окна и после срока — нет', () {
      expect(isInReminderWindow(deadline: deadline, days: 5, today: DateTime(2026, 11, 9, 23)), isFalse);
      expect(isInReminderWindow(deadline: deadline, days: 5, today: DateTime(2026, 11, 16)), isFalse);
    });
  });

  group('occurrencesBetween', () {
    test('ежемесячно с 31-го — последний день короткого месяца', () {
      final occ = occurrencesBetween(
        start: DateTime(2026, 1, 31),
        rule: 'FREQ=MONTHLY',
        from: DateTime(2026, 2, 1),
        until: DateTime(2026, 4, 30),
      );
      expect(occ, [DateTime(2026, 2, 28), DateTime(2026, 3, 31), DateTime(2026, 4, 30)]);
    });

    test('ежеквартально — раз в 3 месяца, 31-е сдвигается на конец месяца', () {
      final occ = occurrencesBetween(
        start: DateTime(2026, 3, 31),
        rule: quarterlyRule,
        from: DateTime(2026, 4, 1),
        until: DateTime(2027, 4, 1),
      );
      expect(occ, [DateTime(2026, 6, 30), DateTime(2026, 9, 30), DateTime(2026, 12, 31), DateTime(2027, 3, 31)]);
    });

    test('битый INTERVAL — заметка считается разовой', () {
      expect(
        occurrencesBetween(start: DateTime(2026, 11, 15), rule: 'FREQ=MONTHLY;INTERVAL=0', from: DateTime(2026, 11, 1), until: DateTime(2027, 6, 1)),
        [DateTime(2026, 11, 15)],
      );
    });

    test('ежегодно — следующий повтор после прошедшего', () {
      final occ = occurrencesBetween(
        start: DateTime(2024, 3, 10),
        rule: 'FREQ=YEARLY',
        from: DateTime(2026, 11, 4),
        until: DateTime(2027, 12, 31),
      );
      expect(occ, [DateTime(2027, 3, 10)]);
    });

    test('без правила — только своя дата', () {
      expect(
        occurrencesBetween(start: DateTime(2026, 11, 15), rule: null, from: DateTime(2026, 11, 1), until: DateTime(2027, 1, 1)),
        [DateTime(2026, 11, 15)],
      );
      expect(
        occurrencesBetween(start: DateTime(2026, 10, 15), rule: null, from: DateTime(2026, 11, 1), until: DateTime(2027, 1, 1)),
        isEmpty,
      );
    });
  });

  group('reminderSlotsForEntry', () {
    test('одноразовая: 6 показов, включая день срока, у всех один срок', () {
      final slots = reminderSlotsForEntry(
        entryId: 7,
        date: DateTime(2026, 11, 15),
        days: 5,
        isRecurring: false,
        recurrenceRule: null,
        now: DateTime(2026, 11, 4, 10),
        horizon: const Duration(days: 62),
      );
      expect(slots.map((s) => s.at), [for (var d = 10; d <= 15; d++) DateTime(2026, 11, d, 12)]);
      expect(slots.every((s) => s.deadline == DateTime(2026, 11, 15)), isTrue);
      expect(slots.map((s) => s.notificationId).toSet(), hasLength(6));
    });

    test('еженедельная + за 15 дней: не больше одного показа в день, к ближайшему сроку', () {
      final now = DateTime(2026, 11, 4, 13);
      final slots = reminderSlotsForEntry(
        entryId: 1,
        date: DateTime(2026, 11, 6),
        days: 15,
        isRecurring: true,
        recurrenceRule: 'FREQ=WEEKLY',
        now: now,
        horizon: const Duration(days: 20),
      );
      final days = slots.map((s) => DateTime(s.at.year, s.at.month, s.at.day)).toList();
      expect(days.toSet().length, days.length);
      expect(slots.first.at, DateTime(2026, 11, 5, 12));
      expect(slots.first.deadline, DateTime(2026, 11, 6));
      // В день самого срока (6.11) напоминаем о нём же, со следующего дня — о 13.11.
      expect(slots[1].at, DateTime(2026, 11, 6, 12));
      expect(slots[1].deadline, DateTime(2026, 11, 6));
      expect(slots[2].at, DateTime(2026, 11, 7, 12));
      expect(slots[2].deadline, DateTime(2026, 11, 13));
      expect(slots.last.at.isAfter(now.add(const Duration(days: 20))), isFalse);
    });

    List<ReminderSlot> slotsFor(DateTime date, DateTime now) => reminderSlotsForEntry(
      entryId: 1,
      date: date,
      days: 5,
      isRecurring: false,
      recurrenceRule: null,
      now: now,
      horizon: const Duration(days: 62),
    );

    test('прошедший срок одноразовой — ничего', () {
      expect(slotsFor(DateTime(2026, 11, 3), DateTime(2026, 11, 4, 9)), isEmpty);
    });

    test('срок сегодня: до 12:00 показ есть, после 12:00 — нет', () {
      final deadline = DateTime(2026, 11, 4);
      expect(slotsFor(deadline, DateTime(2026, 11, 4, 9)).map((s) => s.at), [DateTime(2026, 11, 4, 12)]);
      expect(slotsFor(deadline, DateTime(2026, 11, 4, 13)), isEmpty);
    });
  });

  test('ID уведомлений в int32 и не пересекаются с ID бейджа', () {
    final slot = ReminderSlot(entryId: 99999999, at: DateTime(2026, 11, 10, 12), deadline: DateTime(2026, 11, 15));
    expect(slot.notificationId, lessThan(2147483647));
    expect(slot.notificationId, greaterThanOrEqualTo(1000000000));
  });

  group('isUpcomingForCount — счётчик на 14 дней', () {
    final now = DateTime(2026, 11, 17, 9);

    bool upcoming(DateTime date, {bool recurring = false, String? rule, bool completed = false}) => isUpcomingForCount(
          date: date,
          isRecurring: recurring,
          recurrenceRule: rule,
          isCompleted: completed,
          now: now,
        );

    test('от сегодня до сегодня + 14 дней — считаются, дальше и прошлое — нет', () {
      expect(upcoming(DateTime(2026, 11, 17)), isTrue);
      expect(upcoming(DateTime(2026, 12, 1)), isTrue);
      expect(upcoming(DateTime(2026, 12, 2)), isFalse);
      expect(upcoming(DateTime(2026, 11, 16)), isFalse);
    });

    test('выполненная разовая не считается', () {
      expect(upcoming(DateTime(2026, 11, 20), completed: true), isFalse);
    });

    test('циклическая из прошлого считается по ближайшему повтору', () {
      expect(upcoming(DateTime(2026, 1, 20), recurring: true, rule: 'FREQ=MONTHLY'), isTrue);
      expect(upcoming(DateTime(2025, 6, 1), recurring: true, rule: 'FREQ=YEARLY'), isFalse);
    });
  });

  test('показанное напоминание убирается сразу после дня срока', () {
    expect(reminderExpiresAt(DateTime(2026, 11, 16)), DateTime(2026, 11, 17));
  });

  group('кружок в календаре', () {
    final today = DateTime(2026, 11, 17);

    test('за 10 дней: до 5 дней — цвет календаря, с 5 дней до срока — красный', () {
      expect(isReminderUrgent(deadline: DateTime(2026, 11, 27), days: 10, today: today), isFalse);
      expect(isReminderUrgent(deadline: DateTime(2026, 11, 23), days: 10, today: today), isFalse);
      expect(isReminderUrgent(deadline: DateTime(2026, 11, 22), days: 10, today: today), isTrue);
      expect(isReminderUrgent(deadline: DateTime(2026, 11, 17), days: 10, today: today), isTrue);
    });

    test('за 3 дня: красный только в эти 3 дня; после срока — не красный', () {
      expect(isReminderUrgent(deadline: DateTime(2026, 11, 21), days: 3, today: today), isFalse);
      expect(isReminderUrgent(deadline: DateTime(2026, 11, 20), days: 3, today: today), isTrue);
      expect(isReminderUrgent(deadline: DateTime(2026, 11, 16), days: 3, today: today), isFalse);
    });

    test('прошедшая дата видна ещё 7 дней', () {
      expect(isPastDayBadgeVisible(day: DateTime(2026, 11, 10), today: today), isTrue);
      expect(isPastDayBadgeVisible(day: DateTime(2026, 11, 9), today: today), isFalse);
    });
  });
}
