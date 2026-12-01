/// Чистая логика расписания напоминаний — без плагинов и БД, чтобы её можно
/// было покрыть тестами.
///
/// Правило: напоминание «за N дней» до срока D срабатывает каждый день
/// с D−N по сам день D включительно, всегда в [reminderHour]:00 по местному
/// времени (ночью уведомление никто не услышит). Для «за 5 дней до 15.11» это
/// 10, 11, 12, 13, 14 и 15 ноября в 12:00. Уже прошедшие моменты пропускаются,
/// поэтому если срок ближе N дней — уведомления идут с ближайшего 12:00.
library;

/// Час срабатывания напоминаний.
const int reminderHour = 12;

/// Максимум дней «за сколько напомнить» — и для одноразовых, и для циклических.
const int reminderMaxDays = 15;

const int _minutesPerDay = 24 * 60;

/// Сколько дней «за» хранится в [reminderMinutes] (в БД лежат минуты).
/// Старые значения меньше суток считаем за 1 день, больше лимита — обрезаем.
int? reminderDaysFromMinutes(int? reminderMinutes) {
  if (reminderMinutes == null || reminderMinutes <= 0) return null;
  final days = reminderMinutes ~/ _minutesPerDay;
  return days.clamp(1, reminderMaxDays);
}

/// Первый момент срабатывания для срока [deadline] — D−N в 12:00.
DateTime reminderStart(DateTime deadline, int days) =>
    DateTime(deadline.year, deadline.month, deadline.day - days, reminderHour);

/// За сколько дней до срока кружок над датой в календаре становится красным.
/// Раньше (если пользователь выбрал «за X > 5 дней») кружок обычного цвета
/// календаря, но уведомления в 12:00 всё равно приходят каждый день.
const int reminderUrgentDays = 5;

/// Сколько дней после срока кружок над датой ещё виден в календаре.
const int pastDeadlineBadgeDays = 7;

/// Кружок над датой срока [deadline] сегодня красный: идёт окно напоминания
/// и до срока осталось не больше [reminderUrgentDays] дней.
bool isReminderUrgent({
  required DateTime deadline,
  required int days,
  required DateTime today,
}) {
  // UTC — чтобы переход на летнее время не съел день.
  final daysLeft = DateTime.utc(deadline.year, deadline.month, deadline.day)
      .difference(DateTime.utc(today.year, today.month, today.day))
      .inDays;
  return daysLeft >= 0 && daysLeft <= days && daysLeft <= reminderUrgentDays;
}

/// Прошедшую дату [day] ещё показываем с кружком: прошло не больше
/// [pastDeadlineBadgeDays] дней.
bool isPastDayBadgeVisible({required DateTime day, required DateTime today}) {
  final cell = DateTime(day.year, day.month, day.day);
  final t = DateTime(today.year, today.month, today.day);
  return !cell.isBefore(DateTime(t.year, t.month, t.day - pastDeadlineBadgeDays));
}

/// Сегодня [today] попадает в окно напоминания срока [deadline]: с D−N по сам D.
bool isInReminderWindow({
  required DateTime deadline,
  required int days,
  required DateTime today,
}) {
  final day = DateTime(today.year, today.month, today.day);
  final last = DateTime(deadline.year, deadline.month, deadline.day);
  final first = DateTime(deadline.year, deadline.month, deadline.day - days);
  return !day.isBefore(first) && !day.isAfter(last);
}

/// Моменты срабатывания (D−N … D в 12:00) для одного срока, только будущие.
List<DateTime> reminderTimesForDeadline({
  required DateTime deadline,
  required int days,
  required DateTime now,
}) {
  final result = <DateTime>[];
  for (var i = days; i >= 0; i--) {
    final at = DateTime(deadline.year, deadline.month, deadline.day - i, reminderHour);
    if (at.isAfter(now)) result.add(at);
  }
  return result;
}

/// Даты повторов циклической заметки, начиная с [from] (по дню) и не позже [until].
/// Неизвестное правило или его отсутствие — заметка считается разовой.
List<DateTime> occurrencesBetween({
  required DateTime start,
  required String? rule,
  required DateTime from,
  required DateTime until,
}) {
  final first = DateTime(start.year, start.month, start.day);
  final fromDay = DateTime(from.year, from.month, from.day);
  final untilDay = DateTime(until.year, until.month, until.day);

  final (freq, interval) = _parseRule(rule);
  final DateTime Function(int k)? nth = switch (freq) {
    'WEEKLY' => (k) => DateTime(first.year, first.month, first.day + 7 * interval * k),
    'MONTHLY' => (k) => _clampedDate(first.year, first.month + interval * k, first.day),
    'YEARLY' => (k) => _clampedDate(first.year + interval * k, first.month, first.day),
    _ => null,
  };

  if (nth == null) {
    final inRange = !first.isBefore(fromDay) && !first.isAfter(untilDay);
    return inRange ? [first] : const [];
  }

  final result = <DateTime>[];
  // Ограничитель на случай битых данных — больше нам точно не понадобится.
  for (var k = 0; k < 10000; k++) {
    final occ = nth(k);
    if (occ.isAfter(untilDay)) break;
    if (!occ.isBefore(fromDay)) result.add(occ);
  }
  return result;
}

