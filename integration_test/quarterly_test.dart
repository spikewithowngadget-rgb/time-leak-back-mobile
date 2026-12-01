// Сквозная проверка на симуляторе: вход → PIN → календарь → заметка →
// «Ежеквартально» → сохранение → что вернул сервер → откат.
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:time_leak_flutter/core/dependencies/injection.dart';
import 'package:time_leak_flutter/core/security/pin_session.dart';
import 'package:time_leak_flutter/core/service/deep_link_service.dart';
import 'package:time_leak_flutter/core/storage/media_paths.dart';
import 'package:time_leak_flutter/feature/notification/notification_service.dart';
import 'package:time_leak_flutter/feature/calendar_page/data/models/calendar_entry_model.dart';
import 'package:time_leak_flutter/feature/calendar_page/data/repository/synced_notes_repository.dart';
import 'package:time_leak_flutter/feature/calendar_page/presentation/cubit/calendar_cubit.dart';
import 'package:time_leak_flutter/feature/calendar_page/presentation/widget/calendar_grid.dart';
import 'package:time_leak_flutter/feature/core/data/repository/notes_repository.dart';
import 'package:time_leak_flutter/feature/locale/cubit/locale_cubit.dart';
import 'package:time_leak_flutter/feature/notification/reminder_schedule.dart';
import 'package:time_leak_flutter/l10n/app_localizations.dart';
import 'package:time_leak_flutter/main.dart' as app;

const phone = String.fromEnvironment('PHONE');
const password = String.fromEnvironment('PASSWORD');

AppLocalizations get l => lookupAppLocalizations(sl<LocaleCubit>().state);

Future<void> checkpoint(String name) async {
  // ignore: avoid_print
  print('CHECKPOINT $name');
  await Future<void>.delayed(const Duration(seconds: 3));
}

Future<void> waitFor(WidgetTester t, Finder f, {int seconds = 40}) async {
  final end = DateTime.now().add(Duration(seconds: seconds));
  while (DateTime.now().isBefore(end)) {
    AppLock.onUserActivity();
    await t.pump(const Duration(milliseconds: 300));
    if (f.evaluate().isNotEmpty) return;
  }
  final texts = find.byType(Text).evaluate().map((e) => (e.widget as Text).data).whereType<String>().toList();
  // ignore: avoid_print
  print('ON SCREEN: $texts');
  await checkpoint('fail');
  throw TestFailure('Не дождался: $f');
}

