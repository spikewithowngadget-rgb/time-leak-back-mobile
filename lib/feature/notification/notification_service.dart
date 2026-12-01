import 'dart:async';
import 'dart:io';

import 'dart:ui' show Color;

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:time_leak_flutter/core/dependencies/injection.dart';
import 'package:time_leak_flutter/feature/calendar_page/data/repository/synced_notes_repository.dart';
import 'package:time_leak_flutter/feature/locale/cubit/locale_cubit.dart';
import 'package:time_leak_flutter/l10n/app_localizations.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  static const int androidBadgeNotificationId = 999999;
  static const String androidBadgeChannelId = 'app_badge_channel_v3';
  // Звук канала на Android неизменяем после создания — при смене звука меняем ID канала.
  static const String androidNotesChannelId = 'notes_channel_v2';
  static const String _legacyNotesChannelId = 'notes_channel';

  static const String _soundName = 'notification_sound';
  static const _androidSound = RawResourceAndroidNotificationSound(_soundName);
  static const String _iosSound = '$_soundName.caf';

  /// Цвет иконки приложения: Android красит им силуэт песочных часов в шторке.
  static const Color _brandOrange = Color(0xFFF8AD3D);

  /// Детали уведомления-напоминания. [imagePath] — превью заметки
  /// (см. ReminderThumbnails): на Android крупная картинка справа,
  /// на iOS — вложение. [timeoutAfter] — через сколько Android сам уберёт
  /// показанное уведомление.
  Future<NotificationDetails> _notesDetails({String? imagePath, Duration? timeoutAfter, String? tag}) async {
    final iosImage = imagePath == null ? null : await _iosAttachmentCopy(imagePath);
    return NotificationDetails(
      android: AndroidNotificationDetails(
        androidNotesChannelId,
        // Канал создаётся в init() с локализованным именем; здесь — запасное значение.
        'Note reminders',
        channelDescription: 'Reminders for your notes',
        icon: 'ic_notification',
        color: _brandOrange,
        largeIcon: imagePath == null ? null : FilePathAndroidBitmap(imagePath),
        importance: Importance.max,
        priority: Priority.high,
        channelShowBadge: true,
        playSound: true,
        sound: _androidSound,
        category: AndroidNotificationCategory.reminder,
        // На защищённом экране блокировки содержимое (и превью документа)
        // скрывается, если пользователь включил это в настройках Android.
        visibility: NotificationVisibility.private,
        timeoutAfter: timeoutAfter?.inMilliseconds,
        // Android не отдаёт payload показанных уведомлений, а tag отдаёт:
        // по нему [removeExpiredDelivered] узнаёт срок.
        tag: tag,
      ),
      iOS: DarwinNotificationDetails(
        presentSound: true,
        sound: _iosSound,
        attachments: iosImage == null ? null : [DarwinNotificationAttachment(iosImage)],
      ),
    );
  }

  int _attachmentSeq = 0;

  /// iOS перемещает файл вложения в своё хранилище, поэтому отдаём копию,
  /// а не кэшированное превью. Копии одного пересчёта лежат во временной папке.
  Future<String?> _iosAttachmentCopy(String imagePath) async {
    if (!Platform.isIOS) return null;
    try {
      final dir = Directory(p.join((await getTemporaryDirectory()).path, 'notification_attachments'));
      if (!await dir.exists()) await dir.create(recursive: true);
      final copy = p.join(dir.path, '${DateTime.now().microsecondsSinceEpoch}_${_attachmentSeq++}.png');
      await File(imagePath).copy(copy);
      return copy;
    } catch (e) {
      debugPrint('iOS attachment copy failed: $e');
      return null;
    }
  }

  final FlutterLocalNotificationsPlugin _notifications = FlutterLocalNotificationsPlugin();
  final SyncedNotesRepository _syncedNotesRepository;

  /// Заметка из нажатого уведомления, которую ещё никто не открыл. На холодном
  /// старте [init] выполняется до runApp, а календарь появляется только после
  /// логина и PIN, поэтому значение лежит здесь до [takeTappedEntry].
  int? _tappedEntryId;

  /// Срок, о котором напоминало нажатое уведомление (день повтора).
  DateTime? _tappedDeadline;

  final _entryTappedController = StreamController<void>.broadcast();

  /// Нажали на уведомление: заметка забирается через [takeTappedEntry].
  Stream<void> get onEntryTapped => _entryTappedController.stream;

  NotificationService(this._syncedNotesRepository);

  /// Что положить в уведомление, чтобы по нажатию открыть заметку [entryId].
  /// Срок [deadline] нужен, чтобы через неделю после него убрать уведомление
  /// из шторки (см. [removeExpiredDelivered]).
  static String payloadForEntry(int entryId, {DateTime? deadline}) {
    if (deadline == null) return '$entryId';
    final d = deadline;
    final date = '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
    return '$entryId@$date';
  }

  static int? _entryIdFromPayload(String? payload) => int.tryParse((payload ?? '').split('@').first);

  static DateTime? _deadlineFromPayload(String? payload) {
    final parts = (payload ?? '').split('@');
    return parts.length == 2 ? DateTime.tryParse(parts[1]) : null;
  }

  /// Забрать заметку из нажатого уведомления; второй вызов вернёт null.
  /// [deadline] — день срока (для циклической заметки — день повтора).
  ({int entryId, DateTime? deadline})? takeTappedEntry() {
    final id = _tappedEntryId;
    final deadline = _tappedDeadline;
    _tappedEntryId = null;
    _tappedDeadline = null;
    return id == null ? null : (entryId: id, deadline: deadline);
  }

  void _onNotificationTapped(String? payload) {
    final id = _entryIdFromPayload(payload);
    if (id == null) return;
    _tappedEntryId = id;
    _tappedDeadline = _deadlineFromPayload(payload);
    _entryTappedController.add(null);
  }

  AppLocalizations get _l10n => lookupAppLocalizations(sl<LocaleCubit>().state);

  Future<void> init() async {
    tz.initializeTimeZones();

    const AndroidInitializationSettings androidSettings = AndroidInitializationSettings(
      'ic_notification',
    );

    const DarwinInitializationSettings iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const InitializationSettings settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _notifications.initialize(
      settings: settings,
      onDidReceiveNotificationResponse: (response) => _onNotificationTapped(response.payload),
    );

    // Приложение было закрыто и запущено нажатием на уведомление.
    final launch = await _notifications.getNotificationAppLaunchDetails();
    if (launch?.didNotificationLaunchApp ?? false) {
      _onNotificationTapped(launch?.notificationResponse?.payload);
    }

    final androidImpl = _notifications
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();

    // Повторное создание канала с тем же ID обновляет имя в настройках Android.
    final l10n = _l10n;
    await androidImpl?.createNotificationChannel(
      AndroidNotificationChannel(
        androidBadgeChannelId,
        l10n.notification_channelBadge,
        description: l10n.notification_channelBadgeDescription,
        importance: Importance.high,
        showBadge: true,
      ),
    );

    await androidImpl?.deleteNotificationChannel(channelId: _legacyNotesChannelId);
    await androidImpl?.createNotificationChannel(
      AndroidNotificationChannel(
        androidNotesChannelId,
        l10n.notification_channelNotes,
        description: l10n.notification_channelNotesDescription,
        importance: Importance.max,
        showBadge: true,
        playSound: true,
        sound: _androidSound,
      ),
    );
  }

  /// Запрос разрешений после готовности Activity (не из main до runApp).
  Future<bool> ensureAndroidNotificationsEnabled() async {
    if (!Platform.isAndroid) return true;
    final androidImpl = _notifications
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    if (androidImpl == null) return false;

    var enabled = await androidImpl.areNotificationsEnabled() ?? false;
    if (!enabled) {
      enabled = await androidImpl.requestNotificationsPermission() ?? false;
    }

    try {
      await androidImpl.requestExactAlarmsPermission();
    } catch (e, st) {
      debugPrint('requestExactAlarmsPermission: $e\n$st');
    }

    return enabled;
  }

  /// Показать число напоминаний на иконке через активное уведомление + number.
  Future<void> updateAndroidIconBadge(int count) async {
    if (!Platform.isAndroid) return;
    if (!await ensureAndroidNotificationsEnabled()) {
      debugPrint('updateAndroidIconBadge: notifications disabled');
      return;
    }

    if (count <= 0) {
      await _notifications.cancel(id: androidBadgeNotificationId);
      return;
    }

    final l10n = _l10n;
    await _notifications.show(
      id: androidBadgeNotificationId,
      title: 'TimeLeak',
      body: l10n.notification_noteCount(count),
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          androidBadgeChannelId,
          l10n.notification_channelBadge,
          channelDescription: l10n.notification_channelBadgeDescription,
          icon: 'ic_notification',
          color: _brandOrange,
          importance: Importance.high,
          priority: Priority.high,
          number: count,
          channelShowBadge: true,
          showWhen: false,
          onlyAlertOnce: true,
          autoCancel: false,
          ongoing: true,
          category: AndroidNotificationCategory.reminder,
          visibility: NotificationVisibility.public,
        ),
      ),
    );
  }

  /// Точные будильники на Android 12+ требуют отдельного разрешения;
  /// без него планируем неточно (система может сдвинуть показ на минуты).
  Future<AndroidScheduleMode> androidScheduleMode() async {
    if (!Platform.isAndroid) return AndroidScheduleMode.exactAllowWhileIdle;
    final androidImpl = _notifications
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    try {
      final canExact = await androidImpl?.canScheduleExactNotifications() ?? false;
      return canExact ? AndroidScheduleMode.exactAllowWhileIdle : AndroidScheduleMode.inexactAllowWhileIdle;
    } catch (e, st) {
      debugPrint('canScheduleExactNotifications: $e\n$st');
      return AndroidScheduleMode.inexactAllowWhileIdle;
    }
  }

  /// Запланировать показ на [scheduledDate]. Прошедшие моменты пропускаются
  /// (плагин бросает на дату в прошлом).
  Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
    AndroidScheduleMode? androidScheduleMode,
    String? payload,
    String? imagePath,
    DateTime? expiresAt,
  }) async {
    if (!scheduledDate.isAfter(DateTime.now())) return;

    final when = tz.TZDateTime.from(scheduledDate, tz.local);
    final mode = androidScheduleMode ?? await this.androidScheduleMode();
    final details = await _notesDetails(
      imagePath: imagePath,
      timeoutAfter: expiresAt?.difference(scheduledDate),
      tag: Platform.isAndroid ? payload : null,
    );
    try {
      await _notifications.zonedSchedule(
        id: id,
        title: title,
        body: body,
        scheduledDate: when,
        notificationDetails: details,
        androidScheduleMode: mode,
        payload: payload,
      );
    } catch (e, st) {
      if (mode == AndroidScheduleMode.inexactAllowWhileIdle) rethrow;
      debugPrint('exact schedule failed, fallback inexact: $e\n$st');
      await _notifications.zonedSchedule(
        id: id,
        title: title,
        body: body,
        scheduledDate: when,
        notificationDetails: details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        payload: payload,
      );
    }
  }

  /// Убрать из шторки напоминания с истёкшим сроком. На Android это делает
  /// и сама система по `timeoutAfter`; здесь — для iOS и для уведомлений,
  /// которые Android показал с опозданием (после перезагрузки телефона плагин
  /// заново ставит прошедшие будильники, и они срабатывают сразу).
  Future<void> removeExpiredDelivered(DateTime Function(DateTime deadline) expiresAt) async {
    try {
      final now = DateTime.now();
      final active = await _notifications.getActiveNotifications();
      for (final n in active) {
        final id = n.id;
        if (id == null || id == androidBadgeNotificationId) continue;
        final deadline = _deadlineFromPayload(n.payload) ?? _deadlineFromPayload(n.tag);
        if (deadline != null && !now.isBefore(expiresAt(deadline))) {
          await _notifications.cancel(id: id, tag: n.tag);
        }
      }
    } catch (e, st) {
      debugPrint('removeExpiredDelivered: $e\n$st');
    }
  }

  /// Снять все запланированные (ещё не показанные) уведомления.
  /// Уже показанные, в том числе бейдж-уведомление на Android, не трогает.
  Future<void> cancelAllPending() => _notifications.cancelAllPendingNotifications();

  SyncedNotesRepository get syncedNotesRepository => _syncedNotesRepository;
}
