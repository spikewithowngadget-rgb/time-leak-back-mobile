import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:time_leak_flutter/feature/locale/cubit/locale_cubit.dart';

Map<String, dynamic> _readArb(String code) =>
    jsonDecode(File('lib/l10n/app_$code.arb').readAsStringSync()) as Map<String, dynamic>;

void main() {
  final template = _readArb('en');
  final keys = template.keys.where((k) => !k.startsWith('@')).toList();

  test('у каждого языка из AppLanguage есть ARB со всеми ключами шаблона', () {
    for (final language in AppLanguage.values) {
      final arb = _readArb(language.code);
      final missing = keys.where((k) => !arb.containsKey(k)).toList();
      expect(missing, isEmpty, reason: 'app_${language.code}.arb');
    }
  });

  test('ключи с плейсхолдерами не теряют их в переводах', () {
    final placeholder = RegExp(r'\{(\w+)[,}]');
    final described = template.entries
        .where((e) => e.key.startsWith('@') && !e.key.startsWith('@@'))
        .map((e) => e.key.substring(1));
    for (final key in described) {
      final expected = placeholder.allMatches(template[key] as String).map((m) => m[1]).toSet();
      for (final language in AppLanguage.values) {
        final value = _readArb(language.code)[key] as String;
        final actual = placeholder.allMatches(value).map((m) => m[1]).toSet();
        expect(actual.containsAll(expected), isTrue, reason: '$key в ${language.code}');
      }
    }
  });
}