Future<void> idle(WidgetTester t, int seconds) async {
  for (var i = 0; i < seconds * 4; i++) {
    AppLock.onUserActivity();
    await t.pump(const Duration(milliseconds: 250));
  }
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Ежеквартально: выбор, сохранение, ответ сервера', (t) async {
    expect(phone, isNotEmpty, reason: 'передайте --dart-define=PHONE=...');
    // Как main(), но без ожидания системного диалога «Разрешить уведомления»:
    // тест не может нажать на него, а init() ждёт ответа.
    await MediaPaths.init();
    setupLocator();
    await sl<LocaleCubit>().restore();
    unawaited(sl<NotificationService>().init());
    await sl<DeepLinkService>().init();
    runApp(const app.MyApp());
    await idle(t, 3);

    await sl<LocaleCubit>().changeLanguage(AppLanguage.values.firstWhere((x) => x.code == 'ru'));
    await idle(t, 1);

    // Онбординг (на чистой установке) или сразу вход
    await waitFor(t, find.byWidgetPredicate((w) =>
        w is Text && (w.data == l.onboarding_skip || w.data == l.login_signIn)));
    if (find.text(l.onboarding_skip).evaluate().isNotEmpty) {
      await checkpoint('onboarding');
      await t.tap(find.text(l.onboarding_skip));
      await idle(t, 2);
    }

    // Вход
    await waitFor(t, find.text(l.login_signIn));
    await checkpoint('login');
    final fields = find.byType(TextField);
    await t.enterText(fields.at(0), phone);
    await t.enterText(fields.at(1), password);
    await t.tap(find.text(l.login_signIn));

    // PIN: создать и подтвердить
    await waitFor(t, find.byWidgetPredicate((w) =>
        w is Text && (w.data == l.pin_createCode || w.data == l.pin_accessCode)));
    await checkpoint('pin');
    final rounds = find.text(l.pin_createCode).evaluate().isNotEmpty ? 2 : 1;
    for (var round = 0; round < rounds; round++) {
      for (final d in ['1', '2', '3', '4']) {
        await t.tap(find.text(d).last);
        await t.pump(const Duration(milliseconds: 200));
      }
      await idle(t, 1);
    }

    // Календарь
    await waitFor(t, find.byType(CalendarGrid));
    await idle(t, 5);
    await checkpoint('calendar');

    // Будущая разовая заметка, одна в своём дне
    final repo = sl<SyncedNotesRepository>();
    final today = DateTime.now();
    List<CalendarEntryModel> entries = [];
    for (var i = 0; i < 20 && entries.isEmpty; i++) {
      entries = (await repo.getCalendarsByRange(today, DateTime(today.year + 3)))
          .where((e) => e.backendNoteId != null)
          .toList();
      if (entries.isEmpty) await idle(t, 2);
    }
    expect(entries, isNotEmpty, reason: 'в аккаунте нет будущих заметок');
    final perDay = <DateTime, int>{};
    for (final e in entries) {
      final d = DateTime(e.date.year, e.date.month, e.date.day);
      perDay[d] = (perDay[d] ?? 0) + 1;
    }
    final target = entries.firstWhere(
      (e) => !e.isRecurring && perDay[DateTime(e.date.year, e.date.month, e.date.day)] == 1,
      orElse: () => entries.first,
    );
    final original = (lifecycle: target.lifecycle, rule: target.recurrenceRule, title: target.title);
    // ignore: avoid_print
    print('TARGET id=${target.id} backend=${target.backendNoteId} date=${target.date} '
        'lifecycle=${target.lifecycle} rule=${target.recurrenceRule} title=${target.title}');

    final cubit = t.element(find.byType(CalendarGrid)).read<CalendarCubit>();
    cubit.goToMonth(target.date);
    await cubit.openDay(target.date);
    await idle(t, 3);
    await waitFor(t, find.byIcon(Icons.edit_outlined));
    await checkpoint('day');

    // Редактирование: Циклическая → Ежеквартально
    await t.tap(find.byIcon(Icons.edit_outlined).first);
    await waitFor(t, find.text(l.note_typeRecurring));
    await t.tap(find.text(l.note_typeRecurring));
    await idle(t, 1);
    await waitFor(t, find.text(l.calendar_reminderLabel_quarterly));
    await t.tap(find.text(l.calendar_reminderLabel_quarterly));
    await idle(t, 1);
    await checkpoint('sheet_quarterly');
    final save = find.text(l.calendar_reminderDialog_save);
    await t.ensureVisible(save.last);
    await t.tap(save.last);
    var sawError = false;
    for (var i = 0; i < 24 && !sawError; i++) {
      await idle(t, 0);
      AppLock.onUserActivity();
      await t.pump(const Duration(milliseconds: 250));
      sawError = find.text(l.calendar_status_saveError).evaluate().isNotEmpty;
    }
    // ignore: avoid_print
    print('SAVE_ERROR_SNACKBAR=$sawError');
    await idle(t, 2);
    await checkpoint('saved');

    // Телефон и сервер должны совпадать: либо оба «Ежеквартально»
    // (бэкенд обновлён), либо сервер отклонил и телефон откатил изменение.
    final local = (await repo.getCalendarsByDate(target.date)).firstWhere((e) => e.id == target.id);
    final notes = sl<NotesRepository>();
    final server = await notes.getNoteById(target.backendNoteId!);
    final errorShown = find.text(l.calendar_status_saveError).evaluate().isNotEmpty;
    // ignore: avoid_print
    print('LOCAL lifecycle=${local.lifecycle} rule=${local.recurrenceRule}');
    // ignore: avoid_print
    print('SERVER lifecycle=${server.lifecycle} rule=${server.recurrenceRule} occurrences=${server.occurrences}');
    // ignore: avoid_print
    print('ERROR_SHOWN_RECENTLY=$errorShown');
    expect(local.lifecycle, server.lifecycle, reason: 'тип заметки разошёлся');
    expect(local.recurrenceRule, server.recurrenceRule, reason: 'правило повтора разошлось');

    if (server.recurrenceRule == quarterlyRule) {
      // ignore: avoid_print
      print('BACKEND SUPPORTS QUARTERLY');
      await cubit.editEntry(local,
          title: original.title ?? '', lifecycle: original.lifecycle, recurrenceRule: original.rule);
      await idle(t, 4);
      final restored = await notes.getNoteById(target.backendNoteId!);
      // ignore: avoid_print
      print('RESTORED lifecycle=${restored.lifecycle} rule=${restored.recurrenceRule}');
    } else {
      // ignore: avoid_print
      print('BACKEND REJECTED QUARTERLY, PHONE ROLLED BACK');
      expect(local.lifecycle, original.lifecycle);
    }
    await checkpoint('end');
  });
}
