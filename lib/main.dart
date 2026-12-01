import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:time_leak_flutter/core/dependencies/injection.dart';
import 'package:time_leak_flutter/core/router/app_router.dart';
import 'package:time_leak_flutter/core/security/pin_session.dart';
import 'package:time_leak_flutter/core/service/deep_link_service.dart';
import 'package:time_leak_flutter/core/storage/media_paths.dart';
import 'package:time_leak_flutter/feature/locale/cubit/locale_cubit.dart';
import 'package:time_leak_flutter/feature/notification/app_icon_badge_service.dart';
import 'package:time_leak_flutter/feature/notification/notification_service.dart';
import 'package:time_leak_flutter/feature/notification/reminder_scheduler.dart';
import 'package:time_leak_flutter/feature/pin/presentation/calendar_pin_gate.dart';
import 'package:time_leak_flutter/l10n/app_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await MediaPaths.init();
  setupLocator();
  await sl<LocaleCubit>().restore();
  await sl<NotificationService>().init();
  await sl<DeepLinkService>().init();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  StreamSubscription<Locale>? _localeSubscription;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // Тексты уведомлений («N заметок», напоминания) — на выбранном языке.
    _localeSubscription = sl<LocaleCubit>().stream.listen((_) {
      sl<AppIconBadgeService>().refresh();
      sl<ReminderScheduler>().rescheduleAll();
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      sl<AppIconBadgeService>().start();
      // Сдвигаем окно запланированных напоминаний (лимит iOS, циклические заметки, смена часового пояса).
      sl<ReminderScheduler>().rescheduleAll();
    });
  }

  @override
  void dispose() {
    _localeSubscription?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        AppLock.onForeground();
        sl<AppIconBadgeService>().refresh();
        sl<ReminderScheduler>().rescheduleAll();
      case AppLifecycleState.hidden:
      case AppLifecycleState.paused:
        AppLock.onBackground();
      case AppLifecycleState.inactive:
      case AppLifecycleState.detached:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final appRouter = sl<AppRouter>();
    return MultiBlocProvider(
      providers: [BlocProvider(create: (_) => sl<LocaleCubit>())],
      child: BlocBuilder<LocaleCubit, Locale>(
        builder: (context, locale) {
          return MaterialApp.router(
            title: 'TimeLeak',
            theme: ThemeData(fontFamily: 'Arial'),
            routerConfig: appRouter.config(),
            debugShowCheckedModeBanner: false,
            builder: (context, child) => _AppLockLayer(child: child ?? const SizedBox.shrink()),
            locale: locale,
            supportedLocales: AppLanguage.values.map((lang) => Locale(lang.code)).toList(),
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
          );
        },
      ),
    );
  }
}

/// Над всем навигатором: считает касания для [AppLock] и при блокировке
/// закрывает приложение экраном PIN — вместе с открытыми поверх календаря
/// диалогами, просмотрщиками и страницами.
class _AppLockLayer extends StatelessWidget {
  const _AppLockLayer({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (_) => AppLock.onUserActivity(),
      child: ValueListenableBuilder<bool>(
        valueListenable: AppLock.locked,
        builder: (context, locked, _) {
          return Stack(
            children: [
              ExcludeSemantics(excluding: locked, child: child),
              if (locked)
                Positioned.fill(
                  // Свой Overlay: экран PIN выше навигатора, а TopSnackBar ищет Overlay.
                  child: Overlay(
                    initialEntries: [
                      OverlayEntry(builder: (_) => const CalendarPinGate(child: SizedBox.shrink())),
                    ],
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
