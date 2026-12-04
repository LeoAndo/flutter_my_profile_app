import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import 'app_language.dart';
import 'certification_page.dart';
import 'demo1.dart';
import 'experience_category.dart';
import 'l10n/generated/app_localizations.dart';
import 'locale_preferences.dart' as preferences;
import 'portphorio_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key, this.initialLocale});

  final Locale? initialLocale;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late Locale _locale;

  @override
  void initState() {
    super.initState();
    _locale =
        widget.initialLocale ??
        resolveAppLocale(
          uri: Uri.base,
          savedLanguage: preferences.readSavedLanguage(),
          preferredLocales: WidgetsBinding.instance.platformDispatcher.locales,
        );
  }

  void _changeLocale(Locale locale) {
    if (_locale == locale) return;
    preferences.saveLanguage(locale.languageCode);
    setState(() => _locale = locale);
  }

  @override
  Widget build(BuildContext context) {
    return AppLanguage(
      locale: _locale,
      onChanged: _changeLocale,
      child: MaterialApp(
        locale: _locale,
        supportedLocales: supportedAppLocales,
        localizationsDelegates: [
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        onGenerateTitle: (context) {
          final strings = AppLocalizations.of(context);
          preferences.updateDocumentLanguage(
            languageCode: _locale.languageCode,
            title: strings.browserTitle,
            description: strings.siteDescription,
          );
          return strings.browserTitle;
        },
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorSchemeSeed: Colors.deepPurple,
          useMaterial3: true,
        ),
        home: const MyHomePage(),
      ),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          strings.appTitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: const [LanguageSwitcher()],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ElevatedButton.icon(
                  key: const ValueKey('development'),
                  icon: const Icon(Icons.developer_mode_outlined),
                  label: Text(strings.developmentExperience),
                  onPressed: () => _openPage(
                    context,
                    const Demo1(category: ExperienceCategory.development),
                  ),
                ),
                ElevatedButton.icon(
                  key: const ValueKey('teaching'),
                  icon: const Icon(Icons.school_outlined),
                  label: Text(strings.teachingExperience),
                  onPressed: () => _openPage(
                    context,
                    const Demo1(category: ExperienceCategory.teaching),
                  ),
                ),
                ElevatedButton.icon(
                  key: const ValueKey('portfolio'),
                  icon: const Icon(Icons.computer_outlined),
                  label: Text(strings.portfolio),
                  onPressed: () => _openPage(context, const PortphorioPage()),
                ),
                ElevatedButton.icon(
                  key: const ValueKey('certifications'),
                  icon: const Icon(Icons.add_business),
                  label: Text(strings.certifications),
                  onPressed: () =>
                      _openPage(context, const CertificationPage()),
                ),
                ElevatedButton.icon(
                  icon: const Icon(Icons.handshake_rounded),
                  label: Text(strings.sponsors),
                  onPressed: () async {
                    final url = Uri.parse(
                      'https://github.com/sponsors/LeoAndo',
                    );
                    if (!await launchUrl(
                      url,
                      mode: LaunchMode.externalApplication,
                    )) {
                      debugPrint('Could not launch $url');
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _openPage(BuildContext context, Widget page) {
    Navigator.push(context, MaterialPageRoute<void>(builder: (_) => page));
  }
}
