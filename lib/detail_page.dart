import 'package:material_ui/material_ui.dart';

import 'app_language.dart';
import 'experience_category.dart';
import 'l10n/generated/app_localizations.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key, required this.category, required this.index});

  final ExperienceCategory category;
  final int index;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    // Re-resolve the entry so changing languages also updates open details.
    final info = category.entries(strings)[index];
    return Scaffold(
      appBar: AppBar(
        title: Text(info.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        actions: const [LanguageSwitcher()],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Keep long titles available on narrow screens as well.
            Text(info.title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            _Section(title: strings.responsibilities, content: info.content),
            _Section(title: strings.role, content: info.position),
            _Section(title: strings.period, content: info.kikan),
          ],
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.content});

  final String title;
  final String content;

  @override
  Widget build(BuildContext context) => Column(
        children: [
          ListTile(
            title: Text(title, textAlign: TextAlign.center),
            tileColor: Colors.cyanAccent,
          ),
          ListTile(title: Text(content, textAlign: TextAlign.start)),
        ],
      );
}
