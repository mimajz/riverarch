import 'dart:ui';

import 'package:{{appName.snakeCase()}}/config/providers.dart';
import 'package:{{appName.snakeCase()}}/localization/locale_entity.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'localization_provider.g.dart';

const supportedLocales = [
  LocaleEntity(
    name: 'English (GB)',
    englishName: 'English (GB)',
    flag: '🇬🇧',
    locale: Locale('en', 'GB'),
  ),
  LocaleEntity(
    name: 'English (US)',
    englishName: 'English (US)',
    flag: '🇺🇸',
    locale: Locale('en', 'US'),
  ),
];

@Riverpod(keepAlive: true)
class LocaleNotifier extends _$LocaleNotifier {
  @override
  LocaleEntity build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    final locale = prefs.getString('locale') ?? 'en-GB';
    return supportedLocales.firstWhere(
      (element) => element.locale.toLanguageTag() == locale,
      orElse: () => supportedLocales.first,
    );
  }

  Future<void> setLocale(LocaleEntity locale) async {
    state = locale;
    await ref
        .read(sharedPreferencesProvider)
        .setString('locale', locale.locale.toLanguageTag());
  }
}
