import 'package:material_ui/material_ui.dart';

import 'app_language.dart';
import 'l10n/generated/app_localizations.dart';

class CertificationPage extends StatelessWidget {
  const CertificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final entries = [
      strings.phpCertification,
      strings.pythonCertification,
      strings.dressmakingCertification,
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text(
          strings.certifications,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: const [LanguageSwitcher()],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(8, 16, 8, 16),
        itemCount: entries.length,
        itemBuilder: (context, index) => Card(
          child: ListTile(
            title: Text(entries[index]),
            contentPadding: const EdgeInsets.all(8),
          ),
        ),
      ),
    );
  }
}
