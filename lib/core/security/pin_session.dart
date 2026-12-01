import 'dart:async';

import 'package:flutter/widgets.dart';

/// Разблокировка календаря в рамках сессии приложения (до выхода или сброса токена).
class PinSession {
  PinSession._();

  static bool _calendarUnlocked = false;

  static bool get calendarUnlocked => _calendarUnlocked;

  static void unlock() {
    _calendarUnlocked = true;
  }

  static void reset() {
    _calendarUnlocked = false;
    AppLock._reset();
  }

  /// Блокировка календаря без сброса сохранённого PIN (неактивность / фон).
  static void lock() {
    _calendarUnlocked = false;
  }
}

/// Автоблокировка: после [timeout] без касаний или в фоне приложение снова
/// просит PIN. В заметках лежат личные документы, поэтому оставленный без
/// присмотра телефон не должен показывать календарь.
///
/// Блокировка срабатывает, только когда PIN уже введён в этой сессии
/// ([PinSession.calendarUnlocked]): на логине и онбординге закрывать нечего.
/// Экран PIN поверх всего приложения рисует слой в `MaterialApp.builder`,
/// он слушает [locked].
class AppLock {
  AppLock._();

  static const Duration timeout = Duration(minutes: 1);

  static final ValueNotifier<bool> locked = ValueNotifier<bool>(false);

  static Timer? _idleTimer;
  static DateTime? _backgroundAt;

  /// Касание экрана: отсчёт неактивности начинается заново.
  static void onUserActivity() {
    if (!PinSession.calendarUnlocked || locked.value) return;
    _restartIdleTimer();
  }

  /// Приложение ушло в фон (свернули, погасили экран, открыли камеру).
  static void onBackground() {
    _idleTimer?.cancel();
    _backgroundAt ??= DateTime.now();
  }

  /// Приложение снова на экране: пробыло в фоне [timeout] и дольше — блокируем.
  static void onForeground() {
    final backgroundAt = _backgroundAt;
    _backgroundAt = null;
    if (backgroundAt != null && DateTime.now().difference(backgroundAt) >= timeout) {
      lock();
    } else {
      onUserActivity();
    }
  }

  static void lock() {
    _idleTimer?.cancel();
    if (!PinSession.calendarUnlocked) return;
    PinSession.lock();
    // Иначе набор с клавиатуры уйдёт в поле, спрятанное под экраном PIN.
    FocusManager.instance.primaryFocus?.unfocus();
    locked.value = true;
  }

  /// PIN или биометрия приняты.
  static void unlocked() {
    PinSession.unlock();
    locked.value = false;
    _restartIdleTimer();
  }

  static void _restartIdleTimer() {
    _idleTimer?.cancel();
    _idleTimer = Timer(timeout, lock);
  }

  static void _reset() {
    _idleTimer?.cancel();
    _idleTimer = null;
    _backgroundAt = null;
    locked.value = false;
  }
}
