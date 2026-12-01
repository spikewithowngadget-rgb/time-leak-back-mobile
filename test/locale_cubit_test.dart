import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:time_leak_flutter/feature/locale/cubit/locale_cubit.dart';

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(binding.platformDispatcher.clearLocalesTestValue);

  test('сохранённый язык важнее языка устройства', () async {
    SharedPreferences.setMockInitialValues({});
    binding.platformDispatcher.localesTestValue = const [Locale('ru')];

    await LocaleCubit().changeLanguage(AppLanguage.japanese);

    final restored = LocaleCubit();
    await restored.restore();
    expect(restored.state, const Locale('ja'));
  });

  test('без сохранённого выбора берётся первый поддерживаемый язык устройства', () async {
    SharedPreferences.setMockInitialValues({});
    binding.platformDispatcher.localesTestValue = const [Locale('kk'), Locale('ko', 'KR'), Locale('ru')];

    final cubit = LocaleCubit();
    await cubit.restore();
    expect(cubit.state, const Locale('ko'));
  });

  test('неподдерживаемый язык устройства оставляет английский', () async {
    SharedPreferences.setMockInitialValues({});
    binding.platformDispatcher.localesTestValue = const [Locale('kk')];

    final cubit = LocaleCubit();
    await cubit.restore();
    expect(cubit.state, const Locale('en'));
  });
}
