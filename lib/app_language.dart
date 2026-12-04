import 'package:material_ui/material_ui.dart';

import 'l10n/generated/app_localizations.dart';

const supportedAppLocales = [Locale('ja'), Locale('en')];

/// Shared links override the saved choice, then browser/device preferences.
/// Unsupported languages fall back to Japanese, the original site language.
Locale resolveAppLocale({
  required Uri uri,
  String? savedLanguage,
  List<Locale> preferredLocales = const [],
}) {
  for (final code in [uri.queryParameters['lang'], savedLanguage]) {
    final normalized = code?.toLowerCase();
    if (normalized == 'ja' || normalized == 'en') {
      return Locale(normalized!);
    }
  }
  for (final locale in preferredLocales) {
    final code = locale.languageCode.toLowerCase();
    if (code == 'ja' || code == 'en') return Locale(code);
  }
  return const Locale('ja');
}

class AppLanguage extends InheritedWidget {
  const AppLanguage({
    super.key,
    required this.locale,
    required this.onChanged,
    required super.child,
  });

  final Locale locale;
  final ValueChanged<Locale> onChanged;

  static AppLanguage of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppLanguage>()!;

  @override
  bool updateShouldNotify(AppLanguage oldWidget) => locale != oldWidget.locale;
}

/// Native language names remain readable whichever language is selected.
class LanguageSwitcher extends StatelessWidget {
  const LanguageSwitcher({super.key});

  @override
  Widget build(BuildContext context) {
    final language = AppLanguage.of(context);
    final strings = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Tooltip(
        message: strings.language,
        child: SegmentedButton<Locale>(
          showSelectedIcon: false,
          segments: const [
            ButtonSegment(
              value: Locale('ja'),
              label: Text('日本語'),
              tooltip: '日本語',
            ),
            ButtonSegment(
              value: Locale('en'),
              label: Text('English'),
              tooltip: 'English',
            ),
          ],
          selected: {language.locale},
          onSelectionChanged: (selection) =>
              language.onChanged(selection.single),
        ),
      ),
    );
  }
}
