import 'package:flutter/widgets.dart';

/// Supported locales for Arabic (RTL) and English (LTR).
abstract final class AppLocales {
  static const Locale arabic = Locale('ar');
  static const Locale english = Locale('en');
  static const List<Locale> supported = [arabic, english];
  static const String translationsPath =
      'packages/shared/assets/translations';

  static bool isRtl(Locale locale) => locale.languageCode == 'ar';
}

