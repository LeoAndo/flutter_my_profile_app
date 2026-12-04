import 'package:flutter/widgets.dart';
import 'package:flutter_my_profile_app/app_language.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a shared language link takes precedence over storage and browser', () {
    expect(
      resolveAppLocale(
        uri: Uri.parse('https://example.com/portfolio/?lang=en#/'),
        savedLanguage: 'ja',
        preferredLocales: const [Locale('ja', 'JP')],
      ),
      const Locale('en'),
    );
    expect(
      resolveAppLocale(
        uri: Uri.parse('https://example.com/portfolio/?lang=JA'),
        savedLanguage: 'en',
      ),
      const Locale('ja'),
    );
  });

  test('a saved language takes precedence over the browser', () {
    expect(
      resolveAppLocale(
        uri: Uri.parse('https://example.com/portfolio/'),
        savedLanguage: 'ja',
        preferredLocales: const [Locale('en', 'US')],
      ),
      const Locale('ja'),
    );
  });

  test('invalid language inputs fall back to a supported browser language', () {
    expect(
      resolveAppLocale(
        uri: Uri.parse('https://example.com/portfolio/?lang=fr'),
        savedLanguage: 'unknown',
        preferredLocales: const [
          Locale('fr', 'FR'),
          Locale('en', 'GB'),
          Locale('ja', 'JP'),
        ],
      ),
      const Locale('en'),
    );
  });

  test(
    'an unsupported browser or missing preference falls back to Japanese',
    () {
      expect(
        resolveAppLocale(
          uri: Uri.parse('https://example.com/portfolio/'),
          preferredLocales: const [Locale('de')],
        ),
        const Locale('ja'),
      );
      expect(
        resolveAppLocale(uri: Uri.parse('https://example.com/portfolio/')),
        const Locale('ja'),
      );
    },
  );
}