/// Даты повторов с сервера [serverDates] совпадают с тем, что даёт правило
/// [rule] от даты начала [start]. Саму дату начала не сравниваем: сервер может
/// как включать её в список, так и нет. Пустой список проверить нечем —
/// считаем, что совпадает.
bool occurrencesMatchRule({
  required DateTime start,
  required String? rule,
  required Iterable<DateTime> serverDates,
}) {
  final startDay = DateTime(start.year, start.month, start.day);
  final server = serverDates.map((d) => DateTime(d.year, d.month, d.day)).where((d) => d != startDay).toSet();
  if (server.isEmpty) return true;
  final sorted = server.toList()..sort();
  final local = occurrencesBetween(start: startDay, rule: rule, from: sorted.first, until: sorted.last)
      .where((d) => d != startDay)
      .toSet();
  return local.length == server.length && local.containsAll(server);
}

/// Когда убрать показанное уведомление о сроке [deadline]: сразу после
/// конца дня срока — напоминание с истёкшей датой больше не висит в шторке.
DateTime reminderExpiresAt(DateTime deadline) => DateTime(deadline.year, deadline.month, deadline.day + 1);

/// Сколько дней после сегодняшнего учитывает счётчик заметок на иконке
/// и в уведомлении «N заметок» (0–14 дней): дальние сроки сейчас не важны.
const int upcomingCountDays = 14;

/// Заметка попадает в счётчик: её дата (для циклической — ближайший повтор)
/// от сегодня до сегодня + [upcomingCountDays] включительно.
/// Выполненные разовые заметки не считаются.
bool isUpcomingForCount({
  required DateTime date,
  required bool isRecurring,
  required String? recurrenceRule,
  required bool isCompleted,
  required DateTime now,
}) {
  if (isCompleted && !isRecurring) return false;
  final today = DateTime(now.year, now.month, now.day);
  return occurrencesBetween(
    start: date,
    rule: isRecurring ? recurrenceRule : null,
    from: today,
    until: DateTime(today.year, today.month, today.day + upcomingCountDays),
  ).isNotEmpty;
}

/// Правило «Ежеквартально» — раз в 3 месяца (RRULE).
const String quarterlyRule = 'FREQ=MONTHLY;INTERVAL=3';

/// Частота и шаг из RRULE: 'FREQ=MONTHLY;INTERVAL=3' → ('MONTHLY', 3).
/// Без INTERVAL шаг 1; битый шаг — правило считается неизвестным.
(String?, int) _parseRule(String? rule) {
  if (rule == null) return (null, 1);
  String? freq;
  var interval = 1;
  for (final part in rule.split(';')) {
    final kv = part.split('=');
    if (kv.length != 2) continue;
    final key = kv[0].trim().toUpperCase(), value = kv[1].trim().toUpperCase();
    if (key == 'FREQ') freq = value;
    if (key == 'INTERVAL') {
      final n = int.tryParse(value);
      if (n == null || n < 1) return (null, 1);
      interval = n;
    }
  }
  return (freq, interval);
}

/// 31-е число в коротком месяце → последний день месяца (а не перескок в следующий).
DateTime _clampedDate(int year, int month, int day) {
  final lastDay = DateTime(year, month + 1, 0).day;
  return DateTime(year, month, day > lastDay ? lastDay : day);
}

/// Один запланированный показ: заметка, момент срабатывания и срок, к которому он относится.
class ReminderSlot {
  final int entryId;
  final DateTime at;
  final DateTime deadline;

  const ReminderSlot({required this.entryId, required this.at, required this.deadline});

  /// Стабильный ID уведомления: одна заметка — не больше одного показа в день.
  /// Диапазон 1 000 000 000 … 1 999 999 999 не пересекается с ID бейджа
  /// и старыми ID (= id заметки), укладывается в int32.
  int get notificationId {
    final epochDay = DateTime.utc(at.year, at.month, at.day).millisecondsSinceEpoch ~/ Duration.millisecondsPerDay;
    return 1000000000 + (entryId % 10000000) * 100 + (epochDay % 100);
  }
}

/// Все будущие показы для заметки (с учётом повторов), не дальше [horizon] от [now].
/// Если окна соседних повторов пересекаются (еженедельная + «за 30 дней»),
/// в один день остаётся один показ — к ближайшему сроку.
List<ReminderSlot> reminderSlotsForEntry({
  required int entryId,
  required DateTime date,
  required int days,
  required bool isRecurring,
  required String? recurrenceRule,
  required DateTime now,
  required Duration horizon,
}) {
  final until = now.add(horizon);
  final deadlines = occurrencesBetween(
    start: date,
    rule: isRecurring ? recurrenceRule : null,
    // Срок в прошлом уже не даст показов; срок сегодня ещё даёт показ в 12:00.
    from: DateTime(now.year, now.month, now.day),
    until: until.add(Duration(days: days)),
  );

  final byDay = <DateTime, ReminderSlot>{};
  for (final deadline in deadlines) {
    for (final at in reminderTimesForDeadline(deadline: deadline, days: days, now: now)) {
      if (at.isAfter(until)) continue;
      final day = DateTime(at.year, at.month, at.day);
      byDay.putIfAbsent(day, () => ReminderSlot(entryId: entryId, at: at, deadline: deadline));
    }
  }
  final slots = byDay.values.toList()..sort((a, b) => a.at.compareTo(b.at));
  return slots;
}
