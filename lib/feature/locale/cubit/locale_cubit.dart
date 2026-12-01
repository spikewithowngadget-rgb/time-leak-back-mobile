import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AppLanguage {
  english('en'),
  russian('ru'),
  chinese('zh'),
  hindi('hi'),
  french('fr'),
  german('de'),
  japanese('ja'),
  spanish('es'),
  italian('it'),
  portuguese('pt'),
  korean('ko'),
  arabic('ar');

  final String code;
  const AppLanguage(this.code);
}

class LocaleCubit extends Cubit<Locale> {
  static const _prefsKey = 'app_language_code';

  // По умолчанию английский через enum
  LocaleCubit() : super(Locale(AppLanguage.english.code));

  /// Вызывается один раз в `main()` до `runApp`, чтобы первый кадр и напоминания
  /// сразу шли на нужном языке: сохранённый выбор, иначе язык устройства.
  Future<void> restore() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = _byCode(prefs.getString(_prefsKey));
    if (saved != null) {
      emit(Locale(saved.code));
      return;
    }
    for (final deviceLocale in WidgetsBinding.instance.platformDispatcher.locales) {
      final language = _byCode(deviceLocale.languageCode);
      if (language != null) {
        emit(Locale(language.code));
        return;
      }
    }
  }

  Future<void> changeLanguage(AppLanguage language) async {
    emit(Locale(language.code));
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefsKey, language.code);
  }

  AppLanguage? _byCode(String? code) {
    for (final language in AppLanguage.values) {
      if (language.code == code) return language;
    }
    return null;
  }
}

/// Короткий код для компактных кнопок (онбординг, чипы).
extension AppLanguageChipCode on AppLanguage {
  String get chipCode => switch (this) {
    AppLanguage.english => 'EN',
    AppLanguage.russian => 'RU',
    AppLanguage.chinese => 'ZH',
    AppLanguage.hindi => 'HI',
    AppLanguage.french => 'FR',
    AppLanguage.german => 'DE',
    AppLanguage.japanese => 'JA',
    AppLanguage.spanish => 'ES',
    AppLanguage.italian => 'IT',
    AppLanguage.portuguese => 'PT',
    AppLanguage.korean => 'KO',
    AppLanguage.arabic => 'AR',
  };
}

extension AppLanguageLabel on AppLanguage {
  /// Короткое название языка для списка в UI.
  String get label => switch (this) {
    AppLanguage.english => 'English',
    AppLanguage.russian => 'Русский',
    AppLanguage.chinese => '中文',
    AppLanguage.hindi => 'हिन्दी',
    AppLanguage.french => 'Français',
    AppLanguage.german => 'Deutsch',
    AppLanguage.japanese => '日本語',
    AppLanguage.spanish => 'Español',
    AppLanguage.italian => 'Italiano',
    AppLanguage.portuguese => 'Português',
    AppLanguage.korean => '한국어',
    AppLanguage.arabic => 'العربية',
  };
}
