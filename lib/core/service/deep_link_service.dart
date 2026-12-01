import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:time_leak_flutter/core/dependencies/injection.dart';
import 'package:time_leak_flutter/core/storage/app_database.dart';
import 'package:time_leak_flutter/feature/calendar_page/data/repository/synced_notes_repository.dart';
import 'package:time_leak_flutter/feature/locale/cubit/locale_cubit.dart';
import 'package:time_leak_flutter/l10n/app_localizations.dart';

/// Приём шеринг-ссылок на заметку:
///   https://timeleak.kz/share/{token}
///   https://api.timeleak.kz/api/v1/notes/shared/{token}
///   timeleak://share/{token}  — фоллбэк для in-app браузеров мессенджеров,
///   откуда Universal Links часто не перехватываются.
///
/// Встроенный диплинкинг Flutter выключен (FlutterDeepLinkingEnabled и
/// flutter_deeplinking_enabled = false): у auto_route нет маршрута под
/// /share/{token}, и роутер уводил бы приложение на пустой экран. Ссылку
/// целиком разбирает этот сервис.
class DeepLinkService {
  final AppLinks _appLinks = AppLinks();
  final SyncedNotesRepository _syncedNotes;
  final AppDatabase _db;

  StreamSubscription<Uri>? _sub;

  final _importedDateController = StreamController<DateTime>.broadcast();
  Stream<DateTime> get onNoteImported => _importedDateController.stream;

  final _errorController = StreamController<String>.broadcast();
  Stream<String> get onImportError => _errorController.stream;

  /// Токен ссылки, открытой до входа в аккаунт: скачивание файлов заметки идёт
  /// с авторизацией, поэтому ждём логина и дорабатываем из [processPendingLink].
  String? _pendingToken;

  /// Результат импорта, который некому было отдать. На холодном старте
  /// [init] вызывается до runApp, а календарь подписывается много позже;
  /// broadcast-стрим события без слушателей выбрасывает, поэтому держим их
  /// здесь до первого [processPendingLink].
  DateTime? _unseenImportedDate;
  String? _unseenError;

  DeepLinkService(this._syncedNotes, this._db);

  Future<void> init() async {
    final initial = await _appLinks.getInitialLink();
    if (initial != null) await _handleUri(initial);

    _sub = _appLinks.uriLinkStream.listen(_handleUri);
  }

  void dispose() {
    _sub?.cancel();
    _importedDateController.close();
    _errorController.close();
  }

  /// Вызывается календарём после монтирования: догоняет ссылку, которая пришла
  /// до появления слушателя или до входа в аккаунт.
  Future<void> processPendingLink() async {
    final error = _unseenError;
    if (error != null) {
      _unseenError = null;
      _errorController.add(error);
    }

    final date = _unseenImportedDate;
    if (date != null) {
      _unseenImportedDate = null;
      _importedDateController.add(date);
      return;
    }

    final token = _pendingToken;
    if (token != null) {
      _pendingToken = null;
      await _importSharedNote(token);
    }
  }

  Future<void> _handleUri(Uri uri) async {
    final token = _extractShareToken(uri);
    if (token == null) return;

    if (await _db.getTokens() == null) {
      _pendingToken = token;
      return;
    }
    await _importSharedNote(token);
  }

  String? _extractShareToken(Uri uri) {
    final isWebLink = uri.scheme == 'http' || uri.scheme == 'https';
    // В timeleak://share/{token} маркер лежит в host, а не в пути.
    final segments = <String>[
      if (!isWebLink && uri.host.isNotEmpty) uri.host,
      ...uri.pathSegments,
    ];

    if (segments.length >= 2) {
      final marker = segments[segments.length - 2];
      final token = segments.last;
      if ((marker == 'share' || marker == 'shared') && token.isNotEmpty) return token;
    }

    final q = uri.queryParameters['token'];
    if (q != null && q.isNotEmpty) return q;
    return null;
  }

  Future<void> _importSharedNote(String token) async {
    try {
      final shared = await _syncedNotes.getSharedNote(token);
      await _syncedNotes.importSharedNote(shared);

      final date = shared.noteDate != null && shared.noteDate!.isNotEmpty
          ? DateTime.parse(shared.noteDate!)
          : DateTime.now();

      if (_importedDateController.hasListener) {
        _importedDateController.add(date);
      } else {
        _unseenImportedDate = date;
      }
    } catch (_) {
      final message = lookupAppLocalizations(sl<LocaleCubit>().state).deepLink_errorOpenNote;
      if (_errorController.hasListener) {
        _errorController.add(message);
      } else {
        _unseenError = message;
      }
    }
  }
}
