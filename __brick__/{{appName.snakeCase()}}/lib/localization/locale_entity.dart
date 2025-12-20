import 'dart:ui';

class LocaleEntity {
  const LocaleEntity({
    required this.name,
    required this.englishName,
    required this.flag,
    required this.locale,
  });

  final String name;
  final String englishName;
  final String flag;
  final Locale locale;

  String get languageCode => locale.languageCode;
}
