import 'package:material_ui/material_ui.dart';

import 'app_language.dart';
import 'detail_page.dart';
import 'experience_category.dart';
import 'l10n/generated/app_localizations.dart';

class Demo1 extends StatelessWidget {
  const Demo1({super.key, required this.category});

  final ExperienceCategory category;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final infoList = category.entries(strings);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          category.title(strings),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: const [LanguageSwitcher()],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(8, 16, 8, 16),
        itemCount: infoList.length,
        itemBuilder: (context, index) {
          final item = infoList[index];
          return Card(
            child: ListTile(
              key: ValueKey('experience-$index'),
              leading: Row(
                mainAxisSize: MainAxisSize.min,
                children: item.icons.map((icon) => Icon(icon)).toList(),
              ),
              title: Text(item.title),
              subtitle: Text(item.kikan),
              contentPadding: const EdgeInsets.all(8),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => DetailPage(category: category, index: index),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
